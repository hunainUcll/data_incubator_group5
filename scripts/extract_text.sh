#!/usr/bin/env bash
# Convert every PDF in data/raw/ to plain text in data/extracted/.
# Requires poppler (pdftotext):  macOS: brew install poppler | Debian/Ubuntu: apt install poppler-utils
# Usage (from the repo root):  bash scripts/extract_text.sh
set -euo pipefail

RAW_DIR="data/raw"
OUT_DIR="data/extracted"

command -v pdftotext >/dev/null 2>&1 || { echo "pdftotext not found. Install poppler first." >&2; exit 1; }
mkdir -p "$OUT_DIR"

shopt -s nullglob
pdfs=("$RAW_DIR"/*.pdf)
[ ${#pdfs[@]} -gt 0 ] || { echo "No PDFs found in $RAW_DIR" >&2; exit 1; }

for pdf in "${pdfs[@]}"; do
  name="$(basename "${pdf%.pdf}")"
  pdftotext -layout "$pdf" "$OUT_DIR/$name.txt"
  echo "$name: $(wc -w < "$OUT_DIR/$name.txt" | tr -d ' ') words"
done

echo
echo "Note: text inside images (formulas, tables, charts) is NOT extracted."
echo "See data/supplements/ for hand-written text versions of the important ones."
