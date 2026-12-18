"""A two-step exchange must spend all four deletions on A minus B."""
from itertools import combinations
from pathlib import Path
import sys

BASE = Path(__file__).resolve().parent
sys.path.insert(0,str(BASE.parents[1]))
from verify import read_board, validate, insert, images


def midpoints(left,right):
    n,a=read_board(BASE/left)
    m,b=read_board(BASE/right)
    assert m==n and len(a)==len(b) and len(a-b)==4
    for q in (a,b):
        validate(n,q,False)
    results=[]
    for x in combinations(a-b,2):
        for y in combinations(b-a,2):
            pts=(a & b) | set(x)
            try:
                for p in y:
                    insert(pts,p)
            except ValueError:
                continue
            results.append(pts)
    print(n, len(a & b), 'shared. Intermediates:',len(results))
    return results


if __name__=='__main__':
    assert sorted(map(sorted,midpoints('U.txt','V.txt'))) == sorted(
        sorted(read_board(BASE/f'{name}.txt')[1]) for name in ['X','Y'])
    assert not midpoints('200/b10.txt','200/b00.txt')
    a,b=[read_board(BASE/f'200/b{bits}.txt')[1] for bits in ['10','00']]
    assert max(len(a & t) for t in images(200,b))==358
