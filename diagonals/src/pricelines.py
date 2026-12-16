"""Fit a continuous dual for the two diagonal directions on a unit square.
This file uses numerical LP only to discover short certificates. The proof needs
only integers in a separate checker. The objective is per grid side, not per point.
"""
import os,sys,json
for key in ('OPENBLAS_NUM_THREADS','VECLIB_MAXIMUM_THREADS','OMP_NUM_THREADS','MKL_NUM_THREADS','NUMEXPR_NUM_THREADS'):os.environ[key]='1'
from pathlib import Path
import numpy as np
from scipy.sparse import csr_matrix
from scipy.optimize import linprog
from warnings import catch_warnings,simplefilter
def fit(k,p,w,cx):
    assert k%2==0
    h=k//2
    base=h+1
    j=base+k+1
    row=[];col=[];val=[];rhs=[]
    def add(l,r=0):
        for i,v in l:row.append(len(rhs));col.append(i);val.append(-v)
        rhs.append(-r)
    def lin(b,t,mul):
        if t%2:return [(b+t//2,mul),(b+1+t//2,mul)]
        return [(b+t//2,2*mul)]
    for a in range(k+1):
        for b in range(a,k+1,2):
            for flag in [0,1]:
                L=lin(0,a,1)+lin(0,b,1)
                L+=lin(base,b-a,1+flag)+lin(base,2*k-a-b,1+flag)
                add(L+[(j,2)],2*flag)
    if cx:
        for i in range(h):add([(i,1),(i+1,-1)])
        for i in range(h-1):add([(i,1),(i+1,-2),(i+2,1)])
        for i in range(k):add([(base+i,1),(base+i+1,-1)])
    A=csr_matrix((val,(row,col)),shape=(len(rhs),j+1))
    cost=[4]+[8]*(h-1)+[4]+[4]+[8]*(k-1)+[4]+[p*k]
    with catch_warnings():
        simplefilter('ignore')
        res=linprog(cost,A,rhs,bounds=[(0,None)]*j+([(None,None)]if w==0 else [(-w,-w)]),method='highs',options={'threads':1,'dual_feasibility_tolerance':1e-9,'primal_feasibility_tolerance':1e-9})
    assert res.success
    def cap(scale):
        y=np.rint(res.x*scale).astype(np.int64)
        missing=(A@y)-np.asarray(rhs)*scale
        nd=2*sum((k+2-l)//2 for l in range(k+1))
        y[-1]+=max(0,(max(missing[:nd])+1)//2)
        assert min(y[:-1])>=0 and max((A@y)[:nd]-np.asarray(rhs[:nd])*scale)<=0
        return y
    return res.fun/k,cap
def build(tag,p,w,cx,grids):
    d=Path(tag);d.mkdir()
    for k in grids:
        score,make=fit(k,p,w,cx)
        best=1e5
        for z in (1000,10000,100000,1000000,1000000000):
            data=make(z)
            f=data[:k//2+1];g=data[k//2+1:-1]
            af=(8*(sum(f)+sum(g))-4*(f[0]+f[-1]+g[0]+g[-1]))/(k*z)
            slope=-data[-1]/z
            g0=np.diff(g,2);fc=np.diff(np.r_[f,f[-2::-1]],2)
            B=k*(g0.clip(min=0).sum()-fc.clip(max=0).sum()/2)/z
            cert={'K':k,'D':z,'F':list(map(int,f)),'G':list(map(int,g)),'c':int(data[-1])}
            with (d/f'k{k}_d{z}.json').open('x')as a:json.dump(cert,a)
            if z in (10000,1000000000):print(k,z,'LP',round(score,7),'full',round(af-2*slope,8),'price',round(slope,8),'err',round(B,6),flush=True)
if __name__=='__main__':build(sys.argv[1],float(sys.argv[2]),float(sys.argv[3]),int(sys.argv[4]),list(map(int,sys.argv[5:])))
