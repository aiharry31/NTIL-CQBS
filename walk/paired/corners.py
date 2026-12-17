"""100 x 100. Read E (x y per row), retaining the order if needed elsewhere.
Only the Python standard library is required. This is an independent direct
test of the 46 special boards. It does not re-enumerate the two windows.
"""
import sys
from pathlib import Path
from itertools import combinations,product
from collections import Counter
from math import gcd,comb
def R(s):return frozenset((99-y,x) for x,y in s)
def orb(p):
    t=frozenset([p])
    for _ in range(3):t=t|R(t)
    return t
def collinear(p,q,z):
    x,y=p;u,v=q;a,b=z
    return (u-x)*(b-y)==(v-y)*(a-x)
def sub(S):
    for i in range(len(S)+1):
        for t in combinations(sorted(S),i):yield frozenset(t)
def free(Y):
    # A column already containing two Y points cannot receive another.
    c=Counter(x for x,y in Y);r=Counter(y for x,y in Y)
    for x,y in product(range(100),repeat=2):
        if c[x]==2 or r[y]==2 or (x,y)in Y:continue
        lines=set()
        for a,b in Y:
            u,v=a-x,b-y
            d=gcd(u,v)
            if u<0 or (u==0 and v<0):d=-d
            slope=(u//d,v//d)
            if slope in lines:break
            lines.add(slope)
        else:yield (x,y)
def prove(path):
    raw=[tuple(map(int,r.split()))for r in Path(path).read_text().splitlines()]
    if raw[0]==(100,190):raw=raw[1:]
    E=frozenset(raw);H=E&R(E);U=orb((30,30));B=orb((30,24))
    assert len(raw)==len(E)==190 and all(0<=x<100 and 0<=y<100 for x,y in E)
    assert all(not collinear(*t)for t in combinations(E,3))
    assert len(H)==188 and R(H)==H and B<=H and E-H=={(30,30),(69,69)}
    assert set(free(H))==U
    # Adjacent corners are incompatible on every board that retains B.
    for p,q in combinations(sorted(U),2):
        guards=[z for z in B if collinear(p,q,z)]
        opposite=p[0]+q[0]==p[1]+q[1]==99
        assert len(guards)==int(not opposite)
        if guards:print('blocked',p,q,guards[0])
    options=set(sub(E-H))|set(sub(R(E)-H))
    assert len(options)==7
    allsets=set();hits=set();samples=[]
    for z in sorted(p for p in H-B if max(p)<50):
        Z=orb(z);Y=H-Z
        assert len(Y)==184 and B<=Y and set(free(Y))==Z|U
        allowed={A|V for A in sub(Z)for V in options}
        assert len(allowed)==112
        # All allowed sets lie inside E or R(E). Every other possibility
        # contains two adjacent U corners, obstructed by a point of B.
        for A in sub(Z|U):
            check=Y|A
            assert (A in allowed)==(check<=E or check<=R(E))
            assert A in allowed or any(collinear(p,q,b)for p,q in combinations(A&U,2)for b in B)
        assert [sum(len(a)==i for a in allowed) for i in range(7)]==[1,8,24,36,29,12,2]
        samples.append(z)
        for a in allowed:
            P=Y|a
            if len(P)==190:hits.add(P)
            allsets.add(P)
    assert len(samples)==46 and len(allsets)==4837 and hits=={E,R(E)}
    assert Counter(map(len,allsets))=={184:46,185:368,186:1104,187:1656,188:1289,189:372,190:2}
    print('PASS',len(samples),'starting boards, 112 distinct supersets each (including itself)')
    print('labelled union',len(allsets),dict(sorted(Counter(map(len,allsets)).items())))
    print('190 labels:',len(hits),', modulo rotation: 1')
    return samples
if __name__ == '__main__':
    prove(Path(__file__).resolve().parents[2]/'data/featured/E.txt')
