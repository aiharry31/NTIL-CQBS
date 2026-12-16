"""Recover the frozen million-order table or materialize a single construction."""
import argparse
import csv
import hashlib
import math
import os
import subprocess
import sys
import tempfile
from collections import Counter
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from anchors import parameters

LIMIT = 1_000_000
DIGEST = 'ba2ded46e6f53396a1cadbf9d113536cb2f16fb67c00acf308113d4137a2540e'


def baseline():
    values = [0]
    with (HERE / 'baseline.csv').open() as f:
        for row in csv.DictReader(f):
            start, end, k, step = map(int, row.values())
            assert start == len(values) and end >= start and k >= values[-1] and step >= 0
            values.extend(k + i*step for i in range(end-start+1))
    assert len(values) == 64001 and values[-1] == 104749
    return values


def crops(q, gap):
    # Keep a histogram of intersections between the discarded columns and rows.
    counts = {}
    best, arg = 0, 2
    for d in range(1, min(q//2, gap)+1):
        if d > 1:
            for i in range(d):
                residue = (2*i+1)*(d-1) % q
                counts[residue] = count = counts.get(residue, 0)+1
                if count > best:
                    best, arg = count, residue
            for j in range(1, d-1):
                residue = (2*d-1)*j % q
                counts[residue] = count = counts.get(residue, 0)+1
                if count > best:
                    best, arg = count, residue
        yield 2*q-d, (3*(q-1)-4*d+2+best, arg*((q+1)//2) % q)


def entries(target=None):
    bounds = baseline()
    params = parameters()
    assert all(500009 % j for j in range(2, math.isqrt(500009)+1))
    assert not any(all(k % j for j in range(2, math.isqrt(k)+1))
                   for k in range(500001, 500009))
    for (p, c, a, b), q in zip(params, [r[0] for r in params[1:]] + [500009]):
        if target is not None and not 2*p <= target < 2*q:
            continue
        cuts = dict(crops(q, 2*(q-p)))
        for n in range(2*p, min(2*q, LIMIT+1)):
            if target is not None and n != target:
                continue
            ref = bounds[n] if n <= 64000 else max(bounds[-1], 3*(p-1))
            k = 3*p-1 if n == 2*p else 3*p+1
            if n in cuts and cuts[n][0] > k:
                size, coeff = cuts[n]
                yield (n, ref, size, size-ref, q, coeff, 0, 0, 'crop', n)
            else:
                yield (n, ref, k, k-ref, p, c, a, b, 'ray2' if n == 2*p else 'ray4', min(n, 2*p+1))


def scan(output=None):
    digest = hashlib.sha256()
    wins = total = 0
    methods = Counter()
    if output:
        output.write('n,baseline,k,delta,p,c,a,b,method,need\n')
    for n, row in enumerate(entries(), 10):
        assert row[0] == n and 0 < row[2] <= 2*n
        line = ','.join(map(str, row))+'\n'
        digest.update(line.encode())
        if output:
            output.write(line)
        total += 1
        wins += row[3] > 0
        methods[row[8]] += 1
    assert (total, wins) == (999991, 970840), (total, wins)
    assert methods == {'crop':352555, 'ray2':41536, 'ray4':605900}
    assert digest.hexdigest() == DIGEST, digest.hexdigest()
    print(total, 'orders checked,', wins, 'above frozen reference. Table SHA256', DIGEST)


def emit(row, path):
    n, ref, k, delta, p, c, a, b, kind, need = row
    h = p//2
    d = 2*p-n if kind == 'crop' else 0
    assert 0 <= d <= h and n >= need
    bottom = {a, b} if kind != 'crop' else set()
    top = {p-a, p-b} if kind == 'ray4' else set()
    written = 0
    with path.open('x') as f:
        print(n, k, file=f)
        for x in range(d-h, p+h+1):
            ys = []
            if x in bottom:
                ys.append(0)
            if x % p:
                y = c*pow(x, -1, p) % p
                for v in (y, y+p):
                    if v >= d and (x < 0 or x > p or (y <= h) == (v < p)):
                        ys.append(v)
            if x in top:
                ys.append(2*p)
            for y in ys:
                assert 0 <= x+h-d < n and 0 <= y-d < n
                print(x+h-d, y-d, file=f)
                written += 1
    assert written == k
    return [str(p), str(c), str(d-h), str(d), kind]


def verify_sample():
    with tempfile.TemporaryDirectory() as tmp:
        exe = Path(tmp) / 'linear'
        subprocess.run([os.environ.get('CXX','c++'), '-O3', '-std=c++20',
                        HERE/'linear.cpp', '-o', exe], check=True)
        for n in [10, 15, 2018, 2019, 984453, 1000000]:
            row, = entries(n)
            file = Path(tmp) / f'{n}.txt'
            args = emit(row, file)
            subprocess.run([exe, file, *args], check=True)


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Assertions required')
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument('--table', type=Path, help='write all rows to a new CSV')
    mode.add_argument('--board', type=int, help='select an order between 10 and 1000000')
    mode.add_argument('--samples', action='store_true')
    parser.add_argument('--out', type=Path, help='write the selected board to a new TXT')
    args = parser.parse_args()
    if args.out and args.board is None:
        parser.error('--out requires --board')
    if args.board is not None:
        if not 10 <= args.board <= LIMIT:
            parser.error('expected 10 through 1000000')
        r, = entries(args.board)
        print('n baseline k delta p c a b method need')
        print(*r)
        if args.out:
            emit(r, args.out)
    elif args.table:
        with args.table.open('x') as f:
            scan(f)
    elif args.samples:
        verify_sample()
    else:
        scan()
