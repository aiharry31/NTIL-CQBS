import Std
/- Independent symbolic check of the diagonal obstruction criterion.
   All coordinates are centred and doubled. -/
namespace Turn
abbrev Pt := Int × Int
abbrev SetP := Pt → Prop
def Line (p q r : Pt) : Prop :=
  (q.1-p.1)*(r.2-p.2)=(q.2-p.2)*(r.1-p.1)
def Clean (p q r : Pt) : Prop :=
  p ≠ q → p ≠ r → q ≠ r → ¬ Line p q r
def Legal (S : SetP) : Prop := ∀ p q r, S p → S q → S r → Clean p q r
def SU (S T : SetP) : SetP := fun p => S p ∨ T p
def M (H A B : SetP) : SetP := fun p => H p ∨ A p ∨ B p
def Separated (H A B : SetP) : Prop :=
  ∀ p q r, A p → B q → M H A B r → Clean p q r
theorem swap {p q r : Pt} (v : Clean p q r) : Clean q p r := by
  intro u w z e
  apply v u.symm z w
  simp only [Line] at *
  grind
theorem rotate {p q r : Pt} (v : Clean p q r) : Clean q r p := by
  intro u w z e
  apply v w.symm z.symm u
  simp only [Line] at *
  grind
theorem mix_iff {H A B : SetP} (left : Legal (SU H A)) (right : Legal (SU H B)) :
    Legal (M H A B) ↔ Separated H A B := by
  constructor
  · intro ok p q r hp hq hr
    exact ok p q r (.inr (.inl hp)) (.inr (.inr hq)) hr
  intro sep p q r hp hq hr
  have v₁ : A p → B q → Clean p q r := fun s t => sep p q r s t hr
  have v₂ : A p → B r → Clean p q r := fun s t => rotate (swap (sep p r q s t hq))
  have v₃ : A q → B p → Clean p q r := fun s t => swap (sep q p r s t hr)
  have v₄ : A q → B r → Clean p q r := fun s t => rotate (rotate (sep q r p s t hp))
  have v₅ : A r → B p → Clean p q r := fun s t => rotate (sep r p q s t hq)
  have v₆ : A r → B q → Clean p q r := fun s t => swap (rotate (sep r q p s t hp))
  have l := left p q r
  have g := right p q r
  simp only [M, SU] at hp hq hr l g
  grind

theorem plus {a b : Int} (neq : a ≠ b) (r : Pt) :
    Line (a,b) (b,a) r ↔ r.1+r.2=a+b := by
  simp only [Line]
  constructor
  · intro e
    have f : (a-b)*(r.1+r.2-a-b)=0 := by grind
    rcases Int.mul_eq_zero.mp f with z|z <;> omega
  · intro e; grind
theorem minus {a b : Int} (neq : a ≠ -b) (r : Pt) :
    Line (a,b) (-b,-a) r ↔ r.1-r.2=a-b := by
  simp only [Line]
  constructor
  · intro e
    have f : (a+b)*(r.1-r.2-a+b)=0 := by grind
    rcases Int.mul_eq_zero.mp f with z|z <;> omega
  · intro e; grind

def R (p : Pt) : Pt := (-p.2,p.1)
def Couple (a b : Int) : SetP := fun p => p=(a,b) ∨ p=(-a,-b)
def Free (H : SetP) (d : Int) : Prop := ∀ p, H p → p.1-p.2 ≠ d

theorem off {H : SetP} {d : Int} (inv : ∀ p, H p → H (R p)) (ok : Free H d)
    (p : Pt) (hp : H p) :
    p.1-p.2 ≠ d ∧ p.1-p.2 ≠ -d ∧ p.1+p.2 ≠ d ∧ p.1+p.2 ≠ -d := by
  have h₀ := ok p hp
  have h₁ := ok _ (inv p hp)
  have h₂ := ok _ (inv _ (inv p hp))
  have h₃ := ok _ (inv _ (inv _ (inv p hp)))
  simp only [R] at *
  omega

end Turn
