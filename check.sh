#!/bin/sh
set -eu
export LC_ALL=C
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS >/dev/null
python3 -I -B atlas/gallery.py
python3 -I -B atlas/blocking.py
python3 -I -B docs/affine-162/check.py
python3 -I -B atlas/check_190_additions.py
python3 -B -m unittest test_verify
python3 -I -B verify.py
python3 -I -B orders/range201/check.py
python3 -I -B orders/range201/formats.py
python3 -I -B paths/check.py
python3 -I -B example24/verify24.py example24
sh fixed/check.sh
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
python3 -I -B completion/weave112.py data/featured/N112.txt "$tmp/out"
for file in completion/expected/*; do
    cmp "$file" "$tmp/out/$(basename "$file")"
done
python3 -I -B diagonals/src/diagproof.py diagonals/checks/WeightsA/b*.json > "$tmp/result.json"
cmp "$tmp/result.json" diagonals/checks/WeightsA/proof.json
python3 -B plot.py > "$tmp/witnesses.svg"
cmp "$tmp/witnesses.svg" docs/witnesses.svg
python3 -I -B atlas/read.py 100 192 255 --seen > "$tmp/student"
cmp "$tmp/student" atlas/student-run.txt
python3 -I -B atlas/read.py 100 192 260 --seen > "$tmp/student2"
cmp "$tmp/student2" atlas/student-run-2.txt
if [ "${1:-}" = "--full" ]; then
    python3 -I -B atlas/read.py --check
    c++ -O3 -std=c++17 atlas/validate.cpp -o "$tmp/atlas"
    python3 -I -B atlas/read.py --derived > "$tmp/recipe-input"
    "$tmp/atlas" --derived < "$tmp/recipe-input"
    python3 -I -B orders/index.py
    python3 -I -B orders/credits.py
    python3 -I -B orders/eight/check.py
    python3 -I -B orders/gallery.py
    python3 -I -B orders/transfer.py
    python3 -I -B orders/latest.py
    python3 -I -B orders/cover.py
    python3 -I -B orders/span/check.py
    python3 -I -B orders/batch53/check.py
    python3 -I -B orders/rotation/check.py
    python3 -I -B orders/rotation/corners.py
    python3 -I -B orders/cycles/switch.py
    python3 -B orders/cycles/cycles57.py
    python3 -I -B walk/pilot/check.py
    c++ -O3 -std=c++20 walk/pilot/lift2.cpp -o "$tmp/lift"
    (cd "$tmp" && ./lift 100 5 0) < walk/pilot/inputs.txt
    cmp "$tmp/spectrum.tsv" walk/pilot/spectrum.txt
    mkdir "$tmp/later"
    (cd "$tmp/later" && "$tmp/lift" 100 5 0) < walk/pilot/later.txt
    cmp "$tmp/later/spectrum.tsv" walk/pilot/later-spectrum.txt
    c++ -O3 -std=c++17 orders/range201/triples.cpp -o "$tmp/triples"
    "$tmp/triples" orders/range201/points/*.txt > "$tmp/det"
    awk '{t+=$4; b+=$5} END {if (NR!=71 || t!=205825024 || b) exit 1}' "$tmp/det"
    c++ -O3 -std=c++17 orders/cycles/twelve57.cpp -o "$tmp/twelve"
    (cd orders/cycles && "$tmp/twelve") > "$tmp/cycles"
    cmp "$tmp/cycles" orders/cycles/local.txt
    python3 -I -B walk/paired/check.py
    python3 -I -B fixed/groups/check.py
    python3 -I -B fixed/overlap/check.py --sample
    python3 -I -B large/range_table.py
    python3 -I -B survey/check.py
    python3 -I -B walk/check.py
    python3 -I -B walk/repairs.py
    python3 -I -B sampling/check.py
    python3 -I -B walk/exchanges.py
    python3 -I -B walk/compare.py
    sh family/check.sh
    python3 -I -B large/check.py
fi
echo "All requested checks passed"
