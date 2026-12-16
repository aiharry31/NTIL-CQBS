import Full195
import Bound
import LinkE

/-- There is a maximizer retaining every point of E, even if competitors
    need only retain the 188-point subconfiguration Q. The coordinate
    window can slide. Fits n asks that both spans are strictly below n. -/
theorem fixedCore {n : Nat} (lo : 100 ≤ n) (up : n ≤ 127) :
    ∃ s : List Pt, Good n s ∧ raisedE ⊆ s ++ core ∧
    (s ++ core).length = 188 + cap n ∧
    ∀ t : List Pt, Good n t → (t ++ core).length ≤ (s ++ core).length := by
  have select : ∃ s : List Pt, Good n s ∧ (57,57) ∈ s ∧ (96,96) ∈ s ∧ s.length = cap n := by
    by_cases a : n = 100
    · subst n
      exact ⟨ex2, g100, by decide, by decide, by decide⟩
    by_cases b : n = 101
    · subst n
      exact ⟨ex4, g101, by decide, by decide, by decide⟩
    by_cases c : n = 127
    · subst n
      exact ⟨ex7, g127, by decide, by decide, by decide⟩
    refine ⟨ex6, bigger g102 (by omega), by decide, by decide, ?_⟩
    have h : ¬ n ≤ 100 := by omega
    have k : n ≤ 126 := by omega
    rw [cap, ite_eq_right h, ite_eq_right b, ite_eq_left k]
    decide
  obtain ⟨s, gs, u, v, m⟩ := select
  have eq : (s ++ core).length = 188 + cap n := by
    rw [List.length_append,core_size,m,Nat.add_comm]
  refine ⟨s,gs,?_,eq,?_⟩
  · intro p hp
    rw [linkage] at hp
    rw [List.mem_append]
    rcases hp with rfl | rfl | h
    · exact Or.inl u
    · exact Or.inl v
    · exact Or.inr h
  · intro t g
    rw [eq]
    exact bound lo up g
#print axioms fixedCore

/-- The bound is independent of list order. -/
theorem boundSubset {n : Nat} (lo : 100 ≤ n) (up : n ≤ 127)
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
    · exact (List.nodup_append.mp g100.1).2.1
    · intro p hp q hq e
      subst q
      exact (rem.mp hp).2 hq
    · exact fun p hp q hq => fits p (sub hp) q (sub hq)
  exact Nat.le_trans (nd.length_le_of_subset add) (bound lo up g)
#print axioms boundSubset
