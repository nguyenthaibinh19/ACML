#!/bin/zsh
# Build the A3 report PDF (and an editable .docx) from Markdown.
# Usage: ./build.sh [report/ACML_A3_Report.md]
set -e
HERE="${0:A:h}"
SRC="${1:-$HERE/report/ACML_A3_Report.md}"; SRC="${SRC:A}"
NAME="${SRC:t:r}"
OUT="$HERE/build"; mkdir -p "$OUT"
cd "$HERE/report"
pandoc "$SRC" -s --embed-resources --css a2-report.css --css a2-extra.css --css a3-extra.css --resource-path=.:"$HERE/report" -o "$OUT/$NAME.html"
"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" --headless=new --disable-gpu \
  --no-pdf-header-footer --print-to-pdf="$OUT/$NAME.pdf" "file://$OUT/$NAME.html" 2>/dev/null
pandoc "$SRC" --resource-path=.:"$HERE/report" -o "$OUT/${NAME}_editable.docx"
echo "PDF: $OUT/$NAME.pdf"; pdfinfo "$OUT/$NAME.pdf" | grep Pages
