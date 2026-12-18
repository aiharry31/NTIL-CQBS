"""No third party dependency. Run python3 corners.py to check all given examples, originals and completed squares."""
from pathlib import Path as P
from itertools import combinations
from math import comb
from collections import Counter
import hashlib,json,sys
def need(x):
    if not x:raise ValueError('coordinate, decomposition or conflict check failed')
def digest(n,S):
    return hashlib.sha256((f'{n} {len(S)}\n'+''.join(f'{x} {y}\n'for x,y in sorted(S))).encode()).hexdigest()
def det(a,b,c):
    return (b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0])
def verify(row):
    n=row['n'];S=set(map(tuple,row['points']));k=len(S)
    need(k==len(row['points']) and k%4==2 and all(0<=x<n and 0<=y<n for x,y in S))
    need(row['sha']==digest(n,S))
    R=lambda p:(n-1-p[1],p[0])
    need({R(R(p))for p in S}==S)
    B=S-{R(p)for p in S};need(len(B)==2);A=S-B
    need({R(p)for p in A}==A and all(R(p)!=p for p in A))
    q=[min(B)]
    for i in range(3):q.append(R(q[-1]))
    need({q[0],q[2]}==B and q[1]not in S and q[3]not in S and len(set(q))==4)
    allpts=sorted(A|set(q));bad=[]
    for (x,y),(u,v),(p,w) in combinations(allpts,3):
        if (x-u)*(v-w)==(y-v)*(u-p):
            h=frozenset([(x,y),(u,v),(p,w)]);need(not h<=S);bad.append(h)
    edge=[];only=[]
    for i,a in enumerate(q):
        b=q[(i+1)%4];C=[p for p in A if det(a,b,p)==0]
        need(len(C)<=1)
        if C:edge.append(C[0]);only.append(frozenset([a,b,C[0]]))
    need(len(edge)==len(bad)in(0,4) and set(bad)==set(only))
    cut=[];pairings=[]
    if edge:
        need([R(p)for p in edge]==edge[1:]+edge[:1] and len(set(edge))==4)
        support=set.union(*map(set,bad))
        need(len(support)==8 and not set.intersection(*map(set,bad)))
        cut=[sorted(d)for d in combinations(sorted(support),2)if all(set(d)&h for h in bad)]
        need(len(cut)==2 and {frozenset(d)for d in cut}=={frozenset(q[::2]),frozenset(q[1::2])})
        for i in (1,3):
            touching=[sorted(h-{q[i]}) for h in bad if q[i] in h]
            need(len(touching)==2 and all(set(t).issubset(S)for t in touching) and not set(touching[0])&set(touching[1]))
            pairings.append(touching)
    return dict(id=row['id'],n=n,k=k,groups=len(A)//4,square=q,on_sides=edge,conflicts=len(edge),covers=cut,blockers=pairings,old=comb(k,3),tested=comb(k+2,3))
def canonical(a):return json.dumps(a,ensure_ascii=False,sort_keys=True,indent=1)+'\n'
def main(d,build=False):
    data=json.loads((d/'boards.json').read_text());assert data
    rows=[verify(a) for a in data]
    need(len(set(r['id']for r in rows))==len(data))
    need(rows[0]['conflicts']==4 and rows[1]['conflicts']==0)
    q=d/'facts.json'
    if build:
        with q.open('x')as h:h.write(canonical(rows))
    else:need(q.read_text()==canonical(rows))
    print('OK',len(rows),'including two small examples. Completed diagrams, determinant count',sum(r['tested']for r in rows))
    print('Excluding examples',Counter(r['conflicts']for r in rows[2:]),'determinants',sum(r['tested']for r in rows[2:]))
if __name__=='__main__':main(P(__file__).resolve().parent)
