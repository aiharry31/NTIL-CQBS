import Extrema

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

theorem shiftBound {n : Nat} (lo : 100 ≤ n) (up : n ≤ 127)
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

def lower (a b : Nat) (p : Pt) : Pt := (p.1-a,p.2-b)

theorem materialize {n a b : Nat} {v : List Pt} (nd : v.Nodup)
    (ok : Clear v) (h : boxTest n a b v = true) (c : raisedE ⊆ v) :
    ∃ s : List Pt, onGrid n s ∧ keeps raisedE s ∧ s.length = v.length := by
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

/-- Exact maximum on [0,n)² for integer translations. Competitors only have
    to contain Q. The maximizing grid contains the full E. -/
theorem fixedGrid {n : Nat} (lo : 100 ≤ n) (up : n ≤ 127) :
    (∃ s : List Pt, onGrid n s ∧ keeps raisedE s ∧ s.length = 188 + cap n) ∧
    (∀ t : List Pt, onGrid n t → keeps core t → t.length ≤ 188 + cap n) := by
  obtain ⟨u,h,c,len,_⟩ := fixedCore lo up
  obtain ⟨s,ok,k,l⟩ := materialize h.1 h.2.1 (fitsBox h.2.2) c
  exact ⟨⟨s,ok,k,l.trans len⟩,shiftBound lo up⟩
#print axioms fixedGrid
