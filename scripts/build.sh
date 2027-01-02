#!/usr/bin/env bash
# 一条龙：取官方 APK（或本地指定）→ 打方向补丁 → 用固定 fork 密钥签名。
#
#   bash scripts/build.sh [官方 APK]
#   HGTV_KS_PASS=... HGTV_REVISION=r2 bash scripts/build.sh
#
# 不传 APK 时自动下载上游最新 Release（走镜像）。
set -euo pipefail
ROOT=$(cd "$(dirname "$0")/.." && pwd)
TOOLCHAIN=${TOOLCHAIN:-/root/.dsh/toolchain}
KS=${HGTV_KS:-/root/.dsh/keystore/hgtv-fork.jks}
KS_PASS=${HGTV_KS_PASS:?请设置 HGTV_KS_PASS（见 ~/.dsh/ACCOUNT.md）}
ALIAS=${HGTV_KS_ALIAS:-hgtvfork}
APK=${1:-}

if [ -z "$APK" ]; then
  mkdir -p "$ROOT/build/upstream"
  APK=$(python3 "$ROOT/tools/sync_upstream.py" --download "$ROOT/build/upstream" | python3 -c 'import json,sys;print(json.load(sys.stdin)["path"])')
fi

[ -f "$APK" ] || { echo "找不到 APK：$APK" >&2; exit 1; }

if [ -f "$TOOLCHAIN/env.sh" ]; then
  # shellcheck disable=SC1091
  . "$TOOLCHAIN/env.sh"
fi

VER=$(basename "$APK" | sed -n 's/^HGTV_\(.*\)\.apk$/\1/p')
[ -n "$VER" ] || VER=$(date +%Y%m%d)
REVISION=${HGTV_REVISION:-}
SUFFIX=""
OUT="$ROOT/dist/HGTV_${VER}-fork.apk"
if [ -n "$REVISION" ]; then
  SUFFIX="-$REVISION"
  OUT="$ROOT/dist/HGTV_${VER}-${REVISION}-fork.apk"
fi

python3 "$ROOT/tools/patch_apk.py" \
  --input "$APK" --out "$OUT" \
  --keystore "$KS" --ks-pass "$KS_PASS" --alias "$ALIAS" \
  --version-name-suffix="$SUFFIX" \
  --report "$ROOT/dist/patch-report.json"

echo "产物：$OUT"
