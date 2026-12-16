import PairOnce
namespace Turn

def Orbit (p : Pt) : SetP := fun x => Pair p x ∨ Pair (R p) x

theorem prevR (p : Pt) : R (Opp (R p))=p := by
  rw [R_opp, R_twice, opp_opp]

theorem revR (p : Pt) : Opp (R (R p))=p := opp_opp p

theorem toR {p q r : Pt} (h : Clean p q r) : Clean (R p) (R q) (R r) := by
  intro a b c u
  apply h (fun e => a (congrArg R e)) (fun e => b (congrArg R e)) (fun e => c (congrArg R e))
  simp only [Line,R] at u ⊢
  grind

theorem turnThree {H : SetP} (h : Four H) (p : Pt) (hp : H p) : H (Opp (R p)) :=
  twice_of_four h _ (h p hp)

theorem turnLegal {H : SetP} {p : Pt} (h : Four H)
    (ok : Legal (SU H (One p))) : Legal (SU H (One (R p))) := by
  have m : ∀ x, SU H (One (R p)) x → SU H (One p) (Opp (R x)) := by
    intro x hx
    rcases hx with hx|hx
    · exact .inl (turnThree h x hx)
    · change x=R p at hx
      subst x;exact .inr (revR p)
  intro a b c ha hb hc
  have v := toR (ok _ _ _ (m _ ha) (m _ hb) (m _ hc))
  rw [prevR,prevR,prevR] at v
  exact v

theorem sideTurn {H : SetP} {p : Pt} (h : Four H)
    (side : ∀ r, H r → Clean p (R p) r) :
    ∀ r, H r → Clean (R p) (R (R p)) r := by
  intro r hr
  have v := toR (side _ (turnThree h r hr))
  rw [prevR] at v
  exact v

theorem threeCorners (p : Pt) : Clean p (R p) (Opp p) := by
  rcases p with ⟨x,y⟩
  intro _ neq _ h
  simp only [Line,R,Opp] at h
  have h0 : x*x+y*y=0 := by grind
  have x0 : x*x=0 := by
    have nonneg : ∀ z : Int, 0 ≤ z*z := by
      intro z
      by_cases hz : 0 ≤ z
      · exact Int.mul_nonneg hz hz
      · have hb : 0 ≤ -z := by omega
        have he : z*z = (-z)*(-z) := by grind
        rw [he]
        exact Int.mul_nonneg hb hb
    have nx := nonneg x
    have ny := nonneg y
    omega
  have y0 : y*y=0 := by omega
  rcases Int.mul_eq_zero.mp x0 with hx|hx <;>
    rcases Int.mul_eq_zero.mp y0 with hy|hy <;>
      subst x <;> subst y <;> exact neq rfl

theorem fourCorners (p : Pt) : Legal (Orbit p) := by
  have a := threeCorners p
  have b := toR a
  rw [R_twice,R_opp] at b
  have c := toR b
  rw [R_twice,R_opp,prevR] at c
  have d := toR c
  rw [R_opp,prevR] at d
  intro x y z hx hy hz
  simp only [Orbit,Pair] at hx hy hz
  have v : ∀ i j k, Clean i j k → Clean j i k ∧ Clean j k i ∧ Clean k i j ∧ Clean i k j ∧ Clean k j i :=
    fun _ _ _ e => ⟨swap e,rotate e,rotate (rotate e),swap (rotate (rotate e)),swap (rotate e)⟩
  have va:=v _ _ _ a
  have vb:=v _ _ _ b
  have vc:=v _ _ _ c
  have vd:=v _ _ _ d
  have rep₁ : ∀ i j, Clean i i j := by intro i j e;exact False.elim (e rfl)
  have rep₂ : ∀ i j, Clean i j i := fun i j => rotate (rep₁ i j)
  have rep₃ : ∀ i j, Clean j i i := fun i j => rotate (rep₂ i j)
  rcases hx with (rfl|rfl)|(rfl|rfl) <;>
    rcases hy with (rfl|rfl)|(rfl|rfl) <;>
      rcases hz with (rfl|rfl)|(rfl|rfl) <;>
        first | assumption | apply rep₁ | apply rep₂ | apply rep₃ | grind

theorem square_criterion {H : SetP} {p : Pt}
    (inv : Four H) (zero : NoCentre H)
    (left : Legal (SU H (One p))) :
    Legal (SU H (Orbit p)) ↔ ∀ r, H r → Clean p (R p) r := by
  constructor
  · intro h r hr
    exact h p (R p) r (.inr (.inl (.inl rfl))) (.inr (.inr (.inl rfl))) (.inl hr)
  intro side
  have a := central_complete (twice_of_four inv) zero left
  have b := central_complete (twice_of_four inv) zero (turnLegal inv left)
  change Legal (M H (Pair p) (Pair (R p)))
  apply (mix_iff a b).mpr
  intro x y z hx hy hz
  rcases hz with hz | hz
  · have side2 := sideTurn inv side
    have side3 := sideTurn inv side2
    have side4 := sideTurn inv side3
    simp only [R_twice,R_opp,opp_opp] at side2 side3 side4
    rcases hx with rfl|rfl <;> rcases hy with rfl|rfl
    · exact side z hz
    · exact swap (side4 z hz)
    · exact swap (side2 z hz)
    · exact side3 z hz
  · exact fourCorners p x y z (.inl hx) (.inr hy) hz

theorem adjacent_complete {H : SetP} {p : Pt}
    (inv : Four H) (zero : NoCentre H)
    (ok : Legal (M H (One p) (One (R p)))) :
    Legal (SU H (Orbit p)) := by
  have m : ∀ x, SU H (One p) x → M H (One p) (One (R p)) x := by
    intro x hh
    rcases hh with a|b
    · exact .inl a
    · exact .inr (.inl b)
  have hi : Legal (SU H (One p)) :=
    fun a b c x y z => ok a b c (m a x) (m b y) (m c z)
  exact (square_criterion inv zero hi).mpr
    (fun r hr => ok p (R p) r (.inr (.inl rfl)) (.inr (.inr rfl)) (.inl hr))

#print axioms square_criterion
#print axioms adjacent_complete
end Turn
