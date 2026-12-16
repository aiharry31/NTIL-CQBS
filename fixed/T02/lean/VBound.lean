import VLabels
import VRows
namespace SeedV
set_option maxHeartbeats 16000000
set_option maxRecDepth 18000
theorem bound {n : Nat} (lo : 100 ≤ n) (up : n ≤ 130)
    {s : List Pt} (g : Good n s) : (s ++ core).length ≤ 188 + cap n := by
  have b := upperUsing coverage lo up g
  rw [List.length_append,core_size]
  omega
theorem coreUnique : core.Nodup := by decide +kernel
theorem boundSubset {n : Nat} (lo : 100 ≤ n) (up : n ≤ 130)
    (t : List Pt) (nd : t.Nodup) (clear : Clear t) (fits : Fits n t)
    (contains : core ⊆ t) : t.length ≤ 188 + cap n := by
  let s := t.filter (fun p => decide (p ∉ core))
  have rem {p : Pt} : p ∈ s ↔ p ∈ t ∧ p ∉ core := by simp [s]
  have sub : s ++ core ⊆ t := by
    intro p hp
    rcases List.mem_append.mp hp with h | h
    · exact (rem.mp h).1
    · exact contains h
  have add : t ⊆ s ++ core := by
    intro p hp
    rw [List.mem_append, rem]
    by_cases c : p ∈ core
    · exact Or.inr c
    · exact Or.inl ⟨hp,c⟩
  have g : Good n s := by
    refine ⟨List.nodup_append.mpr ⟨?_,?_,?_⟩,clear_subset clear sub,?_⟩
    · exact nd.filter _
    · exact coreUnique
    · intro p hp q hq e
      subst q
      exact (rem.mp hp).2 hq
    · exact fun p hp q hq => fits p (sub hp) q (sub hq)
  exact Nat.le_trans (nd.length_le_of_subset add) (bound lo up g)
theorem shiftBound {n : Nat} (lo : 100 ≤ n) (up : n ≤ 130)
    (t : List Pt) (good : onGrid n t) (has : keeps core t) :
    t.length ≤ 188 + cap n := by
  obtain ⟨a,b,c⟩ := has
  have m : (shift a b t).Nodup := mapUnique _ t good.1 (fun _ _ _ _ eq => oneToOne a b eq)
  have box : Fits n (shift a b t) := by
    intro p hp q hq
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hp
    obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hq
    have h := good.2.2 x hx
    simp only [shiftPt]
    omega
  simpa only [shift,List.length_map] using boundSubset lo up _ m (mapClear a b t good.2.1) box c

#print axioms shiftBound
end SeedV
