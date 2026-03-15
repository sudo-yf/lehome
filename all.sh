#!/usr/bin/env bash
set -Eeuo pipefail

DATA_ROOT="${DATA_ROOT:-/root/data}"
LEHOME_REPO_URL="${LEHOME_REPO_URL:-https://github.com/sudo-yf/lehome-challenge.git}"
LEHOME_DEFAULT_DIRNAME="${LEHOME_DEFAULT_DIRNAME:-lehome-challenge}"
TARGET_DIR="${TARGET_DIR:-$DATA_ROOT/$LEHOME_DEFAULT_DIRNAME}"

mkdir -p "$DATA_ROOT"

if [[ -d "$TARGET_DIR/.git" ]]; then
  echo ">>> 检测到已有 LeHome 仓库，正在更新..."
  git -C "$TARGET_DIR" fetch origin
  git -C "$TARGET_DIR" pull --ff-only origin main
else
  echo ">>> 正在拉取 LeHome 仓库..."
  git clone "$LEHOME_REPO_URL" "$TARGET_DIR"
fi

echo ">>> 正在启动 LeHome CLI..."
exec bash "$TARGET_DIR/all.sh" "$@"
