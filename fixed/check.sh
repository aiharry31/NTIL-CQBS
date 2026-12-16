#!/bin/sh
set -eu
cd "$(dirname "$0")"
out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT
python3 -I -B symmetry/phasecases.py symmetry/boards.json
python3 -I -B E/shieldcheck.py E/E.txt E/blockers.txt > "$out/e.csv"
cmp E/counts.csv "$out/e.csv"
python3 -I -B T02/oneless.py > "$out/t02.txt"
cmp T02/expected.txt "$out/t02.txt"
echo "Fixed-core checks passed"
