"""A finite theorem with universally quantified configurations for n=100.
Lean never calls this generator. All prices are explicit natural numbers.
"""
from diagproof import *
def branch(a,s='x',lo=0):
    if len(a)==1:return str(a[0])
    k=len(a)//2
    return '(if '+s+' < '+str(lo+k)+' then '+branch(a[:k],s,lo)+' else '+branch(a[k:],s,lo+k)+')'
def make(p,src,name,bad=False):
    K,D,F,G,h=load(src)
    assert K==200
    f=[F[min(2*i+1,199-2*i)] for i in range(100)]
    g=[G[2*abs(i-99)] for i in range(199)]
    if bad:f=[0 for _ in f]
    total=4*(sum(f)+sum(g))
    assert bad or Q(total+200*h,D)==price(load(src),100)+Q(200*h,D)
    lines=['''import Std
/- Exact n=100 finite certificate, evaluated in the Lean kernel. -/
namespace GridCost
set_option maxRecDepth 8192
set_option maxHeartbeats 12000000
def f (x : Nat) : Nat := '''+branch(f),
           'def g (x : Nat) : Nat := '+branch(g),
           f'def D : Nat := {D}',f'def debt : Nat := {-h}',f'def ceiling : Nat := {total}',
           '''def initial : Nat → (Nat → Bool) → Bool
  | 0, _ => true
  | k+1, P => initial k P && P k

theorem every {k : Nat} {P : Nat → Bool} (all : initial k P = true)
    (i : Nat) (hi : i < k) : P i = true := by
  induction k with
  | zero => omega
  | succ k h =>
    simp only [initial, Bool.and_eq_true] at all
    by_cases e : i = k
    · exact e ▸ all.2
    · exact h all.1 (by omega)

def cell (i j : Nat) : Bool :=
  let a := f i + f j
  let b := g (i + j) + g (i + 99 - j)
  decide (debt ≤ a + b) && decide (D + debt ≤ a + 2*b)
def row (i : Nat) : Bool := initial 100 (cell i)
''']
    for i in range(100):
        lines.append(f'theorem test_{i} : row {i} = true := by decide +kernel')
    lines.append('theorem covered : initial 100 row = true := by')
    lines.append('  simp only [initial, '+', '.join('test_'+str(i)for i in range(100))+', Bool.and_self]')
    lines.append('''theorem cell_ineq (i j : Nat) (hi : i < 100) (hj : j < 100) :
    debt ≤ f i + f j + (g (i+j) + g (i+99-j)) ∧
    D + debt ≤ f i + f j + 2*(g (i+j) + g (i+99-j)) := by
  have h : initial 100 (cell i) = true := every covered i hi
  have q := every h j hj
  simpa [cell] using q

#print axioms cell_ineq
end GridCost''')
    with (p/(name+'.lean')).open('x')as a:a.write('\n'.join(lines)+'\n')
    print('total',total,'debt',-h,'D',D,'net',Q(total+200*h,D))
if __name__=='__main__':
    make(Path(sys.argv[1]),Path(sys.argv[2]),sys.argv[3],len(sys.argv)>4)
