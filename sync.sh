#!/usr/bin/env bash
# simple_sync_force.sh
# Usage: ./sync.sh <SOURCE_DIR> <DEST_DIR>
# Example: ./sync.sh tmp-claude/backend .claude/review
#
# Behavior:
# - DEST_DIR 폴더 자체를 통째로 삭제 (rm -rf)
# - 다시 생성 (mkdir -p)
# - SOURCE_DIR 내부 모든 파일(숨김 포함)을 DEST_DIR로 복사

set -euo pipefail

if [[ $# -ne 2 ]]; then
  echo "Usage: $0 <SOURCE_DIR> <DEST_DIR>"
  exit 1
fi

SRC="$1"
DEST="$2"

if [[ ! -d "$SRC" ]]; then
  echo "❌ SOURCE_DIR does not exist: $SRC"
  exit 2
fi

# DEST 폴더 통째로 삭제 후 재생성
rm -rf "$DEST"
mkdir -p "$DEST"

# SRC 내부 파일 전체 복사 (숨김파일 포함)
cp -a "${SRC%/}/." "$DEST/"

echo "✅ Forced sync complete: '$SRC' -> '$DEST'"