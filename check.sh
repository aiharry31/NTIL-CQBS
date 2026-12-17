#!/bin/sh
set -eu
export LC_ALL=C
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS >/dev/null
python3 -B -m unittest test_verify
python3 -I -B verify.py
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
if [ "${1:-}" = "--full" ]; then
    python3 -I -B orders/index.py
    python3 -I -B orders/credits.py
    python3 -I -B orders/eight/check.py
    python3 -I -B orders/gallery.py
    python3 -I -B orders/transfer.py
    python3 -I -B orders/latest.py
    python3 -I -B orders/cover.py
    python3 -I -B orders/span/check.py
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
