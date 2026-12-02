#!/usr/bin/env bash
# Build the spla C++ Meetup poster (A0, Russian).
# Base: 2023/spla_hpec/poster. Engine: xelatex (pdflatex + T2A Cyrillic
# is broken in this TeX install). minted requires -shell-escape;
# references require a bibtex pass.
set -euo pipefail
cd "$(dirname "$0")"

xelatex -interaction=nonstopmode -shell-escape main.tex
bibtex main
xelatex -interaction=nonstopmode -shell-escape main.tex
xelatex -interaction=nonstopmode -shell-escape main.tex

echo "Built main.pdf"
# Open the result if a viewer is available (best-effort).
if command -v evince >/dev/null 2>&1; then
  evince main.pdf &
elif command -v xdg-open >/dev/null 2>&1; then
  xdg-open main.pdf &
fi
