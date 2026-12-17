#!/usr/bin/env python3
"""把 HGTV 官方 APK 打成「铺满方向限制」补丁包。

流程：apktool 反编译 -> 注入 Guard.smali -> 在 AspectRatioFrameLayout 的两个方法各插一行
-> 把正版证书哈希换成补丁包证书哈希 -> 回编译 -> zipalign -> apksigner 签名 -> 校验。

版本号保持与上游一致（versionName / versionCode 原样），因此应用内更新检查仍会看到上游新版本。
"""
from __future__ import annotations

import argparse
import hashlib
import json
import os
import re
import shutil
import subprocess
import sys
import zipfile

UPSTREAM_CERT = "27da90725c2bcec6c334096ee438877b480875dfaa1339b5dbedc5fd9fcee019"
FRAME_SMALI = "smali/com/google/android/exoplayer2/ui/AspectRatioFrameLayout.smali"
GUARD_DIR = "smali/com/abel/hgtv/fillfix"
GUARD_CLASS = "Lcom/abel/hgtv/fillfix/Guard;"


def run(cmd: list[str], **kw) -> subprocess.CompletedProcess:
    print("+", " ".join(cmd), flush=True)
    return subprocess.run(cmd, check=True, **kw)


def read_text(path: str) -> str:
    with open(path, encoding="utf-8") as fh:
        return fh.read()


def write_text(path: str, text: str) -> None:
    with open(path, "w", encoding="utf-8") as fh:
        fh.write(text)


def insert_after_locals(text: str, method_sig: str, injected: str) -> str:
    if injected.strip() in text:
        return text
    start = text.find(method_sig)
    if start < 0:
        raise SystemExit(f"找不到方法：{method_sig}")
    if text.find(method_sig, start + 1) >= 0:
        raise SystemExit(f"方法签名不唯一：{method_sig}")
    m = re.search(r"^\s*\.(locals|registers)\s+\d+\s*$", text[start:], re.MULTILINE)
    if not m:
        raise SystemExit(f"{method_sig} 里没有 .locals/.registers")
    at = start + m.end()
    if text[at:at + 1] == "\n":
        at += 1
    return text[:at] + injected + text[at:]


def patch_smali(decoded: str, guard_smali: str, fork_cert: str) -> dict:
    frame_path = os.path.join(decoded, FRAME_SMALI)
    if not os.path.isfile(frame_path):
        raise SystemExit(f"缺少 {FRAME_SMALI}，上游可能换了播放器")

    os.makedirs(os.path.join(decoded, GUARD_DIR), exist_ok=True)
    guard_src_dir = os.path.dirname(guard_smali)
    for name in sorted(os.listdir(guard_src_dir)):
        if name.endswith(".smali"):
            shutil.copyfile(os.path.join(guard_src_dir, name), os.path.join(decoded, GUARD_DIR, name))

    text = read_text(frame_path)
    text = insert_after_locals(
        text,
        ".method public setResizeMode(I)V",
        f"    invoke-static {{p0, p1}}, {GUARD_CLASS}->record(Landroid/view/View;I)V\n",
    )
    text = insert_after_locals(
        text,
        ".method public final onMeasure(II)V",
        f"    invoke-static {{p0}}, {GUARD_CLASS}->apply(Landroid/view/View;)V\n",
    )
    write_text(frame_path, text)

    replaced = 0
    for root, _dirs, files in os.walk(os.path.join(decoded, "smali")):
        for name in files:
            if not name.endswith(".smali"):
                continue
            p = os.path.join(root, name)
            body = read_text(p)
            if UPSTREAM_CERT in body:
                replaced += body.count(UPSTREAM_CERT)
                write_text(p, body.replace(UPSTREAM_CERT, fork_cert))
    if replaced == 0:
        raise SystemExit("没有找到正版证书哈希，无法让补丁包通过自身校验")

    return {
        "cert_literals_replaced": replaced,
    }


def apk_info(aapt2: str, apk: str) -> dict:
    out = subprocess.run([aapt2, "dump", "badging", apk], check=True,
                         capture_output=True, text=True).stdout
    m = re.search(r"package: name='([^']+)' versionCode='([^']+)' versionName='([^']+)'", out)
    if not m:
        raise SystemExit("读不出 APK 的包名/版本")
    return {"package": m.group(1), "versionCode": m.group(2), "versionName": m.group(3)}


def apktool_version(decoded: str) -> dict:
    body = read_text(os.path.join(decoded, "apktool.yml"))
    code = re.search(r"versionCode:\s*'?([0-9]+)'?", body)
    name = re.search(r"versionName:\s*'?([^'\n]+)'?", body)
    return {"versionCode": code.group(1) if code else "?", "versionName": name.group(1).strip() if name else "?"}


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--input", required=True, help="上游官方 APK")
    ap.add_argument("--out", required=True, help="输出 APK 路径")
    ap.add_argument("--work", default="build/patch", help="工作目录")
    ap.add_argument("--guard-smali", default="tools/guard-smali/com/abel/hgtv/fillfix/Guard.smali")
    ap.add_argument("--keystore", required=True)
    ap.add_argument("--ks-pass", required=True)
    ap.add_argument("--alias", required=True)
    ap.add_argument("--apktool", default=shutil.which("apktool") or "apktool")
    ap.add_argument("--aapt2", default=shutil.which("aapt2") or "aapt2")
    ap.add_argument("--zipalign", default=shutil.which("zipalign") or "zipalign")
    ap.add_argument("--apksigner", default=os.environ.get("APKSIGNER_JAR", "libs/apksigner.jar"))
    ap.add_argument("--java", default=os.environ.get("JAVA_HOME", "") + "/bin/java" if os.environ.get("JAVA_HOME") else "java")
    ap.add_argument("--report", default="")
    args = ap.parse_args()

    if not os.path.isfile(args.input):
        raise SystemExit(f"输入不存在：{args.input}")
    work = os.path.abspath(args.work)
    shutil.rmtree(work, ignore_errors=True)
    os.makedirs(work, exist_ok=True)
    decoded = os.path.join(work, "decoded")
    unsigned = os.path.join(work, "unsigned.apk")
    aligned = os.path.join(work, "aligned.apk")

    run([args.apktool, "d", "-f", "-o", decoded, os.path.abspath(args.input)])

    before = apk_info(args.aapt2, args.input)
    declared = apktool_version(decoded)
    if (before["versionCode"], before["versionName"]) != (declared["versionCode"], declared["versionName"]):
        raise SystemExit(f"版本解析不一致：{before} vs {declared}")

    # 补丁包证书哈希
    cert_out = subprocess.run(
        [args.java, "-jar", args.apksigner, "verify", "--print-certs", args.input],
        capture_output=True, text=True)
    m = re.search(r"certificate SHA-256 digest:\s*([0-9a-fA-F]{64})", cert_out.stdout + cert_out.stderr)
    upstream_cert_in_apk = m.group(1).lower() if m else None

    # 生成签名证书的 SHA-256（用 keytool 读，避免先签名再读）
    keytool = os.path.join(os.path.dirname(args.java), "keytool")
    kt = subprocess.run([keytool, "-list", "-v", "-keystore", args.keystore,
                         "-storepass", args.ks_pass, "-alias", args.alias],
                        check=True, capture_output=True, text=True).stdout
    m = re.search(r"SHA256:\s*([0-9A-F:]{95})", kt)
    if not m:
        raise SystemExit("读不出签名证书 SHA-256")
    fork_cert = m.group(1).replace(":", "").lower()

    stats = patch_smali(decoded, os.path.abspath(args.guard_smali), fork_cert)

    run([args.apktool, "b", "--aapt", args.aapt2, "-o", unsigned, decoded])
    run([args.zipalign, "-f", "-p", "4", unsigned, aligned])
    os.makedirs(os.path.dirname(os.path.abspath(args.out)) or ".", exist_ok=True)
    run([args.java, "-jar", args.apksigner, "sign",
         "--ks", os.path.abspath(args.keystore),
         "--ks-pass", f"pass:{args.ks_pass}",
         "--key-pass", f"pass:{args.ks_pass}",
         "--v1-signing-enabled", "true", "--v2-signing-enabled", "true",
         "--out", os.path.abspath(args.out), aligned])

    after = apk_info(args.aapt2, args.out)
    if (after["versionCode"], after["versionName"]) != (before["versionCode"], before["versionName"]):
        raise SystemExit(f"版本号被改变：{before} -> {after}")

    verify = subprocess.run([args.java, "-jar", args.apksigner, "verify", "--print-certs", args.out],
                            check=True, capture_output=True, text=True).stdout
    m = re.search(r"certificate SHA-256 digest:\s*([0-9a-fA-F]{64})", verify)
    signed_by = m.group(1).lower() if m else ""
    if signed_by != fork_cert:
        raise SystemExit(f"签名校验失败：{signed_by} != {fork_cert}")

    with open(args.out, "rb") as fh:
        blob = fh.read()
    report = {
        "input": os.path.abspath(args.input),
        "output": os.path.abspath(args.out),
        "package": after["package"],
        "versionName": after["versionName"],
        "versionCode": after["versionCode"],
        "unmodified_version": True,
        "upstream_cert": upstream_cert_in_apk,
        "fork_cert": fork_cert,
        "size": len(blob),
        "sha256": hashlib.sha256(blob).hexdigest(),
        **stats,
    }
    print(json.dumps(report, ensure_ascii=False, indent=2))
    if args.report:
        with open(args.report, "w", encoding="utf-8") as fh:
            json.dump(report, fh, ensure_ascii=False, indent=2)
            fh.write("\n")
    return 0


if __name__ == "__main__":
    sys.exit(main())
