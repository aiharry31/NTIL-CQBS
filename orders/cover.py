"""Certify strict ratios on consecutive grid sizes by carrying each witness forward."""
import argparse
import csv
from fractions import Fraction
import io
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0,str(HERE))
from gallery import lookup
from index import validate, board, candidates
from latest import merge


def cover():
    data = lookup(HERE/'latest.csv')
    out = io.StringIO()
    w = csv.writer(out,lineterminator='\n')
    w.writerow(['ratio','n','k','last'])
    sides = set()
    for t in (186,180,175,170):
        n = 81
        count = 0
        while n<=500:
            k = int(data[n]['k'])
            last = min(500,(100*k-1)//t)
            if last<n:
                break
            assert t*last < 100*k and (last==500 or 100*k <= t*(last+1))
            w.writerow([str(Fraction(t,100)),n,k,last])
            sides.add(n)
            n = last+1
            count += 1
        assert n > 81
        print(f'{count} boards cover 81 to {n-1} at k/n > {t/100:.2f}',file=sys.stderr)
    return out.getvalue(),sides


def check(folder,used):
    data,boards = merge(folder)
    from gallery import stored_boards
    archive = dict(stored_boards())
    _,choices = candidates()
    catalog = lookup(HERE/'index.csv')
    for r in data:
        n = r['n']
        if n not in used:
            continue
        if n in boards:
            pts = boards[n]
        else:
            assert r['method']=='archive'
            kind = catalog[n]['method']
            pts = archive[n] if kind == 'survey' else board(n,kind,choices[n][kind],folder)
        assert len(set(pts)) == len(pts) == r['k'], n
        validate(n,set(pts),exhaustive=False)
    print(len(used),'distinct witnesses checked.')


if __name__=='__main__':
    if not __debug__:
        raise SystemExit('Run with assertions enabled.')
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--print-csv',action='store_true')
    parser.add_argument('--bases',type=Path,help='also check the geometry using local catalogue boards')
    args = parser.parse_args()
    text,used = cover()
    if args.print_csv:
        print(text,end='')
    else:
        assert (HERE/'cover.csv').read_text()==text
        if args.bases:
            check(args.bases,used)
