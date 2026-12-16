"""All completions on a fixed 200-point core extracted from six 210-point hits.
Python 3 standard library only. No dependence on the search engine.
"""
from pathlib import Path
from itertools import combinations
from math import gcd,comb
from collections import Counter
import sys,csv,hashlib,json
N=112
def R(s):return frozenset((111-y,x)for x,y in s)
def J(s):return frozenset((y,x)for x,y in s)
def read(p):
    lines=[tuple(map(int,t.split()))for t in Path(p).read_text().splitlines()]
    n,k=lines[0];pt=frozenset(lines[1:])
    assert n==N and len(pt)==k==len(lines)-1
    assert all(0<=x<n and 0<=y<n for x,y in pt)
    return pt
def plain(p,s):
    with p.open('x')as w:
        print(N,len(s),file=w)
        for x,y in sorted(s):print(x,y,file=w)
def check(s):
    assert all((x-a)*(v-b)!=(y-b)*(u-a) for (x,y),(u,v),(a,b)in combinations(s,3))
    assert set(Counter(x for x,y in s).values())<= {1,2}
    assert set(Counter(y for x,y in s).values())<= {1,2}
def poly(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return c
def free(H):
    # Delete every entire old secant. Check separately by counting directions.
    have=set((x,y)for x in range(N)for y in range(N))-H
    for (x,y),(u,v)in combinations(H,2):
        g=gcd(u-x,v-y);p=(u-x)//g;q=(v-y)//g
        for t in [-1,1]:
            i=x+p*t;j=y+q*t
            while 0<=i<N and 0<=j<N:
                have.discard((i,j));i+=p*t;j+=q*t
    def one(x,y):
        dirs=set()
        for a,b in H:
            g=gcd(x-a,y-b)
            if x<a or (x==a and y<b):g=-g
            v=((x-a)//g,(y-b)//g)
            if v in dirs:return False
            dirs.add(v)
        return True
    assert have=={(x,y)for x in range(N)for y in range(N)if (x,y)not in H and one(x,y)}
    return sorted(have)
def build(p,folder,rewalk=None):
    d=Path(folder);d.mkdir()
    S=read(p);assert len(S)==210;check(S)
    M=S&R(S)
    A=frozenset([(10,17),(10,25),(10,47)])
    groups=[A,R(A),R(R(A)),R(R(R(A)))]
    Z=frozenset([(15,15),(96,96)])
    assert S-M in (Z,R(Z))
    H=M-frozenset.union(*groups)
    assert R(H)==H and len(H)==200;check(H)
    shared=len(H&J(H));assert shared+20<200
    plain(d/'core.txt',H)
    for p1 in (Z,R(Z)):assert not (p1&H)
    F=free(H)
    assert frozenset(F)==frozenset.union(Z,R(Z),*groups)
    plain(d/'extra.txt',F)
    def line(a,b,c):
        x,y=a;u,v=b;i,j=c
        return (x-u)*(v-j)==(y-v)*(u-i)
    gone=[(a,b,c)for a,b in combinations(F,2)for c in H if line(a,b,c)]
    tr=[frozenset(q)for q in combinations(F,3)if line(*q)]
    assert len(gone)==4 and {frozenset([a,b])for a,b,c in gone}=={frozenset([z,w])for z in Z for w in R(Z)}
    assert len(tr)==4 and set(tr)==set(groups)
    mask=lambda v:sum(1<<F.index(p)for p in v)
    avoid=[mask([a,b])for a,b,c in gone]+[mask(g)for g in tr]
    hits=[];hist=Counter();half=Counter();quarter=Counter();canon=Counter();raw=Counter()
    for bits in range(1<<len(F)):
        if any(bits&e==e for e in avoid):continue
        W=frozenset(a for i,a in enumerate(F)if bits>>i&1)
        assert len(W)<=10
        k=len(W);hist[k]+=1
        if W==R(R(W)):half[k]+=1
        if W==R(W):quarter[k]+=1
        # A reflection cannot identify two completions since their two
        # 200-point cores overlap too little (see shared+20 above).
        w0=min(mask(W),mask(R(W)),mask(R(R(W))),mask(R(R(R(W)))))
        if bits==w0:canon[k]+=1
        if k==10:
            hits.append((bits,W,w0))
            raw[w0]+=1
    assert len(hits)==162 and S-H in {w for _,w,_ in hits}
    P=[1,4,2]
    for _ in range(4):P=poly(P,[1,3,3])
    assert P==[hist[k]for k in range(11)]
    for k in range(11):assert canon[k]*4==hist[k]+half[k]+2*quarter[k]
    assert Counter(raw.values())==Counter({2:9,4:36})
    with (d/'classes.txt').open('x')as w:
        for bits,V,k in hits:
            if bits!=k:continue
            T=V|H
            print(k,raw[k],len(T),*sorted(x*112+y for x,y in T),file=w)
    with (d/'counts.csv').open('x')as w:
        wr=csv.writer(w,lineterminator='\n')
        wr.writerow(['k','labelled','fixed_R180','fixed_R90','D4'])
        for i in range(11):wr.writerow([200+i,hist[i],half[i],quarter[i],canon[i]])
    if rewalk:
        log=[]
        for row in Path(rewalk).read_text().splitlines():
            step,_,energy,k,*vv=row.split()
            if int(k)!=210 or int(step)>614690:continue
            T=frozenset(divmod(int(t),112)for t in vv)
            assert len(T)==210 and len(vv)==210 and H<T and int(energy)==0
            b,w,g=next(r for r in hits if r[1]==T-H)
            log.append((int(step),b,g))
        assert [a for a,b,c in log]==[614688]*2+[614690]*4 and len(set(b for _,b,c in log))==6
        assert len({c for a,b,c in log})==3 and S-H in [w for b,w,g in hits if b==log[0][1]]
        with (d/'search.csv').open('x')as w:
            ww=csv.writer(w,lineterminator='\n');ww.writerow(['step','mask','class']);ww.writerows(log)
    report=dict(n=112,core=len(H),diagonal_overlap=shared,free=len(F),blocked_mixed=gone,blocked_triples=sorted([sorted(t)for t in tr]),polynomial=P,labelled_total=sum(P),total_orbits=sum(canon.values()),labelled_top=hist[10],classes_top=canon[10],half_turn_classes_top=half[10]//2)
    with (d/'summary.json').open('x')as w:json.dump(report,w,indent=2)
    print(report)
if __name__=='__main__':
    if not __debug__:raise RuntimeError('Do not disable checks')
    build(*sys.argv[1:])
