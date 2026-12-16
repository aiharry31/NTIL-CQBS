import Core188
set_option maxHeartbeats 8000000
set_option maxRecDepth 10000

-- The core reaches all four sides of the original square.
def Inside (n : Nat) (p : Pt) : Prop :=
  p.1 < 27 + n ∧ p.2 < 27 + n ∧ 126 < p.1 + n ∧ 126 < p.2 + n
def Near (n : Nat) (p q : Pt) : Prop :=
  p.1 < q.1 + n ∧ p.2 < q.2 + n ∧ q.1 < p.1 + n ∧ q.2 < p.2 + n
instance (n : Nat) (p : Pt) : Decidable (Inside n p) := by unfold Inside; infer_instance
instance (n : Nat) (p q : Pt) : Decidable (Near n p q) := by unfold Near; infer_instance

def tag (n : Nat) (p : Pt) : Nat :=
  if p.1 = 57 then 0 else if p.1 = 96 then 1 else
  if p.1 = 26 then 2 else if p.1 = 58 then 3 else
  if p.1 = 127 then (if n ≤ 101 then 2 else 4) else
  if p.1 = 95 then (if n ≤ 101 then 3 else 5) else
  if n = 127 then 6 else
  if p.1 = 1 then 4 else if p.1 = 2 then 5 else
  if p.1 = 152 then 2 else 3

def anchor (p : Pt) : Pt := if p.1 = 57 then (57,51) else (96,102)
theorem anchors (p : Pt) : anchor p ∈ core := by
  unfold anchor
  split <;> decide +kernel

def tagCheck (n : Nat) : Bool :=
  air.all fun p =>
    if Inside n p then
      decide (tag n p < cap n) &&
        air.all (fun q =>
          if Inside n q ∧ Near n p q ∧ p ≠ q ∧ tag n p = tag n q
          then col p q (anchor p)
          else true)
    else true

theorem tag100 : tagCheck 100 = true := by decide +kernel
theorem tag101 : tagCheck 101 = true := by decide +kernel
theorem tag126 : tagCheck 126 = true := by decide +kernel
theorem tag127 : tagCheck 127 = true := by decide +kernel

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

theorem inner {s : List Pt} {n : Nat} (f : Fits n (s ++ core))
    {p : Pt} (h : p ∈ s) : Inside n p := by
  have inS : p ∈ s ++ core := List.mem_append.mpr (.inl h)
  have ad : ∀ a ∈ core, a ∈ s ++ core := fun a ha => List.mem_append.mpr (.inr ha)
  exact ⟨(f p inS (27,67) (ad _ (by decide +kernel))).1,
    (f p inS (86,27) (ad _ (by decide +kernel))).2,
    (f (126,86) (ad _ (by decide +kernel)) p inS).1,
    (f (67,126) (ad _ (by decide +kernel)) p inS).2⟩

theorem extra_open {n : Nat} {s : List Pt} (g : Good n s) (up : n ≤ 127)
    (coverage : ∀ x y : Nat, x < 154 → y < 154 → Covered (x,y))
    {p : Pt} (hp : p ∈ s) : p ∈ air := by
  have h := inner g.2.2 hp
  unfold Inside at h
  have cov : Covered p := coverage p.1 p.2 (by omega) (by omega)
  have sep := (List.nodup_append.mp g.1).2.2 p hp
  rcases cov with ha | hc | ⟨a,ha,b,hb,ab,e⟩
  · exact ha
  · exact (sep p hc rfl).elim
  · have no := g.2.1 p (List.mem_append.mpr (.inl hp))
       a (List.mem_append.mpr (.inr ha)) b (List.mem_append.mpr (.inr hb))
       (sep a ha) (sep b hb) ab
    rw [no] at e
    contradiction

theorem upperAt {n : Nat} {s : List Pt} (g : Good n s) (up : n ≤ 127)
    (coverage : ∀ x y : Nat, x < 154 → y < 154 → Covered (x,y))
    (tc : tagCheck n = true) : s.length ≤ cap n := by
  have checks (p : Pt) (hp : p ∈ s) :
      tag n p < cap n ∧ ∀ q ∈ air, Inside n q ∧ Near n p q ∧ p ≠ q ∧ tag n p = tag n q →
        col p q (anchor p) = true := by
    have hv := (List.all_eq_true.mp tc) p (extra_open g up coverage hp)
    rw [ite_eq_left (inner g.2.2 hp), Bool.and_eq_true] at hv
    refine ⟨of_decide_eq_true hv.1, ?_⟩
    intro q hq cond
    have he := (List.all_eq_true.mp hv.2) q hq
    rwa [ite_eq_left cond] at he
  have inj : ∀ p ∈ s, ∀ q ∈ s, tag n p = tag n q → p = q := by
    intro p hp q hq he
    by_cases e : p = q
    · exact e
    have ip : p ∈ s ++ core := List.mem_append.mpr (.inl hp)
    have iq : q ∈ s ++ core := List.mem_append.mpr (.inl hq)
    have s1 := g.2.2 p ip q iq
    have s2 := g.2.2 q iq p ip
    have near : Near n p q := ⟨s1.1,s1.2,s2⟩
    have hit := (checks p hp).2 q (extra_open g up coverage hq) ⟨inner g.2.2 hq,near,e,he⟩
    have sep := (List.nodup_append.mp g.1).2.2
    have no := g.2.1 p ip q iq (anchor p) (List.mem_append.mpr (.inr (anchors p)))
      e (sep p hp _ (anchors p)) (sep q hq _ (anchors p))
    rw [no] at hit
    contradiction
  have sub : s.map (tag n) ⊆ List.range (cap n) := by
    intro i hi
    obtain ⟨p,hp,rfl⟩ := List.mem_map.mp hi
    exact List.mem_range.mpr (checks p hp).1
  have bound := (mapUnique (tag n) s (List.nodup_append.mp g.1).1 inj).length_le_of_subset sub
  simpa only [List.length_map,List.length_range] using bound

theorem bigger {s : List Pt} {n k : Nat} (g : Good n s) (l : n ≤ k) : Good k s := by
  refine ⟨g.1,g.2.1,?_⟩
  intro p hp q hq
  have h := g.2.2 p hp q hq
  omega

theorem upperUsing (coverage : ∀ x y : Nat, x < 154 → y < 154 → Covered (x,y))
    {n : Nat} (lo : 100 ≤ n) (up : n ≤ 127)
    {s : List Pt} (g : Good n s) : s.length ≤ cap n := by
  by_cases h : n ≤ 100
  · have e : n = 100 := by omega
    subst n; exact upperAt g (by decide) coverage tag100
  by_cases h1 : n = 101
  · subst n; exact upperAt g (by decide) coverage tag101
  by_cases h2 : n ≤ 126
  · have hm := upperAt (bigger g h2) (by decide) coverage tag126
    simp only [cap,ite_eq_right h,ite_eq_right h1,ite_eq_left h2]
    exact hm
  have e : n = 127 := by omega
  subst n; exact upperAt g (by decide) coverage tag127
#print axioms upperUsing
