#!/usr/bin/env bash
# 还原被切分的大文件（GitHub 单文件 100MB 限制）。
#   rootfs_patches.tzst 约 126MB，仓库中存为 .part00 / .part01。
set -euo pipefail
DIR="$(cd "$(dirname "$0")/../assets" && pwd)"
T="$DIR/rootfs_patches.tzst"
if [ ! -f "$T" ] && [ -f "$T.part00" ]; then
  echo "拼接 rootfs_patches.tzst ..."
  cat "$T".part* > "$T"
fi
[ -f "$T" ] || { echo "缺少 $T" >&2; exit 1; }
echo "就绪: $(stat -c%s "$T") 字节"
