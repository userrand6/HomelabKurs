#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="$SCRIPT_DIR/BackupKursWA2627.typ"
OUT_LIGHT="$SCRIPT_DIR/BackupKursWA2627.pdf"
OUT_DARK="$SCRIPT_DIR/BackupKursWA2627_dark.pdf"

MODE="${1:-both}"

build_light() {
  echo "Kompiliere Lightmode -> BackupKursWA2627.pdf"
  typst compile "$SRC" "$OUT_LIGHT"
}

build_dark() {
  echo "Kompiliere Darkmode  -> BackupKursWA2627_dark.pdf"
  typst compile --input dark=true "$SRC" "$OUT_DARK"
}

case "$MODE" in
  --light) build_light ;;
  --dark)  build_dark ;;
  both|--both)
    build_light
    build_dark
    ;;
  *)
    echo "Verwendung: $0 [--light | --dark | --both]" >&2
    exit 1
    ;;
esac
