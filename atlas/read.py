"""Extract or verify the NTIL-CQBS configuration archive with Python 3.10+."""
import argparse
import base64
import csv
import hashlib
import io
import json
import lzma
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parent
STREAM_HASH = '65b98b388db7d12d12168280c658055ada78355b7a128c445436769172b69c42'


def require(condition, reason):
    if not condition:
        raise ValueError(reason)


def table(name):
    with (ROOT / name).open(encoding='utf-8') as f:
        yield from csv.DictReader(f)


def sha(data):
    return hashlib.sha256(data).hexdigest()


def unpack(paths):
    return lzma.decompress(base64.b64decode(b''.join(p.read_bytes() for p in paths)))


def text(n, points):
    return (f'{n} {len(points)}\n' + ''.join(f'{x} {y}\n' for x, y in points)).encode()


def boards(prefix, digests):
    f = io.BytesIO(unpack(sorted(ROOT.glob(prefix + '-*.txt'))))
    result = {}
    while line := f.readline():
        n, k = map(int, line.split())
        points = [tuple(map(int, f.readline().split())) for _ in range(k)]
        require(n not in result and sha(text(n, points)) == digests[n], str(n))
        require(len(set(points)) == k and all(0 <= min(x,y) <= max(x,y) < n
                                               for x,y in points), str(n))
        result[n] = points
    return result


def selected(size=None, geometry=False):
    rows = {int(b['n']): b for b in table('selected.csv')}
    current = {int(b['n']): int(b['k']) for b in table('../orders/batch53/current.csv')}
    require(current == {n: int(b['k']) for n,b in rows.items()}, 'selected sizes')
    basic = boards('selected', {n: b['sha256_original'] for n,b in rows.items()})
    seeds = boards('seeds', {int(b['n']): b['sha256'] for b in table('../orders/bases.csv')})
    recipes = {b['n']: b for b in json.loads((ROOT / 'derived.json').read_text())}
    require(len(basic) == 510 and len(recipes) == 557 and len(rows) == 1067
            and set(basic) | set(recipes) == set(rows), 'coverage')
    if geometry:
        for n,pts in seeds.items():
            print(n,len(pts),0,*sorted(n*x+y for x,y in pts))
    for n,b in rows.items():
        if size is not None and n != size:
            continue
        if n in basic:
            v = basic[n]
        else:
            a = recipes[n]
            x,y = a['x'],a['y']
            v = [(u-x,w-y) for j,(u,w) in enumerate(seeds[a['source']])
                 if j != a['skip'] and x <= u < x+n and y <= w < y+n]
            v.extend((u-x,w-y) for u,w in a['extra'])
            require(a['sha'] == b['sha256_original'] and a['k'] == len(v), str(n))
            require(len(set(v)) == len(v) and all(0 <= u < n and 0 <= w < n for u,w in v), str(n))
        data = text(n,v)
        require(current[n] == len(v) and sha(data) == b['sha256_original'], f'selection {n}')
        if geometry and n in recipes:
            print(n,len(v),len(a['extra']),*(n*x+y for x,y in v))
        yield data


def integers(raw):
    value = shift = 0
    for b in raw:
        value |= (b & 127) << shift
        if b < 128:
            yield value
            value = shift = 0
        else:
            shift += 7
            require(shift < 35, 'integer overflow')
    require(not shift, 'truncated integer')


def blocks(index, size, points):
    for b in table(index):
        if size is not None and not int(b['first']) <= size <= int(b['last']):
            continue
        j = int(b['block'])
        raw = unpack(ROOT / 'data' / f'{j:03d}-{i:02d}.txt'
                     for i in range(1, int(b['parts'])+1))
        require(sha(raw) == b['sha256'], f'block {j}')
        it = integers(raw)
        for _ in range(int(b['classes'])):
            n,k,m,s,r,c = next(it),next(it),next(it),next(it),next(it),next(it)
            count = (k+r-1)//r
            if (size is not None and n != size) or (points is not None and points != k):
                for _ in range(count):
                    next(it)
                continue
            v = []
            q = 0
            for _ in range(count):
                q += next(it)
                v.append(q)
                if r > 1 and q != n*n-1-q:
                    v.append(n*n-1-q)
                    if r == 4:
                        z = (n-1-q%n)*n+q//n
                        v.extend((z,n*n-1-z))
            v.sort()
            require(len(v) == k, 'orbit expansion')
            yield n,k,m,s,r,c,v
        require(next(it,None) is None, f'extra data {j}')


def merged(size=None, points=None):
    """Merge two canonical streams. A repeated class may add sources and poses."""
    base = blocks('blocks.csv', size, points)
    updates = blocks('updates.csv', size, points)
    a, b = next(base, None), next(updates, None)
    while a is not None and b is not None:
        left, right = (a[0], a[1], a[-1]), (b[0], b[1], b[-1])
        if left < right:
            yield a
            a = next(base, None)
        elif right < left:
            yield b
            b = next(updates, None)
        else:
            n,k,m,s,r,c,v = a
            require(r == b[4], 'inconsistent rotation')
            yield n,k,m | b[2],s | b[3],r,c + b[5],v
            a, b = next(base, None), next(updates, None)
    if a is not None:
        yield a
        yield from base
    if b is not None:
        yield b
        yield from updates


def records(size=None, points=None):
    # Preserve the published file numbers for lookups, including PR duplicate reports.
    if (size, points) == (100, 192):
        by_hash = {sha(text(100, transform(100, row[-1], 0))): row
                   for row in merged(size, points)}
        for item in table('100-192.csv'):
            yield by_hash.pop(item['sha256'])
        require(not by_hash, 'unindexed 192-point class')
    else:
        yield from merged(size, points)


def transform(n, v, op):
    result = []
    for q in v:
        x,y = divmod(q,n)
        if op & 4:
            x,y = y,x
        for _ in range(op & 3):
            x,y = n-1-y,x
        result.append((x,y))
    return sorted(result)


def audit(stream):
    counts = {}
    peaks = {}
    for i,p in enumerate(table('100-192.csv'), 1):
        require(int(p['index']) == i and p['path'] == f'100/{i:03d}.txt', '192 index')
        require(p['sha256'] not in peaks, 'duplicate 192-point class')
        peaks[p['sha256']] = p
    students = {'student_run': 'student-run.txt', 'student_run_2': 'student-run-2.txt'}
    teacher_ids = set()
    h = hashlib.sha256()
    for n,k,m,s,r,c,v in records():
        line = (' '.join(map(str,(n,k,m,s,r,c,*v))) + '\n').encode()
        h.update(line)
        if stream:
            sys.stdout.buffer.write(line)
        a = counts.setdefault((n,k), [0]*16)
        a[0] += 1
        a[1] += s.bit_count()
        a[2] += c
        a[{4:3,2:4,1:5}[r]] += 1
        for i,bit in enumerate((2,3,6,7,8,12,16,17,18,20),6):
            a[i] += (m >> bit) & 1
        if (n,k) == (200,362):
            require(text(n,transform(n,v,0)) == (ROOT/f'200-{a[0]}.txt').read_bytes(), '362')
        if (n,k) == (100,192):
            data = text(n,transform(n,v,0))
            p = peaks.pop(sha(data))
            require(int(p['rotation']) == r and (ROOT/p['path']).read_bytes() == data, '192')
            if m & (1 << 20):
                original = ROOT / students.pop(p['example'])
                require(not p['SET11'] and s == 16 and
                        text(n,transform(n,v,4)) == original.read_bytes(), 'student-run')
            else:
                teacher_ids.add(int(p['SET11']))
    require(not peaks and not students and teacher_ids == set(range(1,354)), 'SET11')
    require(h.hexdigest() == STREAM_HASH, 'stream hash')
    require(counts == {(int(b['n']),int(b['k'])): list(map(int,list(b.values())[2:]))
                       for b in table('counts.csv')}, 'counts')
    require({key:a[7] for key,a in counts.items() if a[7]} ==
            {(int(b['n']),int(b['k'])):int(b['distinct_with_finals'])
             for b in table('../orders/batch53/classes.csv')}, '282 runs')
    print(sum(a[0] for a in counts.values()), 'classes, stream SHA-256', h.hexdigest(), file=sys.stderr)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('n', type=int, nargs='?')
    parser.add_argument('k', type=int, nargs='?')
    parser.add_argument('index', type=int, nargs='?', default=1)
    actions = parser.add_mutually_exclusive_group()
    for name in ('stream','check','selected','all','derived'):
        actions.add_argument('--'+name, action='store_true')
    views = parser.add_mutually_exclusive_group()
    views.add_argument('--pose', type=int, choices=range(8), default=0)
    views.add_argument('--seen', action='store_true')
    args = parser.parse_args()
    if args.derived:
        for _ in selected(geometry=True):
            pass
        return
    if args.check or args.stream:
        if args.check:
            print(sum(1 for _ in selected()), 'selected configurations verified', file=sys.stderr)
        audit(args.stream)
        return
    if args.n is None or (not args.selected and args.k is None):
        parser.error('supply n k [index] or --selected n')
    if args.selected:
        data = next(selected(args.n), None)
        if data is None:
            parser.error('size absent from selected.csv')
        sys.stdout.buffer.write(data)
        return
    found = False
    for i,(n,k,m,s,r,c,v) in enumerate(records(args.n,args.k),1):
        if args.all or i == args.index:
            found = True
            ops = [j for j in range(8) if s & (1<<j)] if args.seen else [args.pose]
            for op in ops:
                sys.stdout.buffer.write(text(n,transform(n,v,op)))
            if not args.all:
                break
    if not found:
        parser.error('no such configuration in counts.csv')


if __name__ == '__main__':
    main()
