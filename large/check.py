"""Generate two large crops explicitly and check them with the modular-line verifier."""
import os
from pathlib import Path
import subprocess
import tempfile


def generate(n,p,c,expected,path):
    h = p//2
    d = 2*p-n
    assert 1<=d<=h
    # Every row of the base hyperbola has two lifts; retain three of each four.
    # Sort by x using the inverse map, so the checker can detect repetitions in one pass.
    total = 0
    with path.open('x') as f:
        print(n,expected,file=f)
        for a in range(-h+d,p+h+1):
            if a%p == 0:
                continue
            y = c*pow(a,-1,p)%p
            outer = a<0 or a>p
            for b in (y,y+p):
                if b>=d and (outer or (y<=h)==(b<p)):
                    print(a+h-d,b-d,file=f)
                    total += 1
    assert total==expected
    return d-h,d


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Assertions required')
    with tempfile.TemporaryDirectory() as folder:
        exe = Path(folder)/'linear'
        subprocess.run([os.environ.get('CXX','c++'),'-std=c++20','-O3',
                        Path(__file__).with_name('linear.cpp'),'-o',exe],check=True)
        for n,p,c,k in [(984453,492227,1,1476676),(1000000,500009,250012,1499958)]:
            board = Path(folder)/f'{n}.txt'
            x0,y0 = generate(n,p,c,k,board)
            subprocess.run([exe,board,str(p),str(c),str(x0),str(y0),'crop'],check=True)
