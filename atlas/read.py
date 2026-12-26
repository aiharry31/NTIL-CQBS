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
STREAM_HASH = '1bda280d76f33ae011fd023b7e8c4450a8a7adfb661487ee06845cba8693fcbc'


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


def combine(base, updates):
    """Merge two canonical streams. A repeated class may add sources and poses."""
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


def baseline(size=None, points=None):
    result = blocks('blocks.csv', size, points)
    for index in ('updates.csv', 'updates-20261221.csv'):
        result = combine(result, blocks(index, size, points))
    return result


def additions_190():
    """Read the indexed 26 December batch in its published order."""
    for i, item in enumerate(table('100-190-additions-20261226.csv'), 17030):
        require(int(item['index']) == i and item['path'] == f'100-190/{i}.txt',
                '190 addition index')
        data = (ROOT / item['path']).read_bytes()
        require(sha(data) == item['sha256'], '190 addition checksum')
        header, *lines = data.splitlines()
        require(header == b'100 190' and len(lines) == 190, '190 addition count')
        pts = [tuple(map(int, line.split())) for line in lines]
        require(len(set(pts)) == 190 and all(0 <= x < 100 and 0 <= y < 100 for x,y in pts),
                '190 addition coordinates')
        v = [100*x+y for x,y in pts]
        require(pts == min(transform(100,v,op) for op in range(8)), '190 addition canonical form')
        rotation = sum(transform(100,v,op) == pts for op in range(4))
        require(rotation == int(item['rotation']), '190 addition rotation')
        group = 'earlier-searches' if i <= 17033 else 'KN04' if i == 17034 else 'TL05-690'
        require(item['source_group'] == group, '190 addition source group')
        yield 100,190,1 << 26,1,rotation,1,v


def merged(size=None, points=None):
    result = baseline(size, points)
    if size in (None,100) and points in (None,190):
        result = combine(result, iter(sorted(additions_190(), key=lambda row: row[-1])))
    return result


def records(size=None, points=None):
    # Preserve the published file numbers for lookups, including PR duplicate reports.
    if (size, points) == (100, 192):
        by_hash = {sha(text(100, transform(100, row[-1], 0))): row
                   for row in merged(size, points)}
        for item in table('100-192.csv'):
            yield by_hash.pop(item['sha256'])
        require(not by_hash, 'unindexed 192-point class')
    elif (size, points) == (100, 190):
        # The earlier source tables refer to these numbers.
        yield from baseline(size, points)
        yield from additions_190()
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


def check_190():
    # Each recorded extension can be replayed from a published 188-point representative.
    pairs = {int(p['index_190']): p for p in table('100-190-pairs.csv')}
    methods = {int(p['index_190']): p for p in table('100-190-student-method.csv')}
    require(len(pairs) == 2821 and len(methods) == 7 and
            len(pairs.keys() & methods.keys()) == 5, '190 sources')
    needed = {int(p['index_188']) for p in pairs.values()}
    bases = {i: v for i,(_,_,m,_,_,_,v) in enumerate(records(100,188), 1)
             if i in needed and m & (1 << 22)}
    old = {tuple(row[-1]) for row in combine(blocks('blocks.csv',100,190),
                                             blocks('updates.csv',100,190))}
    require(len(old) == 14310, 'previous 190 count')
    observed = 0
    for i,(_,_,m,s,_,_,v) in enumerate(baseline(100,190), 1):
        require(bool(m & (1 << 23)) == (i in pairs) and
                bool(m & (1 << 24)) == (i in methods), '190 flags')
        previous = tuple(v) in old
        require(previous or i in pairs or i in methods, 'missing 190 source')
        if i in pairs:
            p = pairs.pop(i)
            b = bases[int(p['index_188'])]
            q = int(p['point_id'])
            u, w = int(p['pose_188']), int(p['pose_190'])
            require(0 <= u < 8 and 0 <= w < 8 and 0 <= q < 10000 and
                    int(p['in_previous_190']) == previous, 'pair reference')
            restored = transform(100,b,u) + [divmod(q,100), divmod(9999-q,100)]
            require(sorted(restored) == transform(100,v,w), 'pair replay')
        if i in methods:
            p = methods.pop(i)
            ops = set(map(int,p['observed_poses'].split()))
            require(not previous and int(p['also_paired']) == bool(m & (1 << 23))
                    and p['sha256'] == sha(text(100,transform(100,v,0)))
                    and ops and all(0 <= op < 8 and s & (1 << op) for op in ops),
                    'student method')
            observed += len({tuple(transform(100,v,op)) for op in ops})
    require(not pairs and not methods and observed == 13, '190 coverage')


def audit(stream):
    counts = {}
    added_190 = 0
    peaks = {}
    for i,p in enumerate(table('100-192.csv'), 1):
        require(int(p['index']) == i and p['path'] == f'100/{i:03d}.txt', '192 index')
        require(p['sha256'] not in peaks, 'duplicate 192-point class')
        peaks[p['sha256']] = p
    students = {'student_run': 'student-run.txt', 'student_run_2': 'student-run-2.txt'}
    teacher_ids = set()
    changes = {int(p['k']): p for p in table('changes-20261221.csv')}
    sources = {k: [0]*5 for k in changes}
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
        if m >> 21:
            require(n == 100 and k in changes, 'unexpected update')
            for j in range(5):
                sources[k][j] += (m >> (21+j)) & 1
        if m & (1 << 26):
            require((n,k,m) == (100,190,1 << 26), 'overlap in 190 additions')
            added_190 += 1
        if (n,k) == (200,362):
            require(text(n,transform(n,v,0)) == (ROOT/f'200-{a[0]}.txt').read_bytes(), '362')
        if (n,k) == (100,192):
            data = text(n,transform(n,v,0))
            p = peaks.pop(sha(data))
            require(int(p['rotation']) == r and (ROOT/p['path']).read_bytes() == data, '192')
            if m & (1 << 20):
                original = ROOT / students.pop(p['example'])
                require(not p['SET11'] and not p['teacher_id'] and
                        not (m & (1 << 21)) and s == 16 and
                        text(n,transform(n,v,4)) == original.read_bytes(), 'student-run')
            else:
                j = int(p['teacher_id'])
                require(m & (1 << 21) and p['SET11'] == (str(j) if j <= 353 else ''),
                        'teacher cross-reference')
                teacher_ids.add(j)
    require(not peaks and not students and teacher_ids == set(range(1,393)), '192 coverage')
    require(added_190 == 20, '190 additions coverage')
    for k,p in changes.items():
        current = counts[100,k][0] - (added_190 if k == 190 else 0)
        require(int(p['n']) == 100 and int(p['before']) + int(p['added']) ==
                int(p['after']) == current and
                sources[k] == list(map(int,list(p.values())[5:])), '100 changes')
    require(sum(int(p['added']) for p in changes.values()) == 18299, '100 additions')
    check_190()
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
