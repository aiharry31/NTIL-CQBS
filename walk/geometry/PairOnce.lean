import Line
namespace Turn

def One (p : Pt) : SetP := fun r => r=p
def Opp (p : Pt) : Pt := (-p.1,-p.2)
def Pair (p : Pt) : SetP := fun r => r=p ∨ r=Opp p
def Twice (H : SetP) : Prop := ∀ p, H p → H (Opp p)
def Four (H : SetP) : Prop := ∀ p, H p → H (R p)
def NoCentre (H : SetP) : Prop := ¬ H (0,0)

theorem opp_opp (x : Pt) : Opp (Opp x)=x := by simp [Opp]
theorem R_twice (x : Pt) : R (R x)=Opp x := rfl
theorem R_opp (x : Pt) : R (Opp x)=Opp (R x) := rfl
theorem twice_of_four {H : SetP} (h : Four H) : Twice H :=
  fun p hp => h _ (h p hp)

theorem restoreNeg (a b c : Pt) (h : Clean (Opp a) (Opp b) (Opp c)) :
    Clean a b c := by
  intro ab ac bc l
  apply h
  · intro e; exact ab (by simpa only [opp_opp] using congrArg Opp e)
  · intro e; exact ac (by simpa only [opp_opp] using congrArg Opp e)
  · intro e; exact bc (by simpa only [opp_opp] using congrArg Opp e)
  · simp only [Line,Opp] at *
    grind

theorem halfLegal {H : SetP} {p : Pt} (inv : Twice H)
    (left : Legal (SU H (One p))) : Legal (SU H (One (Opp p))) := by
  have moved : ∀ r, SU H (One (Opp p)) r → SU H (One p) (Opp r) := by
    intro r hr
    rcases hr with h|h
    · exact .inl (inv _ h)
    · change r=Opp p at h
      exact .inr (by rw [h]; exact opp_opp p)
  intro a b c ha hb hc
  exact restoreNeg a b c (left _ _ _ (moved _ ha) (moved _ hb) (moved _ hc))

theorem central_complete {H : SetP} {p : Pt}
    (inv : Twice H) (zero : NoCentre H)
    (left : Legal (SU H (One p))) :
    Legal (SU H (Pair p)) := by
  change Legal (M H (One p) (One (Opp p)))
  apply (mix_iff left (halfLegal inv left)).mpr
  intro a b c ha hb hc
  change a=p at ha
  change b=Opp p at hb
  subst a; subst b
  intro ne pc bc el
  rcases hc with v|v|v
  · have co : c ≠ Opp c := by
      intro h
      apply zero
      have ee : c=(0,0) := by
        rcases c with ⟨x,y⟩
        simp only [Opp,Prod.mk.injEq] at h
        simp only [Prod.mk.injEq]
        omega
      rw [← ee];exact v
    have hpo : p ≠ Opp c := by
      intro h
      apply bc
      rw [h,opp_opp]
    have hc' := left p c (Opp c) (.inr rfl) (.inl v) (.inl (inv c v))
    apply hc' pc hpo co
    simp only [Line,Opp] at el ⊢
    grind
  · exact pc (Eq.symm v)
  · exact bc (Eq.symm v)
#print axioms central_complete
end Turn
