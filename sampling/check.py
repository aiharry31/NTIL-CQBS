"""Check 24 fixed trials and match their hits to the published C4 cores."""
import argparse
import csv
import math
import os
import subprocess
import sys
import tempfile
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import combinations
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
sys.path.insert(0, str(ROOT))
from verify import read_board, rotate, validate


def table(file, delimiter=','):
    with file.open() as stream:
        return list(csv.DictReader(stream, delimiter=delimiter))


def board(row, size):
    codes = list(map(int, row['points'].split()))
    points = {divmod(c, 100) for c in codes}
    assert len(codes) == len(points) == size and points == rotate(100, points)
    validate(100, points, exhaustive=(size == 188))
    return points


def least_blocked(points):
    # Walk each secant in both directions at its primitive lattice step.
    blocked = Counter()
    for a, b in combinations(points, 2):
        dx, dy = b[0] - a[0], b[1] - a[1]
        g = math.gcd(dx, dy)
        for sign in (1, -1):
            x, y = a
            u, v = sign * dx // g, sign * dy // g
            while 0 <= x < 100 and 0 <= y < 100:
                if (x, y) not in points:
                    blocked[x, y] += 1
                x, y = x + u, y + v
    assert len(blocked) == 9812
    return min(blocked.values())


def level(row):
    return tuple(int(row[k]) for k in ('budget', 'next', 'entries', 'denominator', 'reservoir'))


def weight(path):
    budget, target = -1, 240
    value = Fraction(math.comb(2500, 47))
    for i, (b, g, n, den, kept) in enumerate(path, 1):
        assert (b, g) == (budget, target)
        assert den == 1280 * (1 if b == -1 else 84 + 84 * 144 // (b*b))
        assert 0 <= n <= den and kept == min(n, 1280)
        assert (not n or g == 0) == (i == len(path))
        value *= Fraction(n, den)
        budget, target = g, max(0, g - max(1, g // 25))
    assert path and (not value or budget == 0)
    return value


def replay(ids, trials, paths, hits):
    with tempfile.TemporaryDirectory() as tmp:
        exe = Path(tmp) / 'sampler'
        subprocess.run([os.environ.get('CXX', 'c++'), '-std=c++20', '-O3',
                        ROOT / 'search/streamlevels2.cpp', '-o', exe], check=True)
        for i in ids:
            folder = Path(tmp) / str(i)
            folder.mkdir()
            row = trials[i-1]
            args = ['100', '4', row['seed'], '188', '188', '14', '1280', 'empty',
                    '84', '0', '25', '240', '1', '144']
            subprocess.run([exe, *args], cwd=folder, check=True, stdout=subprocess.DEVNULL)
            assert [level(r) for r in table(folder / 'paths.tsv', '\t')] == paths[i]
            assert read_board(folder / 'out.txt') == (100, board(row, int(row['best'])))
            actual = []
            for line in (folder / 'hits.txt').read_text().splitlines():
                step, _, cost, size, *codes = line.split()
                assert int(cost) == 0 and len(codes) == int(size) == 188
                actual.append((int(step), {divmod(int(c), 100) for c in codes}))
            assert actual == hits[i]
            print('Replay OK', i)


def check(ids):
    trials = table(HERE / 'trials.csv')
    assert [int(t['trial']) for t in trials] == list(range(1, 25))
    assert len({int(t['seed']) for t in trials}) == 24
    cores = [tuple(map(int, line.split())) for f in sorted((ROOT / 'walk').glob('core-*.txt'))
             for line in f.read_text().splitlines()]
    assert len(cores) == len(set(cores)) == 3237
    paths, hits = defaultdict(list), defaultdict(list)
    for r in table(HERE / 'levels.csv'):
        paths[int(r['trial'])].append(level(r))
    assert set(paths) == set(range(1, 25)) and sum(map(len, paths.values())) == 2256
    matched = []
    for row in table(HERE / 'hits.csv'):
        i, step, index = (int(row[k]) for k in ('trial', 'step', 'core'))
        points = board(row, 188)
        reps = [(x, y) for x, y in points if x < 50 and y < 50]
        key = min(tuple(sorted(x*50+y for x, y in reps)), tuple(sorted(y*50+x for x, y in reps)))
        assert 1 <= index <= len(cores) and cores[index-1] == key
        assert least_blocked(points) == 2
        hits[i].append((step, points))
        matched.append((i, step, index))
    assert matched == [(7, 16297010, 156), (12, 16109907, 1730), (12, 19071646, 3122),
                       (16, 15931731, 24), (18, 15703904, 1476)]
    weights = []
    for i, row in enumerate(trials, 1):
        count = int(row['best'])
        final = board(row, count)
        value = weight(paths[i])
        assert (value > 0) == bool(hits[i]) == (count == 188)
        if hits[i]:
            assert any(final == points for _, points in hits[i])
        else:
            assert count == 184
        weights.append(value)
    assert weights.index(max(weights)) + 1 == 18
    assert round(100 * max(weights) / sum(weights), 2) == Fraction(5607, 100)
    print('24 trials, 4 successes, 5 known classes. Minimum blocking lines per empty site = 2.')
    print('Model diagnostics only. Largest share %.2f%%, median 0.' % (100 * max(weights) / sum(weights)))
    if ids:
        replay(ids, trials, paths, hits)


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Assertions required')
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--replay', type=int, nargs='+', choices=range(1, 25))
    check(parser.parse_args().replay)
