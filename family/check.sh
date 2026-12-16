#!/bin/sh
set -eu
export LC_ALL=C
cd "$(dirname "$0")"
out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT
cat seeds/*.txt > "$out/seeds.txt"
python3 -I -B shadowpool.py generate "$out/seeds.txt" "$out"
"${CXX:-c++}" -std=c++20 -O3 listcheck.cpp -o "$out/check"
"$out/check" 100 "$out/pool.txt" 1 > "$out/checks.tsv"
python3 -I -B shadowpool.py check "$out"
manifest="$PWD/expected.sha256"
(cd "$out" && shasum -a 256 -c "$manifest")
