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

    back_stats = patch_player_back_button(decoded)
    chrome_stats = patch_player_chrome(decoded)
    page_stats = patch_non_player_chrome(decoded)
    resume_stats = patch_resume_setting(decoded)
    speed_stats = patch_network_speed_throttle(decoded)
    speed_loop_stats = patch_speed_refresh_while_visible(decoded)
    return {
        "cert_literals_replaced": replaced,
        **back_stats,
        **chrome_stats,
        **page_stats,
        **resume_stats,
        **speed_stats,
        **speed_loop_stats,
    }


def patch_player_back_button(decoded: str) -> dict:
    """让竖屏播放页左上角的返回按钮跟随控制条显隐。

    1.4.2.2 起播放页左上角新增返回按钮，放在 PhonePlayerActivity.portraitTop 里。
    刷新标题/网速等信息的 A0 方法用同一个 `v3`（信息是否有内容且允许显示）决定
    portraitTop 的可见性；只要开了「剧名 / 剧集 / 网速 / 时间」任一项，v3 在
    控制条隐藏后仍为 true，返回按钮就一直留在画面上。

    这里只改 portraitTop 的显隐条件，让它紧跟 `j0`（控制条是否可见）；
    信息文字自身的逻辑不动。
    """
    methods = []
    for root, _dirs, files in os.walk(os.path.join(decoded, "smali")):
        for name in files:
            if not name.endswith(".smali"):
                continue
            path = os.path.join(root, name)
            body = read_text(path)
            if "PhonePlayerActivity;->t()Landroid/widget/LinearLayout;" not in body:
                continue
            for m in re.finditer(r"^\.method[^\n]*\n.*?^\.end method", body, re.MULTILINE | re.DOTALL):
                method = m.group(0)
                if (
                    "PhonePlayerActivity;->t()Landroid/widget/LinearLayout;" in method
                    and "PhonePlayerActivity;->j0:Z" in method
                    and '"infoRow"' in method
                ):
                    methods.append((path, body, m.start(), m.end(), method))

    if len(methods) != 1:
        raise SystemExit(f"播放器返回按钮显隐钩子不唯一或缺失：找到 {len(methods)} 个")
    path, body, start, end, method = methods[0]

    pattern = re.compile(
        r"(?P<prefix>"
        r"invoke-virtual \{p0\}, Lcom/hgtv/star/phone/PhonePlayerActivity;->t\(\)Landroid/widget/LinearLayout;\n"
        r"(?:(?:[ \t]*\.line[^\n]*\n|[ \t]*\n)*)"
        r"[ \t]*move-result-object (?P<obj>v\d+)\n"
        r"(?:(?:[ \t]*\.line[^\n]*\n|[ \t]*\n)*)"
        r")"
        r"(?P<branch>[ \t]*if-eqz (?P<test>v\d+), :(?P<label>\w+)\n)"
    )
    matches = list(pattern.finditer(method))
    if len(matches) != 1:
        raise SystemExit(f"portraitTop 显隐分支不唯一或缺失：找到 {len(matches)} 处")
    m = matches[0]

    after = method[m.end():]
    vis_match = re.search(r"[ \t]*const/4 (?P<vis>v\d+), 0x0\n", after)
    if not vis_match:
        raise SystemExit("找不到 portraitTop 可见分支的寄存器")
    vis = vis_match.group("vis")
    if vis == m.group("test"):
        raise SystemExit("portraitTop 分支寄存器与测试寄存器相同，拒绝改写")

    injected = (
        f"    iget-boolean {vis}, p0, Lcom/hgtv/star/phone/PhonePlayerActivity;->j0:Z\n"
        f"\n"
    )
    branch = m.group("branch").replace(m.group("test"), vis, 1)
    new_method = method[:m.start()] + m.group("prefix") + injected + branch + method[m.end():]
    new_body = body[:start] + new_method + body[end:]
    write_text(path, new_body)
    return {"back_hidden_with_chrome_patched": 1,
            "back_hidden_file": os.path.relpath(path, decoded)}


def _insert_before_last_return(method: str, injected: str, label: str) -> str:
    at = method.rfind("    return-void")
    if at < 0:
        raise SystemExit(f"{label} 找不到最后的 return-void")
    return method[:at] + injected + method[at:]


def _replace_method_body(body: str, name: str, signature: str, replacement: str) -> str:
    start, end, _old = _method_span(body, name, signature)
    return body[:start] + replacement + body[end:]


def patch_non_player_chrome(decoded: str) -> dict:
    """主页/详情/搜索/设置等非播放页显示状态栏，播放页逻辑保持独立。"""
    guard = "Lcom/abel/hgtv/fillfix/Guard;"
    base_path = os.path.join(decoded, "smali", "T0", "M.smali")
    body = read_text(base_path)
    start, end, method = _method_span(body, "onResume", "()V")
    call = f"    invoke-static {{p0}}, {guard}->onActivityResumed(Landroid/app/Activity;)V\n"
    if call not in method:
        method = _insert_before_last_return(method, call, "T0/M.onResume")
        body = body[:start] + method + body[end:]
        write_text(base_path, body)

    t0_path = os.path.join(decoded, "smali", "X0", "t0.smali")
    body = read_text(t0_path)
    replacement = (
        ".method public static final a(LT0/M;)V\n"
        "    .locals 0\n\n"
        f"    invoke-static {{p0}}, {guard}->onNonPlayerPage(Landroid/app/Activity;)V\n\n"
        "    return-void\n"
        ".end method"
    )
    body = _replace_method_body(body, "a", "(LT0/M;)V", replacement)
    write_text(t0_path, body)

    main_path = os.path.join(decoded, "smali", "com", "hgtv", "star", "phone",
                             "PhoneMainActivity.smali")
    body = read_text(main_path)
    start, end, method = _method_span(body, "e", "(ZZZ)V")
    call = f"    invoke-static {{p0}}, {guard}->onNonPlayerPage(Landroid/app/Activity;)V\n"
    if call not in method:
        method = _insert_before_last_return(method, call, "PhoneMainActivity.e")
        body = body[:start] + method + body[end:]
        write_text(main_path, body)

    # 标签页切换时先刷新旧页面再换新页面，因此切换完成后再同步一次状态栏。
    start, end, method = _method_span(body, "l", "(I)V")
    if call not in method:
        method = _insert_before_last_return(method, call, "PhoneMainActivity.l")
        body = body[:start] + method + body[end:]
        write_text(main_path, body)

    return {"non_player_status_bar_patched": 1}


def patch_resume_setting(decoded: str) -> dict:
    """主页冷启动自动续播；设置页追加默认开启的开关。"""
    guard = "Lcom/abel/hgtv/fillfix/Guard;"
    main_path = os.path.join(decoded, "smali", "com", "hgtv", "star", "phone",
                             "PhoneMainActivity.smali")
    body = read_text(main_path)
    start, end, method = _method_span(body, "onCreate", "(Landroid/os/Bundle;)V")
    call = f"    invoke-static {{v3}}, {guard}->maybeAutoResume(Landroid/app/Activity;)V\n"
    if call not in method:
        method = _insert_before_last_return(method, call, "PhoneMainActivity.onCreate")
        body = body[:start] + method + body[end:]
        write_text(main_path, body)

    settings_path = os.path.join(decoded, "smali", "com", "hgtv", "star", "phone",
                                 "PhoneSettingsActivity.smali")
    body = read_text(settings_path)
    start, end, method = _method_span(body, "k", "(Z)V")
    call = f"    invoke-static {{v1}}, {guard}->installResumeSetting(Landroid/app/Activity;)V\n"
    if call not in method:
        method = _insert_before_last_return(method, call, "PhoneSettingsActivity.k")
        body = body[:start] + method + body[end:]
        write_text(settings_path, body)
    return {"resume_setting_patched": 1}


def patch_network_speed_throttle(decoded: str) -> dict:
    """让界面显示的网络速度最多每 2 秒重新采样一次。

    后台已有 2 秒节流，但顶部信息刷新会把 a() 当普通读取反复调用；
    这里在展示入口也校验上次采样时间，避免控件显示期间网速文字频繁跳动。
    """
    path = os.path.join(decoded, "smali", "d1", "c.smali")
    body = read_text(path)
    marker = "speedThrottle2000"
    if marker in body:
        return {"speed_throttle_patched": 1}

    start, end, method = _method_span(body, "a", "()Ljava/lang/String;")
    if ".locals 2\n" not in method:
        raise SystemExit("网速展示方法寄存器数不匹配")

    preview = (
        "    # speedThrottle2000: 展示文本最多每 2 秒重采样一次\n"
        "    sget-object v0, Ld1/c;->b:Ljava/lang/String;\n"
        "    invoke-static {v0}, LT1/p;->E(Ljava/lang/CharSequence;)Z\n"
        "    move-result v1\n"
        "    if-nez v1, :speed_sample\n"
        "    sget-wide v0, Ld1/c;->e:J\n"
        "    const-wide/16 v2, 0x0\n"
        "    cmp-long v2, v0, v2\n"
        "    if-gtz v2, :speed_sample\n"
        "    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J\n"
        "    move-result-wide v2\n"
        "    sub-long/2addr v2, v0\n"
        "    const-wide/16 v0, 0x7d0\n"
        "    cmp-long v0, v2, v0\n"
        "    if-gez v0, :speed_cache\n"
        "\n"
        ":speed_sample\n"
    )
    method = method.replace(".locals 2\n", ".locals 4\n" + preview, 1)
    method = method.replace(
        ".end method",
        ":speed_cache\n"
        "    sget-object v0, Ld1/c;->b:Ljava/lang/String;\n"
        "    return-object v0\n"
        ".end method",
        1,
    )
    write_text(path, body[:start] + method + body[end:])
    return {"speed_throttle_patched": 1}


def patch_speed_refresh_while_visible(decoded: str) -> dict:
    """控件显示时，顶部信息栏和网速一起按两秒刷新。

    原逻辑只有开启时间或网速开关才调用 A0；四项全关时虽然也显示信息，
    却没有周期刷新。这里改成只要播放控件可见就调用 A0，由 Guard 节流到两秒。
    """
    path = os.path.join(decoded, "smali", "T0", "U.smali")
    body = read_text(path)
    marker = "speedRefreshVisible"
    if marker in body:
        return {"speed_refresh_visible_patched": 1}

    start, end, method = _method_span(body, "u1", "(Lcom/hgtv/star/phone/PhonePlayerActivity;JJ)V")
    pattern = re.compile(
        r"    iget-object v0, p0, Lcom/hgtv/star/phone/PhonePlayerActivity;->V:Lc1/F;\n"
        r".*?\n    :cond_3\n    return-void",
        re.DOTALL,
    )
    if not pattern.search(method):
        raise SystemExit("找不到控件显示时的信息栏周期刷新块")

    replacement = (
        "    # speedRefreshVisible: 控件可见时每两秒刷新顶部信息栏和网速\n"
        "    iget-boolean v0, p0, Lcom/hgtv/star/phone/PhonePlayerActivity;->j0:Z\n"
        "    if-eqz v0, :cond_3\n"
        "    invoke-static {p0}, Lcom/abel/hgtv/fillfix/Guard;->"
        "shouldRefreshPlayerInfo(Landroid/app/Activity;)Z\n"
        "    move-result v0\n"
        "    if-eqz v0, :cond_3\n"
        "    invoke-static {p0}, LT0/L1;->A0(Lcom/hgtv/star/phone/PhonePlayerActivity;)V\n"
        "    :cond_3\n"
        "    return-void"
    )
    method = pattern.sub(replacement, method, count=1)
    write_text(path, body[:start] + method + body[end:])
    return {"speed_refresh_visible_patched": 1}


def _method_span(body: str, name: str, signature: str):
    """返回指定 smali 方法在文件中的 (start, end, text)。"""
    pat = re.compile(r"^\.method[^\n]* " + re.escape(name) + re.escape(signature) + r"\n.*?^\.end method", re.MULTILINE | re.DOTALL)
    matches = list(pat.finditer(body))
    if len(matches) != 1:
        raise SystemExit(f"smali 方法定位不唯一：{name}{signature}，找到 {len(matches)} 个")
    m = matches[0]
    return m.start(), m.end(), m.group(0)


def patch_player_chrome(decoded: str) -> dict:
    """播放器状态栏、摄像头避让和底部弹幕行数按钮修复。

    1) C(...) 原来无条件隐藏状态/导航栏。改为基础标志去掉 FULLSCREEN，
       并在 C / b 末尾调用 Guard.onPlayerChromeChanged：
       - 播放页始终隐藏状态栏和导航栏；
       - 顶部信息栏不再额外下移，避免首次打开和唤出控件后位置变化；
       - 左右/底部只平移控件避让缺口，不改变根布局/视频尺寸。
    2) 横屏底部「弹幕 N行」按钮由固定 40dp 宽改成自适应宽度，
       避免「行」被挤到第二行并截断。
    """
    method_file = None
    for root, _dirs, files in os.walk(os.path.join(decoded, "smali")):
        for name in files:
            if not name.endswith(".smali"):
                continue
            path = os.path.join(root, name)
            body = read_text(path)
            if ("PhonePlayerActivity;)V" in body
                    and '"infoRow"' in body
                    and "PhonePlayerActivity;->j0:Z" in body):
                method_file = path
                break
        if method_file:
            break
    if not method_file:
        raise SystemExit("找不到播放页控制方法 T0/L1")

    body = read_text(method_file)
    start, end, method = _method_span(body, "C", "(Lcom/hgtv/star/phone/PhonePlayerActivity;)V")
    if "addFlags(I)V" in method and "0x500" in method:
        method = method.replace("const/16 v3, 0x500", "const/16 v3, 0x100", 1)
        method = method.replace("const/16 v4, 0x1706", "const/16 v4, 0x1702", 1)
    layout_call = "    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V\n"
    guard_call = ("    invoke-static {p0}, Lcom/abel/hgtv/fillfix/Guard;->"
                  "onPlayerChromeChanged(Landroid/app/Activity;)V\n")
    if guard_call not in method:
        if method.count(layout_call) != 1:
            raise SystemExit("播放页状态栏初始化点不唯一")
        method = method.replace(layout_call, layout_call + "\n" + guard_call, 1)
    else:
        raise SystemExit("播放页状态栏初始化点已存在，拒绝重复注入")
    body = body[:start] + method + body[end:]

    start, end, method = _method_span(body, "b", "(Lcom/hgtv/star/phone/PhonePlayerActivity;)V")
    if guard_call not in method:
        tail = "    return-void\n.end method"
        if not method.endswith(tail):
            raise SystemExit("播放页控件刷新方法结尾不匹配")
        method = method[:-len(tail)] + guard_call + tail
    else:
        raise SystemExit("播放页控件刷新钩子已存在，拒绝重复注入")
    body = body[:start] + method + body[end:]
    write_text(method_file, body)

    # 横屏底部弹幕按钮：固定 40dp 宽会让「弹幕 5行」换行并把「行」截掉。
    chip_patched = 0
    for root, _dirs, files in os.walk(os.path.join(decoded, "smali")):
        for name in files:
            if not name.endswith(".smali"):
                continue
            path = os.path.join(root, name)
            body = read_text(path)
            if "0x7f0c02c2" not in body or "LT0/L1;->q(Landroid/app/Activity;I)" not in body:
                continue
            pattern = re.compile(
                r"(?P<move>    move-result-object v14\n)"
                r"(?P<gap>(?:(?:[ \t]*\.line[^\n]*\n|[ \t]*\n)*))"
                r"(?P<add>    invoke-virtual \{v2, v6, v14\}, Landroid/view/ViewGroup;->addView\(Landroid/view/View;Landroid/view/ViewGroup\$LayoutParams;\)V\n)"
            )
            matches = list(pattern.finditer(body))
            if len(matches) != 1:
                continue
            m = matches[0]
            if "LT0/L1;->q(Landroid/app/Activity;I)" not in body[max(0, m.start() - 500):m.start()]:
                continue
            body = body[:m.end("move")] + (
                "    const/4 v15, -0x2\n"
                "    iput v15, v14, Landroid/widget/LinearLayout$LayoutParams;->width:I\n"
            ) + body[m.end("move"):]
            write_text(path, body)
            chip_patched += 1
    if chip_patched != 1:
        raise SystemExit(f"弹幕行数按钮宽度修复点不唯一：{chip_patched}")

    return {"chrome_ui_patched": 1, "danmaku_chip_width_patched": chip_patched}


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
    ap.add_argument("--version-name-suffix", default="",
                    help="只在 versionName 后加 fork 修订后缀，versionCode 保持上游不变")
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
    expected_name = before["versionName"] + args.version_name_suffix
    if args.version_name_suffix:
        conf = read_text(os.path.join(decoded, "apktool.yml"))
        conf, count = re.subn(
            r"(?m)^  versionName: .+$",
            "  versionName: " + expected_name,
            conf,
            count=1,
        )
        if count != 1:
            raise SystemExit("找不到 apktool.yml 的 versionName")
        write_text(os.path.join(decoded, "apktool.yml"), conf)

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
    if after["versionCode"] != before["versionCode"] or after["versionName"] != expected_name:
        raise SystemExit(
            f"版本号异常：期望 versionCode={before['versionCode']} versionName={expected_name}，"
            f"实际 {after}"
        )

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
        "upstream_versionName": before["versionName"],
        "versionName_suffix": args.version_name_suffix,
        "unmodified_version": after["versionName"] == before["versionName"],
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
