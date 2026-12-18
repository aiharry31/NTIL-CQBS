"""Run python3 check.py, no dependencies. Paper table and catalogue numbers are reference inputs."""
from math import gcd
from pathlib import Path
from hashlib import sha256
import json
def need(x):
    if not x:raise ValueError('invalid certificate')
def read(folder,key,n,k,h):
    raw=(folder/key).read_bytes();need(sha256(raw).hexdigest()==h)
    L=raw.decode('ascii').splitlines();need(L[0]==f'{n} {k}')
    points={tuple(map(int,z.split()))for z in L[1:]}
    need(k==len(points)==len(L)-1 and all(0<=a<n and 0<=b<n for a,b in points))
    for x,y in points:
        seen=set()
        for u,v in points:
            if (x,y)==(u,v):continue
            a,b=x-u,y-v;h=gcd(a,b)
            if a<0 or a==0 and b<0:h=-h
            need((a//h,b//h)not in seen);seen.add((a//h,b//h))
    return points
def check():
    root=Path(__file__).resolve().parent
    R=json.loads((root/'compare.json').read_text())
    need(len(R)==len(set(r['n']for r in R))==16)
    win=tie=0
    for r in R:
        n,k,m,p=r['n'],r['selected'],r['core'],r['paper']
        S=read(root,r['full_path'],n,k,r['full_hash']);A=read(root,r['core_path'],n,m,r['core_hash'])
        turn=lambda L:{(n-1-y,x)for x,y in L}
        need(turn(turn(S))==S and turn(A)==A and A==S&turn(S))
        need((len(S-A)==0 or len(S-A)==2)and (turn(S)==S)==(r['sym']==90))
        need(m>=p and k>p and k>r['catalogue'] and 5*k>9*n)
        win+=m>p;tie+=m==p
    print('original problem: all 16 higher. quarter-turn constraint:',win,'higher,',tie,'tied')
if __name__=='__main__':check()
