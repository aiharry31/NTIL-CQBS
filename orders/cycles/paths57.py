"""Replay the two specific runs, keeping the complete new output, including original CPU durations."""
import hashlib,sys,json,subprocess,os,math
from pathlib import Path
from datetime import datetime,timezone
from itertools import combinations,product
def now():return datetime.now(timezone.utc).isoformat()
def sha(f):return hashlib.sha256(f.read_bytes()).hexdigest()
def require(x):
    if not x:raise RuntimeError("inconsistent trial")
def geometry(n,S):
    V=sorted(S);free={p:[] for p in product(range(n),repeat=2) if p not in S}
    for (x,y),(u,v) in combinations(V,2):
        a=x-u;b=y-v;d=math.gcd(a,b)
        for sign in (-1,1):
            i,j=x,y;r=sign*a//d;t=sign*b//d
            while True:
                i+=r;j+=t
                if not(0<=i<n and 0<=j<n):break
                if (i,j)!=(u,v):free[(i,j)].append(((x,y),(u,v)))
    return free
def geometry_of_hits(n,records):
    A=[frozenset(divmod(int(x),n) for x in row[3:])for row in records]
    def turn(U):return frozenset((n-1-y,x)for x,y in U)
    def images(U):
        for i in range(4):
            yield U
            yield frozenset((y,x)for x,y in U)
            U=turn(U)
    for i,U in enumerate(A):
        require(len(U)==int(records[i][2]) and all(0<=x<n and 0<=y<n for x,y in U))
        require(turn(turn(U))==U and turn(U)!=U)
    require(len(A)==4 and turn(A[0])==A[1] and turn(A[2])==A[3] and A[2]not in images(A[0]))
    S=A[0]&A[2]
    V=sorted(q for q,b in geometry(n,S).items()if not b)
    require(len(V)<24)
    def col(p,q,r):
        return (q[0]-p[0])*(r[1]-p[1])==(q[1]-p[1])*(r[0]-p[0])
    edges=[(a,b,sorted(p for p in S if col(V[a],V[b],p)))for a,b in combinations(range(len(V)),2)]
    triples=[t for t in combinations(range(len(V)),3)if col(*(V[a] for a in t))]
    blocks=[{a,b} for a,b,z in edges if z]+list(map(set,triples))
    nums=[];supports=[]
    for k in range(len(V)+1):
        legal=[t for t in combinations(range(len(V)),k)if all(not e.issubset(t)for e in blocks)]
        if k>=4:supports+=legal
        nums.append(len(legal))
    return dict(n=n,k=len(A[0]),common=len(S),intersections=[[len(a&b) for b in A]for a in A],vertices=V,edges=[t for t in edges if t[2]],triples=triples,counts=nums,completions=supports,
      newA=sorted(A[0]-S),newB=sorted(A[2]-S),minblocked=[min(map(len,geometry(n,A[i]).values()))for i in (0,2)])
def trimcpu(p):
    a=[]
    for line in p.read_text().splitlines():
        v=line.split()
        if v[1]!='cpu':require(math.isfinite(float(v[1]))and float(v[1])>=0)
        a.append([v[0]]+v[2:])
    return a
def main(base,root):
    root.mkdir(); data=json.loads((base/'sessions.json').read_bytes())
    for ident in ['Free200_551172','Ray200_517200']:
        t=next(q for q in data if q['trial']==ident);step=root/ident;step.mkdir()
        r=dict(utc=now(),trial=t)
        e=base/t['engine']/'bandboth.cpp'
        require(t['command'][7]=='empty')
        with (step/'compiler.log').open('x') as cc:
            subprocess.run([os.getenv('CXX','c++'),'-std=c++20','-O3','-ftrapv',str(e),'-o','check'],cwd=step,stdout=cc,stderr=-2,check=True)
        print(ident,'begin',now(),flush=True)
        with (step/'run.log').open('x')as log:
            subprocess.run(['./check',*t['command']],cwd=step,stdout=log,stderr=-2,check=True)
        require(sha(step/'out.txt')==t['sha']==sha(base/'outputs'/(ident+'.txt')))
        for file,arc in [('hits.txt',base/'hits'/(ident+'.txt')),('trace.tsv',base/'traces'/(ident+'.txt'))]:
            actual=trimcpu(step/file)
            require(actual==trimcpu(arc))
            r[file]={'lines':len(actual),'old':sha(arc),'new':sha(step/file)}
            if file=='hits.txt':
                r['step']=[int(q[0])for q in actual]
                r['math']=geometry_of_hits(t['n'],actual)
        r['end']=now()
        with (step/'verified.json').open('x')as f:json.dump(r,f,indent=1)
        print(ident,'PASS',now(),r['step'],r['math']['counts'],r['math']['minblocked'],flush=True)
if __name__=='__main__':main(Path(sys.argv[1]).resolve(),Path(sys.argv[2]).resolve())
