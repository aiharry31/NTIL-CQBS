"""Reconstruct the archived per-size winners and verify each pair of occupied sites."""
from pathlib import Path
from tempfile import TemporaryDirectory
from hashlib import sha256
from subprocess import run
from collections import Counter
import csv, os, sys, json

ROOT = Path(__file__).resolve().parent

def rows(name):
    with (ROOT / name).open(encoding='utf8') as f:
        return list(csv.DictReader(f))

def unpack(dest):
    trials = rows('trials.csv')
    best = rows('best.csv')
    assert len(trials) == 2024 and len(best) == 516
    maxima = {}
    for j, row in enumerate(trials, 1):
        n, k = int(row['n']), int(row['k'])
        assert j == int(row['trial']) and k - int(row['effective']) == int(row['delta'])
        maxima[n] = max(maxima.get(n, 0), k)
    winners = {int(r['n']): r for r in best}
    assert {n: int(r['k']) for n, r in winners.items()} == maxima
    assert all(trials[int(r['trial']) - 1] == r for r in best)
    assert sum(int(r['delta']) > 0 for r in best) == 387
    assert sum(int(winners[n]['delta']) > 0 for n in range(81, 501)) == 304
    paired = rows('paired.csv')
    difference = [int(r['cpp']) - int(r['local']) for r in paired]
    assert (sum(d>0 for d in difference), difference.count(0), sum(d<0 for d in difference)) == (27,39,14)
    print('Survey: 2024 trials, 516 sizes, 387 above snapshot, 304 in [81,500].')
    found = set()
    for batch in sorted((ROOT / 'boards').glob('*.txt')):
        for line in batch.read_text().splitlines():
            trial, n, k, *pairs = map(int, line.split())
            assert n not in found and len(pairs) == k*2
            assert trial == int(winners[n]['trial']) and k == maxima[n]
            found.add(n)
            body = f'{n} {k}\n' + ''.join(f'{x} {y}\n' for x, y in zip(pairs[::2], pairs[1::2]))
            assert sha256(body.encode()).hexdigest() == winners[n]['sha256'], n
            (dest / f'{n}.txt').write_bytes(body.encode())
    assert len(found) == 512 and set(maxima) - found == {4000,8000,16000,32000}
    for p in sorted((ROOT / 'edits').glob('*.json')):
        info = json.loads(p.read_text())
        n = int(p.stem)
        assert info['n'] == n
        adds, drops = (set(map(tuple,info[key])) for key in ('added','removed'))
        assert not adds & drops
        assert all(0 <= x < n and 0 <= y < n for x,y in adds|drops)
        assert int(winners[n]['stored_k']) + len(adds) - len(drops) == maxima[n]
        if len(sys.argv) > 1:
            base = (Path(sys.argv[1]) / f'{n}.txt').read_bytes()
            assert sha256(base).hexdigest() == info['base_sha256']
            original = {tuple(map(int,r.split())) for r in base.splitlines()[1:]}
            assert drops <= original and not adds & original
            points = sorted(original - drops | adds)
            assert len(points) == maxima[n]
            (dest / f'{n}.txt').write_text(f'{n} {len(points)}\n' + ''.join(f'{x} {y}\n' for x,y in points))

if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Assertions must be enabled')
    with TemporaryDirectory() as tmp:
        out = Path(tmp)
        unpack(out)
        exe = out / 'check'
        run([os.environ.get('CXX','c++'), '-std=c++20', '-O3', ROOT / 'exact.cpp','-o',exe],check=True)
        files = sorted(out.glob('*.txt'))
        result = run([exe, *files], check=True, text=True, stdout=-1)
        checks = [s.split('\t') for s in result.stdout.splitlines()]
        assert len(files) == len(checks) and all(r[4]=='OK' for r in checks)
        print('Checked',len(files),'boards,',sum(int(r[3]) for r in checks),'pairs.')
        if len(sys.argv)==1:
            print('Four large sizes: edit counts only. Supply original boards for full verification.')
