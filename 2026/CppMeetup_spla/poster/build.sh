#!/usr/bin/env bash
# Build the spla C++ Meetup poster (A0, Russian).
# Uses xelatex: pdflatex + T2A Cyrillic is broken in this TeX install.
set -euo pipefail
cd "$(dirname "$0")"

xelatex -interaction=nonstopmode main.tex
xelatex -interaction=nonstopmode main.tex

echo "Built main.pdf"
# Open the result if a viewer is available (best-effort).
if command -v evince >/dev/null 2>&1; then
  evince main.pdf &
elif command -v xdg-open >/dev/null 2>&1; then
  xdg-open main.pdf &
fi
