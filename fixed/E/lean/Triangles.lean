import Core188

def pairs (p : Pt) : List Pt → Bool
  | [] => true
  | b :: bs => bs.all (fun c => !(col p b c)) && pairs p bs
def tested : List Pt → Bool
  | [] => true
  | a :: rest => pairs a rest && tested rest

theorem col23 (a b c : Pt) : col a b c = col a c b := by
  have A : a.1*b.2 + b.1*c.2 + c.1*a.2 = a.2*c.1 + c.2*b.1 + b.2*a.1 := by ac_rfl
  have B : a.2*b.1 + b.2*c.1 + c.2*a.1 = a.1*c.2 + c.1*b.2 + b.1*a.2 := by ac_rfl
  apply Bool.eq_iff_iff.mpr
  simp only [col,beq_iff_eq,A,B]
  exact eq_comm

theorem col12 (a b c : Pt) : col a b c = col b a c := by
  have A : a.1*b.2 + b.1*c.2 + c.1*a.2 = b.2*a.1 + a.2*c.1 + c.2*b.1 := by ac_rfl
  have B : a.2*b.1 + b.2*c.1 + c.2*a.1 = b.1*a.2 + a.1*c.2 + c.1*b.2 := by ac_rfl
  apply Bool.eq_iff_iff.mpr
  simp only [col,beq_iff_eq,A,B]
  exact eq_comm

theorem pair_sound (p : Pt) (s : List Pt) (ck : pairs p s = true) :
    ∀ a ∈ s, ∀ b ∈ s, a ≠ b → col p a b = false := by
  induction s with
  | nil => simp
  | cons u tail ih =>
    rw [pairs, Bool.and_eq_true] at ck
    have h (v : Pt) (hv : v ∈ tail) : col p u v = false := by
      simpa using (List.all_eq_true.mp ck.1) v hv
    intro a ha b hb ab
    rcases List.mem_cons.mp ha with e|ha
    · subst a
      rcases List.mem_cons.mp hb with e|hb
      · exact (ab e.symm).elim
      · exact h b hb
    · rcases List.mem_cons.mp hb with e|hb
      · subst b; rw [col23]; exact h a ha
      · exact ih ck.2 a ha b hb ab

theorem tested_sound (s : List Pt) (ck : tested s = true) : Clear s := by
  induction s with
  | nil => simp [Clear]
  | cons u tail ih =>
    rw [tested, Bool.and_eq_true] at ck
    have h := pair_sound u tail ck.1
    intro a ha b hb c hc ab ac bc
    rcases List.mem_cons.mp ha with e|ha
    · subst a
      exact h b (List.mem_cons.mp hb |>.resolve_left (Ne.symm ab))
        c (List.mem_cons.mp hc |>.resolve_left (Ne.symm ac)) bc
    · rcases List.mem_cons.mp hb with e|hb
      · subst b
        rw [col12]
        exact h a ha c (List.mem_cons.mp hc |>.resolve_left (Ne.symm bc)) ac
      · rcases List.mem_cons.mp hc with e|hc
        · subst c
          rw [col23, col12]
          exact h a ha b hb ab
        · exact ih ck.2 a ha b hb c hc ab ac bc

theorem clear_subset {s t : List Pt} (ok : Clear t) (sub : s ⊆ t) : Clear s :=
  fun a ha b hb c hc => ok a (sub ha) b (sub hb) c (sub hc)

def boxTest (n a b : Nat) (s : List Pt) : Bool :=
  s.all fun p => decide (a ≤ p.1 ∧ b ≤ p.2 ∧ p.1 < a + n ∧ p.2 < b + n)

theorem boxFits {n a b : Nat} {s : List Pt} (ok : boxTest n a b s = true) : Fits n s := by
  intro p hp q hq
  have h := of_decide_eq_true ((List.all_eq_true.mp ok) p hp)
  have k := of_decide_eq_true ((List.all_eq_true.mp ok) q hq)
  omega
