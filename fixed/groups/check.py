"""Check the paired enumeration summaries and the unrestricted zero-break cases."""
import csv
import json
from math import comb
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path[:0] = [str(ROOT), str(ROOT/'walk/paired')]
from corners import free
from verify import read_board, rotate, validate


def check():
    with (HERE/'counts.csv').open() as stream:
        records = list(csv.DictReader(stream))
    assert len(records) == 30
    totals = 0
    for name, expected in [('E',(129,9160915)), ('S01',(0,55472)), ('S02',(0,138168))]:
        old = read_board(ROOT/f'data/featured/{name}.txt')[1]
        validate(100,old,exhaustive=False)
        keep = old & rotate(100,old)
        assert rotate(100,keep) == keep
        b = len(keep)//4
        assert b == (47 if name=='E' else 48)
        if name=='E':
            assert set(free(keep)) == {(30,30),(69,69),(30,69),(69,30)}
        else:
            assert not set(free(keep))
        rows = [r for r in records if r['board']==name]
        assert [int(r['d']) for r in rows] == list(range(1,11))
        assert tuple(sum(int(r[k]) for r in rows) for k in ['rapid_left','prefix_left']) == expected
        for r in rows:
            d = int(r['d'])
            count = int(r['masks'])
            hist = {int(k):int(v) for k,v in (t.split(':') for t in r['histogram'].split())}
            assert sum(hist.values()) == count == comb(b,d)
            assert sum(k*v for k,v in hist.items()) == int(r['groups'])
            need = d + len(old) - len(keep)
            assert sum(v for k,v in hist.items() if k*2>=need) <= int(r['capacity'])
            assert sum(v for k,v in hist.items() if k*4>=need) >= int(r['capacity'])
            assert int(r['legal_eq_or_better']) == 0
            totals += count
    assert totals == 24296527050
    tables = json.loads((HERE/'whole.json').read_text())
    for name, profile in tables.items():
        assert len(profile)==10
        size = 13 if name=='S01' else 12
        assert all(len(row)==size and min(row)>=0 for row in profile)
        minima = [next(i for i,v in enumerate(row) if v) for row in profile]
        assert minima == ([2,*range(4,13)] if name=='S01' else [1,*range(3,12)])
    assert sum(map(sum,tables['S01']))==3563778539
    print('Matched 30 archived layers covering',totals,'choices. No full search replay.')


if __name__ == '__main__':
    check()
