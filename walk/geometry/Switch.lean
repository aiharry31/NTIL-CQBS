import SquareStep
namespace Turn

theorem direction {p q r s : Pt} (ne : p ≠ q)
    (a : Line p q r) (b : Line p q s) : Line p r s := by
  simp only [Line] at *
  let t := (r.1-p.1)*(s.2-p.2) - (r.2-p.2)*(s.1-p.1)
  have v : (q.1-p.1)*t=0 := by unfold t; grind
  have w : (q.2-p.2)*t=0 := by unfold t; grind
  have tz : t=0 := by
    rcases Int.mul_eq_zero.mp v with eq|z
    · rcases Int.mul_eq_zero.mp w with ep|zz
      · exact False.elim (ne (Prod.ext (by omega) (by omega)))
      · exact zz
    · exact z
  unfold t at tz
  omega

theorem backInOrbit {x r : Pt} (u : Orbit r (R x)) : Orbit r x := by
  rcases u with (u|u)|(u|u)
  · exact .inr (.inr (by simpa only [revR] using congrArg (fun z => Opp (R z)) u))
  · exact .inr (.inl (by simpa only [revR,R_opp,opp_opp] using congrArg (fun z => Opp (R z)) u))
  · exact .inl (.inl (by simpa only [revR] using congrArg (fun z => Opp (R z)) u))
  · exact .inl (.inr (by simpa only [revR,prevR] using congrArg (fun z => Opp (R z)) u))

def Remove (H : SetP) (r : Pt) : SetP := fun x => H x ∧ ¬ Orbit r x
def Switch (H : SetP) (r p : Pt) : SetP := SU (Remove H r) (Orbit p)

theorem obstruction_switch {H : SetP} {p : Pt} (inv : Four H)
    (zero : NoCentre H) (single : Legal (SU H (One p)))
    (failure : ¬ Legal (SU H (Orbit p))) :
    ∃ r, H r ∧ Line p (R p) r ∧
         (∀ s, H s → Line p (R p) s → r=s) ∧
         Legal (Switch H r p) ∧
         ¬ Legal (SU (Switch H r p) (One r)) := by
  have sep : ¬ ∀ r, H r → Clean p (R p) r :=
    fun k => failure ((square_criterion inv zero single).mpr k)
  have ee : ∃ r, H r ∧ ¬Clean p (R p) r := by
    apply Classical.byContradiction
    intro no
    apply sep
    intro r hr
    exact Classical.byContradiction (fun bad => no ⟨r,hr,bad⟩)
  obtain ⟨r,hr,bad⟩ := ee
  have neq : p ≠ R p := fun h => bad (fun no => False.elim (no h))
  have pr : p ≠ r := fun h => bad (fun _ no => False.elim (no h))
  have qr : R p ≠ r := fun h => bad (fun _ _ no => False.elim (no h))
  have line : Line p (R p) r :=
    Classical.byContradiction (fun no => bad (fun _ _ _ => no))
  have unique : ∀ s, H s → Line p (R p) s → r=s := by
    intro s hs ls
    by_cases ps : p=s
    · subst s
      have hh := inv p hs
      exact False.elim (bad (single p (R p) r (.inr rfl) (.inl hh) (.inl hr)))
    · apply Classical.byContradiction
      intro rs
      exact single p r s (.inr rfl) (.inl hr) (.inl hs) pr ps rs (direction neq line ls)
  have v : Four (Remove H r) :=
    fun z hz => ⟨inv z hz.1,fun no => hz.2 (backInOrbit no)⟩
  have z : NoCentre (Remove H r) := fun h => zero h.1
  have up : ∀ u, SU (Remove H r) (One p) u → SU H (One p) u := by
    intro u h
    rcases h with h|h
    · exact .inl h.1
    · exact .inr h
  have m : Legal (SU (Remove H r) (One p)) :=
    fun a b c ha hb hc => single _ _ _ (up a ha) (up b hb) (up c hc)
  have good : Legal (Switch H r p) := by
    apply (square_criterion v z m).mpr
    intro a ha _ _ _ l
    exact ha.2 (.inl (.inl (unique a ha.1 l).symm))
  refine ⟨r,hr,line,unique,good,?_⟩
  intro extend
  exact bad (extend p (R p) r
    (.inl (.inr (.inl (.inl rfl)))) (.inl (.inr (.inr (.inl rfl)))) (.inr rfl))

theorem centre_example :
    Twice (One (0,0)) ∧ Legal (SU (One (0,0)) (One (1,0))) ∧
    ¬ Legal (SU (One (0,0)) (Pair (1,0))) := by
  refine ⟨?_,?_,?_⟩
  · intro a h
    change a=(0,0) at h
    subst a; rfl
  · intro a b c ha hb hc ab ac bc
    simp only [SU,One] at ha hb hc
    grind
  · intro ok
    exact ok (1,0) (-1,0) (0,0) (.inr (.inl rfl)) (.inr (.inr rfl)) (.inl rfl)
      (by decide) (by decide) (by decide) (by simp [Line])

#print axioms obstruction_switch
#print axioms centre_example
end Turn
