#!/bin/sh

set -eu

ROOT_DIR=$(CDPATH= cd -- "$(dirname "$0")" && pwd)
DIST_DIR="$ROOT_DIR/dist"
ARCHIVE_PATH="$DIST_DIR/ListenHub.spoon.zip"

mkdir -p "$DIST_DIR"
rm -f "$ARCHIVE_PATH"

cd "$(dirname "$ROOT_DIR")"
zip -r "$ARCHIVE_PATH" "$(basename "$ROOT_DIR")" -x "*.DS_Store" "*/.git/*" "*/dist/*"
