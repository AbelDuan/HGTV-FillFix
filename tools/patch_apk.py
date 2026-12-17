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
FEED_READY_FAILED = "\\u63a8\\u8350\\u6d41\\u64ad\\u653e\\u51c6\\u5907\\u5931\\u8d25"
FEED_RETRY_ANCHOR = (
    "    :cond_f\n"
    "    iget-object v0, v1, LT0/A0;->g:LT0/S0;\n"
    "\n"
    "    .line 353\n"
)
FEED_RETRY_BLOCK = (
    "    :cond_f\n"
    "    iget-object v0, v1, LT0/A0;->g:LT0/S0;\n"
    "    invoke-static {v9}, Lcom/abel/hgtv/fillfix/Guard;->logFeedError(Ljava/lang/Throwable;)V\n"
    "    iget v3, v1, LT0/A0;->j:I\n"
    "    iget-wide v4, v1, LT0/A0;->k:J\n"
    "    invoke-static {v3}, Lcom/abel/hgtv/fillfix/Guard;->allowFeedRetry(I)Z\n"
    "    move-result v12\n"
    "    if-eqz v12, :cond_f_hint\n"
    "    invoke-static {v0, v4, v5, v3}, Lcom/abel/hgtv/fillfix/Guard;->scheduleFeedRetry(Ljava/lang/Object;JI)V\n"
    "    return-object v2\n"
    "\n"
    "    :cond_f_hint\n"
    "    iget-object v0, v1, LT0/A0;->g:LT0/S0;\n"
    "\n"
    "    .line 353\n"
)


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

    # 首页推荐加载偶发上游 20s 阶段超时 / v5 空响应，恢复分类会直接判死。
    # 在失败分支接上同一条恢复入口（S0.m）做有限次延迟自动重试。
    feed_retry_patched = 0
    feed_retry_files: list[str] = []
    for root, _dirs, files in os.walk(os.path.join(decoded, "smali")):
        for name in files:
            if not name.endswith(".smali"):
                continue
            p = os.path.join(root, name)
            body = read_text(p)
            if FEED_READY_FAILED not in body:
                continue
            if FEED_RETRY_ANCHOR not in body:
                raise SystemExit(f"首页重试钩子锚点缺失：{name}")
            body = body.replace(FEED_RETRY_ANCHOR, FEED_RETRY_BLOCK)
            write_text(p, body)
            feed_retry_patched += 1
            feed_retry_files.append(os.path.relpath(p, decoded))

    v5_stats = patch_v5_fallback(decoded)
    return {
        "cert_literals_replaced": replaced,
        "feed_retry_patched": feed_retry_patched,
        "feed_retry_files": feed_retry_files,
        **v5_stats,
    }


V5_CLASS = "Lcom/hgtv/star/core/V5SignatureFailedException;"
IO_CLASS = "Ljava/io/IOException;"


def patch_v5_fallback(decoded: str) -> dict:
    """
    首页推荐解析流地址走 /novel/player/video_model/v1/（X-Argus v5 签名）。
    部分上游主机对 v5 请求返回 HTTP 200 空 body，应用抛出 V5SignatureFailedException；
    但 O0/Z2.h 和 AbstractC0221m0.p 遇到 V5 时直接放弃，不继续轮询其它主机。
    这里把 V5 当成普通 IOException 处理：
      1) Z2.h 的异常表：每个 try 块的 V5 处理器改成同区间的 IOException 处理器
         （继续 batch / 单 host 回退）；
      2) p() 中 “是 V5 就直接再抛” 的分支改为按普通失败继续下一主机/路径。
    """
    root = os.path.join(decoded, "smali")
    z2_file = None
    p_file = None
    for dp, _dirs, files in os.walk(root):
        for name in files:
            if not name.endswith(".smali"):
                continue
            path = os.path.join(dp, name)
            body = read_text(path)
            if '"model_batch"' in body:
                z2_file = path
            if '"model_path"' in body:
                p_file = path
    if z2_file is None or p_file is None:
        # 老版本或上游结构大改：不阻断构建，但记录未打补丁
        return {"v5_z2_catches_rewired": 0, "v5_p_rethrow_removed": 0}

    # --- Z2.h: 把 V5 异常路由到同 try 区间的 IOException 处理器 ---
    body = read_text(z2_file)
    m = re.search(r"^\.method public static final h\(.*?^\.end method", body, re.MULTILINE | re.DOTALL)
    if not m:
        raise SystemExit("O0/Z2 找不到 h 方法，无法修复 v5 主机回退")
    method = m.group(0)
    v5_line_re = re.compile(
        r"^(\s*\.catch\s+)" + re.escape(V5_CLASS) + r"\s+\{:(\w+)\s+\.\.\s+:(\w+)\}\s+:(\w+)\s*$",
        re.MULTILINE,
    )
    io_line_re = re.compile(
        r"^\s*\.catch\s+" + re.escape(IO_CLASS) + r"\s+\{:(?P<start>\w+)\s+\.\.\s+:(?P<end>\w+)\}\s+:(?P<label>\w+)\s*$",
        re.MULTILINE,
    )
    io_by_region = {}
    for im in io_line_re.finditer(method):
        io_by_region[(im.group("start"), im.group("end"))] = im.group("label")
    rewired = 0
    replacements = []
    for vm in v5_line_re.finditer(method):
        region = (vm.group(2), vm.group(3))
        io_label = io_by_region.get(region)
        if io_label:
            replacements.append((vm.group(0), f"{vm.group(1)}{V5_CLASS} {{:{region[0]} .. :{region[1]}}} :{io_label}"))
    if replacements:
        new_method = method
        for old, new in replacements:
            new_method = new_method.replace(old, new, 1)
            rewired += 1
        body = body.replace(method, new_method, 1)
        write_text(z2_file, body)

    # --- p(): 去掉 V5 的立即重抛，按普通 IOException 继续下一 host/path ---
    pbody = read_text(p_file)
    pm = re.search(r"^\.method public static final p\(.*?^\.end method", pbody, re.MULTILINE | re.DOTALL)
    p_removed = 0
    if pm:
        pmethod = pm.group(0)
        inst_re = re.compile(
            r"(instance-of\s+(v\d+),\s*(v\d+),\s*" + re.escape(V5_CLASS) + r"\n"
            r"(?:(?:\s*\.line[^\n]*\n|\s*\n)*)"
            r")(\s*if-nez\s+\2,\s*:\w+\n)"
        )
        new_pmethod, n = inst_re.subn(lambda mm: mm.group(1) + mm.group(4).split('if-nez')[0] + "    nop\n", pmethod)
        if n > 0:
            pbody = pbody.replace(pmethod, new_pmethod, 1)
            write_text(p_file, pbody)
            p_removed = n
    return {"v5_z2_catches_rewired": rewired, "v5_p_rethrow_removed": p_removed}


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
