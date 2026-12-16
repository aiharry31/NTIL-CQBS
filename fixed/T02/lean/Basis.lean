import Std
set_option maxHeartbeats 20000000
set_option maxRecDepth 18000
abbrev Pt := Nat × Nat
def col (a b c : Pt) : Bool :=
  a.1*b.2 + b.1*c.2 + c.1*a.2 == a.2*b.1 + b.2*c.1 + c.2*a.1

def Clear (s : List Pt) : Prop :=
  ∀ p ∈ s, ∀ a ∈ s, ∀ b ∈ s, p ≠ a → p ≠ b → a ≠ b → col p a b = false

def Fits (n : Nat) (s : List Pt) : Prop :=
  ∀ p ∈ s, ∀ q ∈ s, p.1 < q.1 + n ∧ p.2 < q.2 + n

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

theorem mapUnique {α β : Type} (f : α → β) (l : List α) (nd : l.Nodup)
    (mono : ∀ p ∈ l, ∀ q ∈ l, f p = f q → p = q) : (l.map f).Nodup := by
  induction l with
  | nil => exact List.nodup_nil
  | cons a xs ih =>
    rw [List.nodup_cons] at nd
    rw [List.map_cons, List.nodup_cons]
    constructor
    · intro m
      obtain ⟨b,hb,e⟩ := List.mem_map.mp m
      have eq := mono b (List.mem_cons.mpr (.inr hb)) a (by simp) e
      exact nd.1 (eq ▸ hb)
    · apply ih nd.2
      exact fun x hx y hy => mono x (List.mem_cons.mpr (.inr hx)) y (List.mem_cons.mpr (.inr hy))

def shiftPt (a b : Nat) (p : Pt) : Pt := (p.1+a, p.2+b)
def shift (a b : Nat) (s : List Pt) : List Pt := s.map (shiftPt a b)
def onGrid (n : Nat) (s : List Pt) : Prop :=
  s.Nodup ∧ Clear s ∧ ∀ p ∈ s, p.1 < n ∧ p.2 < n
def keeps (c t : List Pt) : Prop := ∃ a b : Nat, c ⊆ shift a b t

theorem sameCol (a b : Nat) (p q r : Pt) :
    col (shiftPt a b p) (shiftPt a b q) (shiftPt a b r) = col p q r := by
  apply Bool.eq_iff_iff.mpr
  simp only [col, shiftPt, beq_iff_eq, Nat.mul_add, Nat.mul_comm]
  omega

theorem oneToOne (a b : Nat) {p q : Pt} (eq : shiftPt a b p = shiftPt a b q) :
    p = q := by
  simp only [shiftPt,Prod.mk.injEq] at eq
  exact Prod.ext (Nat.add_right_cancel eq.1) (Nat.add_right_cancel eq.2)

theorem mapClear (a b : Nat) (s : List Pt) (ok : Clear s) :
    Clear (shift a b s) := by
  intro p hp q hq r hr pq pr qr
  obtain ⟨p',hp',rfl⟩ := List.mem_map.mp hp
  obtain ⟨q',hq',rfl⟩ := List.mem_map.mp hq
  obtain ⟨r',hr',rfl⟩ := List.mem_map.mp hr
  rw [sameCol]
  exact ok _ hp' _ hq' _ hr' (fun e => pq (congrArg _ e))
    (fun e => pr (congrArg _ e)) (fun e => qr (congrArg _ e))

def lower (a b : Nat) (p : Pt) : Pt := (p.1-a,p.2-b)

theorem materialize {c0 : List Pt} {n a b : Nat} {v : List Pt} (nd : v.Nodup)
    (ok : Clear v) (h : boxTest n a b v = true) (c : c0 ⊆ v) :
    ∃ s : List Pt, onGrid n s ∧ keeps c0 s ∧ s.length = v.length := by
  have box (p : Pt) (hp : p ∈ v) := of_decide_eq_true ((List.all_eq_true.mp h) p hp)
  have inv (p : Pt) (hp : p ∈ v) : shiftPt a b (lower a b p) = p := by
    have u := box p hp
    exact Prod.ext (Nat.sub_add_cancel u.1) (Nat.sub_add_cancel u.2.1)
  let s := v.map (lower a b)
  have eq : shift a b s = v := by
    simp only [shift,s,List.map_map]
    exact (List.map_congr_left (g:=id) (fun p hp => inv p hp)).trans (List.map_id _)
  have cl : Clear (shift a b s) := by rw [eq]; exact ok
  have inc (p : Pt) (hp : p ∈ s) : shiftPt a b p ∈ shift a b s := List.mem_map.mpr ⟨p,hp,rfl⟩
  refine ⟨s,⟨?_,?_,?_⟩,⟨a,b,by rw [eq];exact c⟩, List.length_map _⟩
  · exact mapUnique _ v nd (fun p hp q hq e => by rw [← inv p hp,← inv q hq,e])
  · intro p hp q hq r hr pq pr qr
    rw [← sameCol a b]
    exact cl _ (inc p hp) _ (inc q hq) _ (inc r hr)
      (fun e => pq (oneToOne a b e)) (fun e => pr (oneToOne a b e)) (fun e => qr (oneToOne a b e))
  · intro p hp
    obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hp
    have bq := box q hq
    simp only [lower]
    omega

/-- One may move the containing square rather than the points. -/
def origin (n : Nat) (f : Pt → Nat) : List Pt → Nat
| [] => 0
| p :: ps => max (f p + 1 - n) (origin n f ps)

theorem covers (n : Nat) (f : Pt → Nat) (s : List Pt)
    (p : Pt) (hp : p ∈ s) : f p < origin n f s + n := by
  induction s with
  | nil => contradiction
  | cons q t ih =>
    rw [origin]
    rcases List.mem_cons.mp hp with e|h
    · subst q; omega
    · have u := ih h; omega

theorem origin_le (n : Nat) (f : Pt → Nat) (s : List Pt)
    (b : Nat) (ok : ∀ q ∈ s, f q < b + n) : origin n f s ≤ b := by
  induction s with
  | nil => exact Nat.zero_le _
  | cons q t ih =>
    have u := ok q (by simp)
    have w := ih (fun x hx => ok x (List.mem_cons.mpr (.inr hx)))
    rw [origin]
    omega

theorem fitsBox {n : Nat} {s : List Pt} (f : Fits n s) :
    boxTest n (origin n Prod.fst s) (origin n Prod.snd s) s = true := by
  apply List.all_eq_true.mpr
  intro p hp
  exact decide_eq_true ⟨origin_le n Prod.fst s p.1 (fun q hq => (f q hq p hp).1),
    origin_le n Prod.snd s p.2 (fun q hq => (f q hq p hp).2),
    covers n Prod.fst s p hp, covers n Prod.snd s p hp⟩
