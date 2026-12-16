"""Pure integer certificates for points solitary on both diagonals.
Python 3.9+. No optimizer is used. All n tested symbolically via n mod K.
"""
import json,sys
from fractions import Fraction as Q
from pathlib import Path
from collections import Counter

def need(p,*why):
    if not p: raise ValueError(why)
def load(path):
    c=json.loads(Path(path).read_text())
    need(set(c)==set(['K','D','F','G','c']))
    K,D,F,G,h=map(c.get,('K','D','F','G','c'))
    need(type(F)==type(G)==list)
    need(all(type(x)==int for x in [K,D,h]+F+G))
    need(K>=2 and K%2==0 and D>0 and h<=0)
    need(len(F)==1+K//2 and len(G)==1+K and G[-1]==0 and min(F+G)>=0)
    return K,D,F,G,h

def linear(H,t,z):
    j,r=divmod(t,z)
    need(0<=t<=(len(H)-1)*z)
    return H[j]*(z-r)+(H[j+1]*r if r else 0)
def price(c,n):
    K,D,F,G,h=c
    rows=sum(linear(F,min(2*i+1,2*n-2*i-1)*K,2*n) for i in range(n))
    diag=n*G[0]+2*sum(linear(G,i*K,n) for i in range(1,n))
    return Q(2*rows+4*diag,n*D)
def carry(H,j):
    return H[j+1]+H[j-1]-2*H[j]
def integer_check(c,samples=True):
    K,D,F,G,h=c
    U=F+F[-2::-1]
    tight=[0,0];mini=[None,None]
    def half(w,t):
        return w[t//2]+w[(t+1)//2]
    for a in range(K+1):
        for b in range(a,K+1):
            base=half(F,a)+half(F,b)+2*h
            dg=half(G,b-a)+half(G,2*K-a-b)
            for e in (0,1):
                excess=base+(1+e)*dg-2*D*e
                need(excess>=0,'bad cell',a,b,e,excess)
                if excess==0:tight[e]+=1
                if mini[e] is None or mini[e]>excess:mini[e]=excess
    const=8*(sum(F)+sum(G))-4*(F[0]+F[-1]+G[0]+G[-1])
    alpha=Q(const+2*K*h,K*D)
    beta=Q(-h,D)
    E=[]
    for r in range(K):
        err=0
        for j in range(1,K):
            t=(r*j)%K
            err+=4*carry(G,j)*t*(K-t)-2*carry(U,j)*min(t,K-t)**2
        E.append(err)
    need(E[0]==0)
    if samples:
        for n in range(1,2*K+1):
            need(price(c,n)==Q(n*const,K*D)+Q(E[n%K],n*K*D),'sum',n)
    return (alpha,beta,E,tight,mini)
def evaluate(path,strict=True):
    C=load(path)
    a,b,E,tight,mini=integer_check(C)
    if strict:need(max(E)<=0,'ripple',path,max(E))
    K,D=C[:2]
    z={'file':Path(path).name,'K':K,'alpha':str(a),'beta':str(b),
       'all_residues_nonpositive':max(E)<=0,'point_tests':(K+1)*(K+2),
       'tight':tight,'min_slack_2D':mini,'E':E}
    bounds={}
    for n,k in [(100,k)for k in (200,192,190,188,186)]:
        value=n*a+(2*n-k)*b+Q(E[n%K],n*K*D)
        need(price(C,n)+k*Q(C[-1],D)==value)
        bounds[str(k)]=[str(value),value.numerator//value.denominator]
    z.update(bounds100=bounds)
    return z
def simple(c):
    a,b=map(Q,(c['alpha'],c['beta']))
    return (c['file'],float(a),float(b),max(c['E']),[v[1]for v in c['bounds100'].values()])
if __name__=='__main__':
    report=[evaluate(path)for path in sys.argv[1:]]
    need(len(report)>0)
    print(json.dumps(report,indent=2))
