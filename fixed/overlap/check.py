"""Check the fixed and translated cases. Python 3.10+.
Default: compare archived profiles, shifts and lower layers, independently test
geometry and the sole equal-score move. --sample and --full require C++20.
"""
from pathlib import Path as P
from collections import Counter, defaultdict
from itertools import combinations, product
from hashlib import sha256
from tempfile import TemporaryDirectory
from math import gcd,comb
import csv,json,subprocess,sys
if not __debug__:raise SystemExit('Run without -O')
HERE=P(__file__).resolve().parent
def geom(S):
    L={}
    for (a,b),(u,v) in combinations(S,2):
        h,k=b-v,u-a
        g=gcd(h,k)
        if h<0 or h==0 and k<0:g=-g
        h//=g;k//=g;c=-h*a-k*b
        assert (h,k,c)not in L
        L[h,k,c]=((a,b),(u,v))
    assert len(L)==comb(len(S),2)
    return L
def rotate(S):return frozenset((99-y,x)for x,y in S)
def canon(S):
    seq=[]
    for X in [S,[(x,99-y)for x,y in S]]:
        for _ in range(4):seq.append(tuple(sorted(X)));X=rotate(X)
    return min(seq)
def enc(S):
    return ('100 '+str(len(S))+'\n'+''.join(f'{x} {y}\n'for x,y in sorted(S))).encode()
def table(f,k):
    M=[]
    for t,line in enumerate(f.splitlines(),1):
        i,*row=map(int,line.split())
        assert i==t and len(row)==k+1 and min(row)>=0 and max(row)>0
        M.append(row)
    return M
def crop(M,k):return [r[:k+1] for r in M if sum(r[:k+1])]
def score(M,b):
    return max([b]+[b+t-i for t,row in enumerate(M,1)for i,c in enumerate(row)if c])
def blocking(S,L):
    ctr=Counter()
    for (h,k,c),((x,y),_) in L.items():
        for a,b in ((k,-h),(-k,h)):
            u,v=x+a,y+b
            while 0<=u<100 and 0<=v<100:
                if (u,v)not in S:ctr[u,v]+=1
                u+=a;v+=b
    return Counter(ctr[p]for p in product(range(100),repeat=2)if p not in S)
def exchange(S,L,M):
    A={(30,69),(69,30)}
    assert rotate(S)-S==A
    edges=[w for (h,k,c),w in L.items()if any(h*x+k*y+c==0 for x,y in A)]
    assert len(edges)==4 and not any(x+y==99 for x,y in S)
    forced=[set(b)for b in combinations(set().union(*edges),2)if all(set(b)&set(e)for e in edges)]
    assert forced==[{(30,30),(69,69)}]and (S-forced[0])|A==rotate(S)
    geom(rotate(S))
    assert M[1][2]==1
def recompute(exe,S,k,q,M):
    r=subprocess.run([str(exe),str(k),str(q)],input=enc(S),stdout=subprocess.PIPE,stderr=subprocess.PIPE,check=True)
    ref=''.join(' '.join(map(str,[t,*v]))+'\n'for t,v in enumerate(crop(M,k),1))
    assert r.stdout.decode()==ref,(exe,k,q)
def audit(tag,exe,level):
    info=json.loads((HERE/(tag+'.json')).read_text());K=info['limit']
    hdr,*v=[tuple(map(int,r.split()))for r in (HERE.parents[1]/'data/featured'/(tag+'.txt')).read_text().splitlines()]
    S=frozenset(v);m=len(S);k=m-K
    assert hdr==(100,m) and len(v)==m==(190 if tag=='E'else 192)
    assert all(0<=min(x,y)<=max(x,y)<100 for x,y in v)
    L=geom(S);M=table(info['fixed'],K)
    H=blocking(S,L)
    assert M[0]==[H[i]for i in range(K+1)]
    ref=info['reference'];assert ref==crop(M,len(ref[0])-1)
    close=[(t,i,c)for t,row in enumerate(M,1)for i,c in enumerate(row)if c and i<=t]
    assert close==([(2,2,1)]if tag=='E'else []),close
    if tag=='E':exchange(S,L,M)
    if level:
        for quotient in (0,1):recompute(exe,S,8,quotient,M)
        if level==2:recompute(exe,S,K,1,M)
    # Count overlaps for all 39,601 possible translations. No bound on the
    # number of common rows is used here. Rectangular range additions suffice.
    a=[[0]*200 for i in range(200)]
    for x,y in S:
        u,v=99-x,99-y
        a[u][v]+=1;a[u+100][v]-=1;a[u][v+100]-=1;a[u+100][v+100]+=1
    shifts={}; groups=defaultdict(set)
    for i in range(199):
        for j in range(199):
            a[i][j]+=(a[i-1][j]if i else 0)+(a[i][j-1]if j else 0)-(a[i-1][j-1]if i*j else 0)
            if (i,j)==(99,99):assert a[i][j]==m;continue
            if a[i][j]<k:continue
            u,v=i-99,j-99
            C={(x+u,y+v)for x,y in S if 0<=x+u<100 and 0<=y+v<100}
            assert len(C)==a[i][j]
            shifts[u,v]=len(C);groups[canon(C)].add((u,v))
    rows=info['entries']
    assert len(rows)==info['count']==len(groups) and info['shifts']==len(shifts)
    paths=Counter();per={};ct=0;sample=0
    for i,C in enumerate(sorted(groups)):
        z=rows[i];h=len(C);b=h-k
        assert z['idx']==i and z['sha']==sha256(enc(C)).hexdigest() and z['budget']==b
        assert sorted(tuple(v)for v in z['groups'])==sorted(groups[C])
        f=z['profile']
        assert z['file']==sha256(f.encode()).hexdigest()
        T=table(f,b);best=score(T,h)
        assert best==z['max_size']and best<m
        assert sum(map(sum,T))==z['n']
        ct+=z['n'];paths[best]+=len(groups[C])
        for dx,dy in groups[C]:per[dx,dy]=(i,m-h,b,best)
        if level and (level==2 or (i%8==0 or i+1==len(rows))):
            recompute(exe,C,b if level==2 else min(b,8),0,T);sample+=1
    with (HERE/(tag+'.csv')).open()as f:
        w=list(csv.DictReader(f))
    assert len(w)==len(per) and {(int(z['dx']),int(z['dy'])):tuple(int(z[key])for key in ['group','cropped','budget','best'])for z in w}==per
    assert int(info['max_size'])==max(paths) and {int(j):v for j,v in info['frequencies'].items()}==paths and ct==info['masks']
    print(json.dumps(dict(case=tag,k=k,limit=K,profile=sum(map(sum,M)),minima=[next(j for j,c in enumerate(r)if c)for r in M],
           equal_or_better=close,shifts=len(shifts),groups=len(groups),max_shift=max(paths),translated_profile=ct,recomputed_groups=sample,mode=level)),flush=True)
if __name__=='__main__':
    level=2 if '--full'in sys.argv else int('--sample'in sys.argv)
    with TemporaryDirectory()as w:
        exe=P(w)/'site'
        if level:subprocess.run(['c++','-O3','-std=c++20','-ftrapv',HERE/'site_layers.cpp','-o',str(exe)],check=True)
        for k in ('E','S01','S02'):audit(k,exe,level)
    print('PASS',level)
