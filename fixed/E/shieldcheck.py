"""Python >=3.10. Pure integer verification. No reliance on the optimizer.
Usage: python3 -I -B shieldcheck.py E.txt blockers.txt > counts.csv
Checks exact maxima and orbit counts for all translates and all orientations
of the *given core* in squares of order 100 through 127. Not global counts.
"""
from itertools import combinations,product
from collections import Counter
from pathlib import Path
import sys,csv
def require(test,reason):
    if not test:raise ValueError(reason)
def R(p):return (99-p[1],p[0])
def rot(p,j):
    for _ in range(j):p=R(p)
    return p
def orbit(p):return {rot(p,j)for j in range(4)}
def col(p,q,r):
    x,y=p;a,b=q;u,v=r
    return (x-a)*(y-v)==(x-u)*(y-b)
def plus(a,b):
    return [v+w for v,w in zip(a+[0]*max(0,len(b)-len(a)),b+[0]*max(0,len(a)-len(b)),strict=True)]
def mul(*factors):
    p=[1]
    for a in factors:
        h=[0]*(len(p)+len(a)-1)
        for i,v in enumerate(p):
            for j,w in enumerate(a):h[i+j]+=v*w
        p=h
    while len(p)>1 and p[-1]==0:p.pop()
    return p
def predicted(r,tag):
    # Count by number of new points beyond the indicated mandatory set.
    u=[1,1]
    base=[1] if r==0 else mul(u,u,[r+1,r-1],[r+1,r-1])
    if r>=26:base=plus(base,mul([0,4],u,u,[r-25,r-26],[r-24,r-25]))
    half=[] if r%2 else ([1] if r==0 else [1,0,2,0,1])
    quarter=[] if r%2 else ([1] if r==0 else [1,0,0,0,1])
    if tag=='E':
        labelled=base;fixed=plus(base,half);d=2
    elif tag=='Q':
        labelled=mul([1,4,2],base)
        fixed=plus(plus(labelled,mul([1,0,2],half or [0])),mul([2],quarter or [0]));d=4
    else:raise KeyError(tag)
    require(len(fixed)==len(labelled)and all(x%d==0 for x in fixed),'Burnside')
    return labelled,[x//d for x in fixed]
def inspect(base,cert):
    lines=Path(base).read_text(encoding='ascii').splitlines()
    require(lines[0].split()==['100','190']and len(lines)==191,'header')
    E={tuple(map(int,l.split()))for l in lines[1:]}
    require(len(E)==190 and all(0<=x<100 and 0<=y<100 for x,y in E),'coordinates')
    Q=E&{R(p)for p in E}
    corners=orbit((30,30));border=orbit((-1,68));far=orbit((-26,124))
    possible=corners|border|far
    require(len(Q)==188 and E-Q=={(30,30),(69,69)} and not Q&possible and {R(p) for p in Q}==Q,'core')
    require({x for x,y in Q}>={0,99}and {y for x,y in Q}>={0,99},'span')
    # Exhaust all relative whole-grid motions. A board containing two copies
    # of Q must have |intersection| >= 376 - 2*127 = 122. Only identical copies
    # meet that threshold. Q's stabilizer consists exactly of its rotations.
    for f in (0,1):
        for j in range(4):
            image={rot((y,x)if f else(x,y),j) for x,y in Q}
            count=Counter((x-a,y-b)for x,y in Q for a,b in image)
            require(count[0,0]==(0 if f else 188),'stabilizer')
            require(max([c for p,c in count.items()if p!=(0,0)])<=12,'shift')
    rest=set(product(range(-27,127),repeat=2))-Q
    indexed=sorted(Q)
    with Path(cert).open(encoding='ascii')as f:
        require(f.readline().split()==['x','y','i','j'],'certificate header')
        m=0
        for s in f:
            x,y,i,j=map(int,s.split());p=(x,y)
            require(p in rest and 0<=i<j<188 and col(p,indexed[i],indexed[j]),'bad obstruction')
            rest.remove(p);m+=1
    require(m==23516 and rest==possible,'coverage')
    V=sorted(possible);bit={p:1<<j for j,p in enumerate(V)}
    bad=set()
    for triple in combinations(sorted(Q|possible),3):
        if col(*triple):bad.add(sum(bit.get(p,0)for p in triple))
    require(all(a.bit_count()>=2 for a in bad),'invalid core or singleton')
    good=[False]*4096
    for a in range(4096):
        good[a]=not any(a&b==b for b in bad)
        if sum(bool(a&bit[p]) for p in far)<=1:
            require(good[a]==(not any((a&bit[p])and(a&bit[R(p)]) for p in corners)),'interaction')
    rotate=[[sum(bit[rot(p,j)]for p in V if a&bit[p]) for a in range(4096)]for j in range(4)]
    required=sum(bit[p]for p in E-Q)
    def shifted(a,b,r,j):
        for _ in range(j):a,b=r-b,a
        return a,b
    W=csv.writer(sys.stdout,lineterminator='\n')
    W.writerow(['n','fixed_base','k','labelled_fixed_orientation','D4_classes','max_k'])
    for r in range(28):
        n=r+100
        buckets={u:(Counter(),Counter())for u in 'EQ'}
        for a,b in product(range(r+1),repeat=2):
            mask=sum(bit[p]for p in V if 0<=a+p[0]<n and 0<=b+p[1]<n)
            require(sum(bool(mask&bit[p]) for p in far)<=1,'two distant sites')
            acts=[shifted(a,b,r,j)for j in range(4)]
            c=mask
            while True:
                if good[c]:
                    for u in ('Q','E'):
                        if u=='E'and c&required!=required:continue
                        group=(1,2,3)if u=='Q'else(2,)
                        key=(a,b,c);k=188+c.bit_count()
                        lc,hc=buckets[u];lc[k]+=1
                        if all(key<=(*acts[j],rotate[j][c])for j in group):hc[k]+=1
                if not c:break
                c=(c-1)&mask
        for u,offset in [('E',190),('Q',188)]:
            lc,hc=buckets[u];mx=max(lc)
            pred=predicted(r,u)
            for cnt,coeff in zip([lc,hc],pred,strict=True):
                require([cnt[i]for i in range(offset,mx+1)]==coeff,('poly',n,u))
            require(mx==(190 if r==0 else 192 if r==1 else 194 if r<=26 else 195),'max')
            for k in range(offset,mx+1):W.writerow([n,u,k,lc[k],hc[k],mx])
    print('PASS. Verified 23516 blocked sites, 12 open sites and 56 order/base pairs.',file=sys.stderr)
if __name__=='__main__':
    inspect(*sys.argv[1:])
