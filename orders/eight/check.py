"""Verify final witnesses for the 45 empty-board searches. Optionally replay to first hit."""
import csv
from hashlib import sha256
from math import comb
from pathlib import Path
import re
import subprocess
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(ROOT))
from verify import images, read_board, rotate, validate


def rows(path):
    with path.open(encoding='utf-8') as f:
        return list(csv.DictReader(f))


def canonical(n, points):
    def shift(q):
        a, b = min(x for x, _ in q), min(y for _, y in q)
        return tuple(sorted((x-a, y-b) for x, y in q))
    return min(shift(q) for q in images(n, points))


def check():
    results = rows(HERE/'outcomes.csv')
    runs = {t['seed']: t for t in results}
    sizes = rows(HERE/'session.csv')
    assert len(runs) == len(results) == 45 and len(sizes) == 9
    previous = {int(r['n']): int(r['k']) for r in rows(HERE.parent/'earlier.csv')}
    improved = set()
    for row in sizes:
        n, old = int(row['n']), int(row['prev'])
        data = [t for t in results if int(t['n']) == n]
        scores = [int(t['k']) for t in data]
        assert len(data) == int(row['trials']) == 5
        assert min(scores) == int(row['minimum']) and max(scores) == int(row['best'])
        assert scores.count(max(scores)) == int(row['highest_witnesses'])
        assert max(scores)-old == int(row['changes'])
        assert previous.get(n, old) == old
        assert len(read_board(ROOT/f'data/band/{n}.txt')[1]) == max(old, max(scores))
        improved.update(t['seed'] for t in data if int(t['k']) > old)
    winners = rows(HERE/'witnesses.csv')
    assert {r['seed'] for r in winners} == improved and len(winners) == len(improved) == 8
    seen = set()
    triples = pairs = 0
    for w in winners:
        n, k, seed = int(w['n']), int(w['k']), w['seed']
        t = runs[seed]
        assert (int(t['n']), int(t['k']), int(w['prev'])) == (n, k, previous[n])
        stem = f'{n}_{k}_{seed}'
        board = HERE/(stem+'.txt')
        assert sha256(board.read_bytes()).hexdigest() == w['sha'] == t['sha']
        side, pts = read_board(board)
        assert n == side and k == len(pts)
        validate(n, pts)
        turned = rotate(n, pts)
        assert rotate(n, turned) == pts and w['rot'] == ('rot4' if turned == pts else 'rot2')
        seen.add((n, canonical(n, pts)))
        assert int(w['triples']) == comb(k, 3) and int(w['lines']) == comb(k, 2)
        triples += comb(k, 3)
        pairs += comb(k, 2)
        lean = (HERE/f'Grid{stem}.lean').read_text()
        assert w['sha'] in lean and f'l.length = {k}' in lean
        assert f'p.1 < {n} ∧ p.2 < {n}' in lean
        listed = re.findall(r'^def pts\d+ : List Pt := \[?\((\d+),(\d+)\)', lean, re.M)
        assert len(listed) == k and {(int(x), int(y)) for x, y in listed} == pts
        assert not re.search(r'\b(sorry|native_decide|admit|axiom|unsafe)\b', lean)
        args = w['args'].split()
        assert len(args) == 15 and args[0] == str(n) and args[2] == seed
        assert args[7:10] == ['empty', '23000000', '0'] and 0 < int(w['first']) <= 23000000
        assert all(x.isdecimal() or x == 'empty' for x in args)
    assert (len(seen), triples, pairs) == (8, 11990576, 173434)
    print('45 trials, 8 improved final boards,', triples, 'triples and', pairs, 'pairs.', flush=True)
    return winners


def replay(winners):
    with TemporaryDirectory() as temp:
        exe = Path(temp)/'both'
        subprocess.run(['c++', '-std=c++20', '-O3', '-ftrapv', HERE/'bandboth.cpp', '-o', exe], check=True)
        for row in winners:
            work = Path(temp)/row['seed']
            work.mkdir()
            args = row['args'].split()
            args[8] = row['first']
            subprocess.run([exe, *args], cwd=work, stdout=subprocess.DEVNULL, check=True)
            assert sha256((work/'out.txt').read_bytes()).hexdigest() == row['sha']
            print('MATCH', row['n'], row['k'], row['seed'], flush=True)


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Run with assertions enabled.')
    verified = check()
    if '--replay' in sys.argv:
        replay(verified)
