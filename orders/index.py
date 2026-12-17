"""Index the discrete experiments. Keep the formula sweep and historical survey separate."""
import argparse
import csv
import hashlib
import io
import json
from collections import Counter, defaultdict
from functools import lru_cache
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
sys.path[:0] = [str(ROOT), str(ROOT/'large')]
from range_table import baseline
from verify import images, insert, read_board, read_rle, rotate, validate


def rows(file):
    with file.open() as f:
        return list(csv.DictReader(f))


def txt(n, points):
    return f'{n} {len(points)}\n' + ''.join(f'{x} {y}\n' for x,y in points)


def sha(text):
    return hashlib.sha256(text.encode()).hexdigest()


def decode(row):
    n, k = int(row['n']), int(row['k'])
    pts = [divmod(int(i), n) for i in row['ids'].split()]
    assert len(pts) == k
    validate(n, pts, exhaustive=False)
    if 'symmetry' in row:
        q = set(pts)
        t = rotate(n, q)
        assert row['symmetry'] == ('rot4' if t == q else 'rot2' if rotate(n, t) == q else 'none')
    return pts


def check_hits():
    seen, counts = set(), Counter()
    def key(n, q):
        return n, min(tuple(sorted(v)) for v in images(n, q))
    for r in rows(HERE/'hits.csv'):
        n, k = int(r['n']), int(r['k'])
        pts = decode(r)
        identity = key(n, pts)
        assert identity not in seen
        seen.add(identity)
        counts[n,k] += 1
    assert counts == {(103,196):1, (105,198):6, (105,200):1, (107,202):1,
                      (115,216):22, (117,220):2}
    earlier = rows(HERE/'earlier.csv')
    assert [(r['n'],r['k']) for r in earlier] == [
        ('103','194'), ('105','196'), ('107','200'), ('115','214'), ('117','218')]
    for r in earlier:
        n = int(r['n'])
        assert sha(txt(n, decode(r))) == r['sha256']
        assert key(*read_board(ROOT/f'data/band/{n}.txt')) in seen


def candidates():
    ref = baseline()
    groups = defaultdict(dict)
    for label, path in [('survey', ROOT/'survey/best.csv'), ('small', HERE/'small.csv'),
                        ('band', ROOT/'data/band/index.csv'), ('edit', HERE/'edits.csv'),
                        ('window', HERE/'windows.csv')]:
        for r in rows(path):
            n, k = int(r['n']), int(r['k'])
            assert label not in groups[n] and 0 < k <= 2*n
            if label == 'small':
                decode(r)
            else:
                assert int(r.get('effective') or r.get('catalogue') or r.get('baseline')) == ref[n]
            if label == 'band':
                p = ROOT/f'data/band/{n}.txt'
                assert sha(p.read_text()) == r['sha'] and len(read_board(p)[1]) == k
            if label in ('window', 'edit'):
                assert k > ref[n] and int(r['src']) in SOURCES
            groups[n][label] = r
    return ref, groups


def table(ref, groups):
    direct = {}
    for row in rows(ROOT/'survey/catalogue-credits.csv'):
        n = int(row['n'])
        direct[n] = max(direct.get(n, 0), int(row['k']))
    result = []
    for n, group in sorted(groups.items()):
        method = max(group, key=lambda key: int(group[key]['k']))
        r = group[method]
        k = int(r['k'])
        needs = int(r['src']) if 'src' in r else n if method == 'survey' and n >= 4000 else ''
        old = group.get('survey',{}).get('k', '')
        result.append([n,k,ref[n],k-ref[n],direct.get(n,''),old,k-int(old) if old else '',
                       method,needs,r.get('trial',''),r.get('symmetry',r.get('rotation',''))])
    out = io.StringIO()
    w = csv.writer(out, lineterminator='\n')
    w.writerow('n k baseline delta stored_k survey_k change_from_survey method base_needed trial symmetry'.split())
    w.writerows(result)
    return out.getvalue()


SOURCES = {int(r['n']): r['sha256'] for r in rows(HERE/'bases.csv')}


@lru_cache(maxsize=20)
def source(folder, n):
    if folder is None:
        raise SystemExit(f'Supply --bases DIR containing {n}.txt or {n}.rle (see orders/bases.csv)')
    p = folder / f'{n}.txt'
    size, points = read_board(p) if p.exists() else read_rle(folder/f'{n}.rle')
    # Originals are in the scan order of the source RLE.
    assert size == n and sha(txt(n, sorted(points, key=lambda q: q[::-1]))) == SOURCES[n], n
    return frozenset(points)


def transform(folder, kind, r):
    n = int(r['n'])
    size, x0, y0 = (int(r[k]) for k in ('src','x0','y0'))
    old = source(folder, size)
    if kind == 'window':
        assert 0 <= x0 <= size-n and 0 <= y0 <= size-n
        q = {p for p in old if x0 <= p[0] < x0+n and y0 <= p[1] < y0+n}
    else:
        assert x0 <= 0 and y0 <= 0 and x0+n >= size and y0+n >= size
        q = set(old)
        if r['drop']:
            q.remove(tuple(map(int, r['drop'].split())))
        cells = list(map(int, r['add'].split()))
        assert len(cells) % 2 == 0
        for xy in zip(cells[::2], cells[1::2]):
            assert xy not in old
            insert(q, xy)
    pts = {(x-x0,y-y0) for x,y in q}
    assert len(pts) == int(r['k']) and all(0 <= x < n and 0 <= y < n for x,y in pts)
    return pts


def board(n, kind, r, folder):
    if kind == 'band':
        return read_board(ROOT/f'data/band/{n}.txt')[1]
    if kind == 'small':
        return set(decode(r))
    if kind in ('edit','window'):
        return transform(folder, kind, r)
    if n >= 4000:
        data = json.loads((ROOT/f'survey/edits/{n}.json').read_bytes())
        pts = set(source(folder, n))
        assert SOURCES[n] == data['base_sha256']
        for p in data['removed']:
            pts.remove(tuple(p))
        for p in data['added']:
            insert(pts, tuple(p))
        assert all(0 <= x < n and 0 <= y < n for x,y in pts)
        return pts
    for file in sorted((ROOT/'survey/boards').glob('*.txt')):
        for line in file.read_text().splitlines():
            trial, order, k, *cells = map(int, line.split())
            if order == n:
                pts = list(zip(cells[::2], cells[1::2]))
                assert trial == int(r['trial']) and len(pts) == k
                assert sha(txt(n,pts)) == r['sha256']
                return set(pts)
    raise ValueError(n)


def school_table():
    """Follow the program and starting board of every survey run in the interval."""
    trials = {r['trial']:r for r in rows(ROOT/'survey/trials.csv')}
    scores = defaultdict(lambda:[0,0,0])
    for r in trials.values():
        n, k = int(r['n']), int(r['k'])
        if r['program'] != 'student-cpp' or not 81 <= n <= 500:
            continue
        row = r
        path = set()
        mixed = False
        while row['start'].startswith('trial-'):
            parent = row['start'][6:]
            assert parent not in path
            path.add(parent)
            row = trials[parent]
            assert int(row['n']) == n
            mixed |= row['program'] != 'student-cpp'
        assert row['start'] in ('empty','catalogue')
        scores[n][2] = max(scores[n][2], k)
        if not mixed:
            scores[n][1] = max(scores[n][1], k)
            if r['start'] == 'empty':
                scores[n][0] = max(scores[n][0], k)
    out = io.StringIO()
    w = csv.writer(out, lineterminator='\n')
    w.writerow('n baseline survey_k school_empty school_only school_any_start'.split())
    for r in rows(ROOT/'survey/best.csv'):
        n = int(r['n'])
        if 81 <= n <= 500:
            w.writerow([n,r['effective'],r['k'],*scores[n]])
    return out.getvalue()


def filtered(text):
    lines = text.splitlines()
    return '\n'.join([lines[0]]+[s for s in lines[1:] if int(s.split(',')[3]) > 0])+'\n'


def check_examples(public, groups):
    files = {int(p.stem) for p in (HERE/'boards').glob('*.txt')}
    expected = {int(r['n']) for r in public if int(r['delta']) > 0 and r['stored_k']
                and r['method'] == 'survey' and not r['base_needed']}
    assert expected == files and len(files) == 14
    for n in sorted(files):
        size, pts = read_board(HERE/f'boards/{n}.txt')
        assert n == size and pts == board(n, 'survey', groups[n]['survey'], None)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--bases', type=Path, help='folder of reference boards in RLE or TXT')
    parser.add_argument('--verify-derived', action='store_true')
    parser.add_argument('--board', type=int)
    parser.add_argument('--out', type=Path)
    args = parser.parse_args()
    ref, groups = candidates()
    text = table(ref, groups)
    assert text == (HERE/'index.csv').read_text()
    public = list(csv.DictReader(io.StringIO(text)))
    if args.out and args.board is None:
        parser.error('--out requires --board')
    if args.board is not None:
        n = args.board
        if n not in groups:
            parser.error('not in orders/index.csv, see large/range_table.py for formula bounds')
        row, = [v for v in public if int(v['n']) == n]
        print(row)
        if args.out:
            method = row['method']
            q = board(n,method,groups[n][method],args.bases)
            assert len(q) == int(row['k'])
            with args.out.open('x') as f:
                f.write(txt(n,sorted(q)))
        return
    check_hits()
    assert filtered(text) == (HERE/'improved.csv').read_text()
    assert school_table() == (HERE/'school.csv').read_text()
    check_examples(public, groups)
    above = [r for r in public if int(r['delta'])>0]
    assert (len(public),len(above),sum(bool(r['stored_k']) for r in above)) == (1108,971,24)
    assert sum(int(r['change_from_survey'] or 0)>0 for r in public) == 45
    assert sum(81<=int(r['n'])<=500 for r in above) == 330
    print(len(public), 'distinct orders,', len(above), 'above the frozen reference,',
          sum(bool(r['stored_k']) for r in above), 'at directly listed sizes.')
    if args.verify_derived:
        for label in ('edit','window'):
            for group in groups.values():
                if label in group:
                    transform(args.bases, label, group[label])
        for n in (4000,8000,16000,32000):
            r = groups[n]['survey']
            assert len(board(n,'survey',r,args.bases)) == int(r['k'])
        print('All 232 edits, 411 windows and four large survey transformations checked.')


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Assertions required')
    main()
