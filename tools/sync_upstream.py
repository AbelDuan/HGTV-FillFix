#!/usr/bin/env python3
"""检查 HGTV 上游最新 Release，并验证本模块的钩子点是否仍然成立。

用法：
  python3 tools/sync_upstream.py            # 只检查，打印结果
  python3 tools/sync_upstream.py --write    # 通过则更新 upstream.lock.json
  python3 tools/sync_upstream.py --apk FILE # 用本地 APK（配合 --version/--code）
退出码：0 兼容；1 不兼容；2 网络/输入失败。
"""
from __future__ import annotations

import argparse
import datetime as dt
import hashlib
import json
import os
import re
import shutil
import subprocess
import sys
import tempfile
import urllib.error
import urllib.request

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from hookcheck import check as hook_check  # noqa: E402

REPO = "pan8664716/HGTV"
API = f"https://api.github.com/repos/{REPO}"
MIRRORS = [
    "https://gh-proxy.org/https://github.com/{repo}/releases/download/{tag}/{name}",
    "https://ghfast.top/https://github.com/{repo}/releases/download/{tag}/{name}",
    "https://github.moeyy.xyz/https://github.com/{repo}/releases/download/{tag}/{name}",
]
UA = {"User-Agent": "HGTV-FillFix-sync/1.0"}


def http_json(url: str) -> dict:
    req = urllib.request.Request(url, headers={**UA, "Accept": "application/vnd.github+json"})
    token = os.environ.get("GITHUB_TOKEN")
    if token:
        req.add_header("Authorization", f"Bearer {token}")
    with urllib.request.urlopen(req, timeout=30) as resp:
        return json.loads(resp.read().decode("utf-8"))


def http_bytes(url: str, timeout: int = 120) -> bytes:
    req = urllib.request.Request(url, headers=UA)
    with urllib.request.urlopen(req, timeout=timeout) as resp:
        return resp.read()


def download(urls: list[str], dest: str, expect_sha: str | None, expect_size: int | None) -> None:
    last = None
    for url in urls:
        try:
            data = http_bytes(url)
            if expect_size and len(data) != expect_size:
                last = f"{url}: 大小 {len(data)} != {expect_size}"
                continue
            if expect_sha and hashlib.sha256(data).hexdigest() != expect_sha:
                last = f"{url}: sha256 不匹配"
                continue
            with open(dest, "wb") as fh:
                fh.write(data)
            return
        except Exception as exc:  # 逐个镜像尝试
            last = f"{url}: {type(exc).__name__}: {exc}"
    raise RuntimeError(f"下载失败：{last}")


def load_lock(path: str) -> dict:
    if os.path.exists(path):
        with open(path, encoding="utf-8") as fh:
            return json.load(fh)
    return {"schema": 1, "history": []}


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--write", action="store_true", help="更新 upstream.lock.json")
    ap.add_argument("--lock", default=os.path.join(os.path.dirname(__file__), "..", "upstream.lock.json"))
    ap.add_argument("--apk", help="本地 APK（不联网）")
    ap.add_argument("--download", metavar="DIR", help="只下载最新官方 APK 到 DIR，供 scripts/build.sh 使用")
    ap.add_argument("--version", help="配合 --apk：versionName")
    ap.add_argument("--code", type=int, help="配合 --apk：versionCode")
    args = ap.parse_args()

    root = os.path.abspath(os.path.join(os.path.dirname(__file__), ".."))
    lock_path = os.path.abspath(args.lock)
    old = load_lock(lock_path)
    tmpdir = tempfile.mkdtemp(prefix="hgtv-sync-")
    apk_path = args.apk
    version = args.version
    code = args.code
    tag = None
    sha = None
    size = None

    try:
        if not apk_path:
            rel = http_json(f"{API}/releases/latest")
            tag = rel["tag_name"]
            version = rel.get("name") or tag
            m = re.search(r"(\d+(?:\.\d+)+)", version)
            if m:
                version = m.group(1)
            code = None
            upd_name = None
            apk_name = None
            for a in rel.get("assets", []):
                if a["name"] == "update.json":
                    upd_name = a["name"]
                if a["name"].endswith(".apk"):
                    apk_name = a["name"]
                    sha = a.get("digest", "").removeprefix("sha256:")
                    size = a["size"]
            if not upd_name or not apk_name:
                raise RuntimeError("Release 里没有 update.json 或 APK")

            urls = [f"https://github.com/{REPO}/releases/download/{tag}/{upd_name}"]
            urls += [m.format(repo=REPO, tag=tag, name=upd_name) for m in MIRRORS]
            upd = json.loads(download_bytes(urls).decode("utf-8"))
            code = int(upd["versionCode"])
            version = upd["versionName"]
            apk_info = upd.get("apk") or {}
            if apk_info.get("sha256"):
                sha = apk_info["sha256"]
            if apk_info.get("size"):
                size = int(apk_info["size"])
            apk_name = apk_info.get("name") or apk_name

            urls = [f"https://github.com/{REPO}/releases/download/{tag}/{apk_name}"]
            urls += [m.format(repo=REPO, tag=tag, name=apk_name) for m in MIRRORS]
            apk_path = os.path.join(tmpdir, apk_name)
            download(urls, apk_path, sha, size)
        else:
            apk_path = os.path.abspath(apk_path)
            with open(apk_path, "rb") as fh:
                blob = fh.read()
            sha = hashlib.sha256(blob).hexdigest()
            size = len(blob)

        if args.download:
            os.makedirs(args.download, exist_ok=True)
            dst = os.path.join(args.download, f"HGTV_{version}.apk")
            shutil.copyfile(apk_path, dst)
            print(json.dumps({"path": os.path.abspath(dst), "versionName": version,
                              "versionCode": code, "sha256": sha}, ensure_ascii=False))
            return 0

        report = hook_check(apk_path)
        report.pop("apk", None)
        entry = {
            "tag": tag,
            "versionName": version,
            "versionCode": code,
            "apk": {"name": os.path.basename(apk_path), "size": size, "sha256": sha},
            "checkedAt": dt.datetime.now(dt.timezone.utc).replace(microsecond=0).isoformat(),
            "compatible": report["compatible"],
            "checks": report["checks"],
        }

        lock = {
            "schema": 1,
            "upstream": {k: entry[k] for k in ("tag", "versionName", "versionCode", "apk", "checkedAt")},
            "hooks": {
                "classesDexSha256": report["classes_dex_sha256"],
                "frame": report["frame"],
                "compatible": report["compatible"],
                "checks": report["checks"],
            },
            "patch": {
                "name": "HGTV-FillFix",
                "cert_sha256": "fc81a3cc3edce3fc335840df92e832f9ba3c9be8758b00e38380b386be6508be",
                "keystore_alias": "hgtvfork",
                "changes": [
                    "AspectRatioFrameLayout 方向守卫",
                    "正版证书哈希替换为补丁包证书",
                    "播放页返回按钮随控制条显隐",
                ],
            },
            "history": old.get("history", []),
        }
        if tag and not any(h.get("tag") == tag for h in lock["history"]):
            lock["history"].append({
                "tag": tag, "versionName": version, "checkedAt": entry["checkedAt"],
                "compatible": report["compatible"],
            })
        lock["history"] = lock["history"][-40:]

        print(json.dumps({"upstream": lock["upstream"], "compatible": report["compatible"],
                          "checks": report["checks"]}, ensure_ascii=False, indent=2))
        if args.write:
            with open(lock_path, "w", encoding="utf-8") as fh:
                json.dump(lock, fh, ensure_ascii=False, indent=2)
                fh.write("\n")
            print(f"已写入 {lock_path}")
        return 0 if report["compatible"] else 1
    except Exception as exc:
        print(f"检查失败：{type(exc).__name__}: {exc}", file=sys.stderr)
        return 2
    finally:
        shutil.rmtree(tmpdir, ignore_errors=True)


def download_bytes(urls: list[str]) -> bytes:
    last = None
    for url in urls:
        try:
            return http_bytes(url, timeout=60)
        except Exception as exc:
            last = f"{url}: {type(exc).__name__}: {exc}"
    raise RuntimeError(f"下载失败：{last}")


if __name__ == "__main__":
    sys.exit(main())
