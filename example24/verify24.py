"""Independent exact arithmetic and exhaustive enumeration for one 24x24 partial configuration."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import json
def straight(a,b,c):
    return (b[0]-a[0])*(c[1]-a[1])==(c[0]-a[0])*(b[1]-a[1])
def good(s):
    return not any(straight(*v) for v in combinations(s,3))
def board(i):
    s=[tuple(map(int,r.split()))for r in (d/f'board{i:02}.txt').read_text().splitlines()]
    assert all(len(a)==2 and min(a)>=0 and max(a)<24 for a in s)
    assert len(set(s))==len(s) and good(s)
    return frozenset(s)
def rot(s):return frozenset((23-y,x) for x,y in s)
def pts(t):return frozenset(map(tuple,t))
if __name__=='__main__':
    import sys
    if not __debug__:raise RuntimeError('Enable assertions')
    d=Path(sys.argv[1] if len(sys.argv)>1 else '.')
    B=json.loads((d/'board.json').read_text())
    H=board(0);assert H==pts(B['base'])==rot(H) and len(H)==44
    pairs=list(combinations(H,2))
    A={p for p in product(range(24),repeat=2) if p not in H and not any(straight(p,*z)for z in pairs)}
    assert A==pts(B['free']) and len(A)==8
    valid=[];states=[]
    order=sorted(A)
    for m in range(256):
        W=frozenset(p for i,p in enumerate(order)if m>>i&1)
        if good(W|H):valid.append(W);states.append(m)
    N=[w for w in valid if not any(w<v for v in valid)]
    assert set(N)=={pts(m) for m in B['maximal']} and len(N)==len(B['maximal'])==10
    for i,v in enumerate(B['maximal']):
        assert board(i+1)==H|pts(v)
    counts=[sum(len(w)==i for w in valid)for i in range(9)]
    assert counts==[1,8,20,8,2,0,0,0,0]
    assert [w for w in valid if rot(w)==w]==[frozenset()]
    U,V=[q for q in N if len(q)==4]
    assert rot(U)==V and rot(V)==U and len(N)==10
    assert all(rot(rot(t))!=t for t in N if len(t)==2)
    T={frozenset(x)for x in combinations(A|H,3)if straight(*x)}
    assert T=={pts(x)for x in B['blocked']} and len(T)==16
    bars=[tuple(map(tuple,z))for z in B['barriers']]
    assert all(a!=b and {a,b}<=H for a,b in bars)
    assert all(any(straight(*z,p)for z in bars)for p in set(product(range(24),repeat=2))-A-H)
    print(json.dumps(dict(base=len(H),free=order,forbidden=len(T),counts=counts,maximal=sorted(map(len,N)),allowed_masks=states)))
