import UBound
import VBound
import UAchieve
import VAchieve
set_option maxHeartbeats 30000000
set_option maxRecDepth 20000

/-- The core coordinates have been increased by 30 in both directions.
    A board contains an integer translate iff it can be shifted onto the core
    by nonnegative offsets. Each core meets all four sides of [30,129]^2
    and the board side is at most 130. -/
def ExactFit (n : Nat) (c : List Pt) (m : Nat) : Prop :=
  (∃ s, onGrid n s ∧ keeps c s ∧ s.length = m) ∧
  ∀ s, onGrid n s → keeps c s → s.length ≤ m

def common189 : List Pt := (43,116) :: SeedV.core
def together190 := (116,43) :: common189

theorem asSubset (s t : List Pt) (z : s.all (fun p => decide (p ∈ t)) = true) : s ⊆ t := by
  intro p hp
  exact of_decide_eq_true ((List.all_eq_true.mp z) p hp)

theorem identifies : SeedU.core ⊆ together190 ∧ together190 ⊆ SeedU.core ∧
    SeedV.core.length = 188 ∧ common189.length = 189 ∧ SeedU.core.length = 190 ∧
    (116,43) ∉ common189 ∧ (43,116) ∉ SeedV.core := by
  exact ⟨asSubset _ _ (by decide +kernel), asSubset _ _ (by decide +kernel),
    SeedV.core_size, by decide +kernel, SeedU.core_size, by decide +kernel, by decide +kernel⟩

theorem smaller {s v w : List Pt} (a : v ⊆ w) (q : keeps w s) : keeps v s := by
  obtain ⟨x,y,h⟩ := q
  exact ⟨x,y,fun p hp => h (a hp)⟩

theorem exactSandwich {n m : Nat} {d a b : List Pt}
    (x : a ⊆ d) (y : d ⊆ b)
    (lowerBound : ∃ s, onGrid n s ∧ keeps b s ∧ s.length = m)
    (upperBound : ∀ s, onGrid n s → keeps a s → s.length ≤ m) : ExactFit n d m := by
  obtain ⟨s,good,inside,card⟩ := lowerBound
  exact ⟨⟨s,good,smaller y inside,card⟩, fun t g h => upperBound t g (smaller x h)⟩

namespace SeedU
theorem attainable {n : Nat} (lo : 100 ≤ n) (hi : n ≤ 130) :
    ∃ s : List Pt, Good n s ∧ s.length = cap n := by
  by_cases h120 : n ≤ 120
  · refine ⟨ext100,bigger good100 (by omega),?_⟩
    simp only [cap,ite_eq_left h120]
    decide +kernel
  by_cases h123 : n ≤ 123
  · refine ⟨ext121,bigger good121 (by omega),?_⟩
    simp only [cap,ite_eq_right h120,ite_eq_left h123]
    decide +kernel
  by_cases h125 : n ≤ 125
  · refine ⟨ext124,bigger good124 (by omega),?_⟩
    simp only [cap,ite_eq_right h120,ite_eq_right h123,ite_eq_left h125]
    decide +kernel
  by_cases h126 : n ≤ 126
  · refine ⟨ext126,bigger good126 (by omega),?_⟩
    simp only [cap,ite_eq_right h120,ite_eq_right h123,ite_eq_right h125,ite_eq_left h126]
    decide +kernel
  by_cases h127 : n ≤ 127
  · refine ⟨ext127,bigger good127 (by omega),?_⟩
    simp only [cap,ite_eq_right h120,ite_eq_right h123,ite_eq_right h125,ite_eq_right h126,ite_eq_left h127]
    decide +kernel
  by_cases h129 : n ≤ 129
  · refine ⟨ext128,bigger good128 (by omega),?_⟩
    simp only [cap,ite_eq_right h120,ite_eq_right h123,ite_eq_right h125,ite_eq_right h126,ite_eq_right h127,ite_eq_left h129]
    decide +kernel
  refine ⟨ext130,bigger good130 (by omega),?_⟩
  simp only [cap,ite_eq_right h120,ite_eq_right h123,ite_eq_right h125,ite_eq_right h126,ite_eq_right h127,ite_eq_right h129]
  decide +kernel

theorem exactSeed {n : Nat} (lo : 100 ≤ n) (hi : n ≤ 130) :
    ExactFit n core (190 + cap n) := by
  obtain ⟨u,h,len⟩ := attainable lo hi
  have sub : core ⊆ u ++ core := by intro p hp; exact List.mem_append.mpr (.inr hp)
  obtain ⟨s,ok,k,l⟩ := materialize h.1 h.2.1 (fitsBox h.2.2) sub
  rw [List.length_append,core_size,len,Nat.add_comm] at l
  exact ⟨⟨s,ok,k,l⟩,shiftBound lo hi⟩
end SeedU
theorem contains189 : common189 ⊆ SeedU.core := by
  intro p hp
  exact identifies.2.1 (List.mem_cons.mpr (.inr hp))
theorem contains188 : SeedV.core ⊆ common189 := by
  intro p hp;exact List.mem_cons.mpr (.inr hp)

theorem lowerCommon : ∃ s, onGrid 130 s ∧ keeps common189 s ∧ s.length = 200 := by
  have h := SeedV.good130
  have sub : common189 ⊆ SeedV.ext130 ++ SeedV.core := asSubset _ _ (by decide +kernel)
  obtain ⟨s,ok,k,l⟩ := materialize h.1 h.2.1 (fitsBox h.2.2) sub
  exact ⟨s,ok,k,l.trans (by decide +kernel)⟩

/-- Exact first change of the maximum for one specified deleted point.
    The stronger conclusion allows any subconfiguration between V and D,
    inclusive, while the full U includes the other special point. -/
theorem firstDifference :
    (∀ n : Nat, 100 ≤ n → n ≤ 130 →
      ExactFit n SeedU.core (190 + SeedU.cap n) ∧
      ExactFit n common189 (188 + SeedV.cap n) ∧
      ExactFit n SeedV.core (188 + SeedV.cap n)) ∧
    (∀ n : Nat, 100 ≤ n → n < 130 → 190 + SeedU.cap n = 188 + SeedV.cap n) ∧
    190 + SeedU.cap 130 = 199 ∧ 188 + SeedV.cap 130 = 200 := by
  have same : ∀ n : Nat, 100 ≤ n → n < 130 → 190 + SeedU.cap n = 188 + SeedV.cap n := by
    intro n lo hi
    unfold SeedU.cap SeedV.cap
    repeat' first | omega | split
  refine ⟨?_,same,by decide,by decide⟩
  intro n lo hi
  have u := SeedU.exactSeed lo hi
  have common : ∃ s, onGrid n s ∧ keeps common189 s ∧ s.length = 188 + SeedV.cap n := by
    by_cases eq : n = 130
    · subst n;exact lowerCommon
    obtain ⟨s,h,k,l⟩ := u.1
    exact ⟨s,h,smaller contains189 k,l.trans (same n lo (by omega))⟩
  have upper := SeedV.shiftBound lo hi
  exact ⟨u,exactSandwich contains188 (fun _ h => h) common upper,
    exactSandwich (fun _ h => h) contains188 common upper⟩
#print axioms identifies
#print axioms firstDifference
