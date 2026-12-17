#!/bin/sh
set -eu
cd "$(dirname "$0")"
lean=${LEAN:-lean}
"$lean" --version
out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT
for file in lean/S0*.lean lean/T*.lean lean/E.lean lean/N112.lean example24/Example.lean orders/eight/Grid*.lean orders/recent/Grid*.lean; do
    echo "$file"
    "$lean" -j1 "$file" > "$out/report"
    cat "$out/report"
    if grep -E 'sorryAx|error:|declaration uses' "$out/report"; then exit 1; fi
done
cd diagonals
export LEAN_PATH="$out"
python3 -I -B src/diagproof.py checks/WeightsA/b*.json > "$out/weights.json"
cmp checks/WeightsA/proof.json "$out/weights.json"
python3 -I -B src/diagleangen.py "$out" checks/WeightsA/b200.json BoardPrice
cmp checks/LeanCost/BoardPrice.lean "$out/BoardPrice.lean"
for module in BoardPrice Mass PriceAll FourLines; do
    "$lean" -j1 -o "$out/$module.olean" "checks/LeanCost/$module.lean" > "$out/$module.log"
    cat "$out/$module.log"
    if grep -E 'sorryAx|error:|declaration uses' "$out/$module.log"; then exit 1; fi
done
grep -F "'GridCost.at_most_103' depends on axioms: [propext, Classical.choice, Quot.sound]" "$out/FourLines.log"
