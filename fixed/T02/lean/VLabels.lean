import VCore
namespace SeedV
set_option maxHeartbeats 40000000
set_option maxRecDepth 10000

-- The core reaches all four sides of the original square.
def Inside (n : Nat) (p : Pt) : Prop :=
  p.1 < 30 + n ∧ p.2 < 30 + n ∧ 129 < p.1 + n ∧ 129 < p.2 + n
def Near (n : Nat) (p q : Pt) : Prop :=
  p.1 < q.1 + n ∧ p.2 < q.2 + n ∧ q.1 < p.1 + n ∧ q.2 < p.2 + n
instance (n : Nat) (p : Pt) : Decidable (Inside n p) := by unfold Inside; infer_instance
instance (n : Nat) (p q : Pt) : Decidable (Near n p q) := by unfold Near; infer_instance

def tag120Fn (p : Pt) : Nat :=
  if p = (43,116) then 1 else
  if p = (116,116) then 1 else
  0
def tag123Fn (p : Pt) : Nat :=
  if p = (43,116) then 1 else
  if p = (116,116) then 1 else
  if p = (9,9) then 2 else
  if p = (9,150) then 2 else
  if p = (150,9) then 2 else
  if p = (150,150) then 2 else
  0
def tag125Fn (p : Pt) : Nat :=
  if p = (43,116) then 1 else
  if p = (116,116) then 1 else
  if p = (6,13) then 2 else
  if p = (9,150) then 2 else
  if p = (146,6) then 2 else
  if p = (150,150) then 2 else
  if p = (9,9) then 3 else
  if p = (13,153) then 3 else
  if p = (150,9) then 3 else
  if p = (153,146) then 3 else
  0
def tag126Fn (p : Pt) : Nat :=
  if p = (43,116) then 1 else
  if p = (116,116) then 1 else
  if p = (4,45) then 2 else
  if p = (155,114) then 2 else
  if p = (45,155) then 3 else
  if p = (114,4) then 3 else
  if p = (6,13) then 4 else
  if p = (9,150) then 4 else
  if p = (146,6) then 4 else
  if p = (150,150) then 4 else
  if p = (9,9) then 5 else
  if p = (13,153) then 5 else
  if p = (150,9) then 5 else
  if p = (153,146) then 5 else
  0
def tag127Fn (p : Pt) : Nat :=
  if p = (43,116) then 1 else
  if p = (116,116) then 1 else
  if p = (3,100) then 2 else
  if p = (155,114) then 2 else
  if p = (4,45) then 3 else
  if p = (156,59) then 3 else
  if p = (45,155) then 4 else
  if p = (59,3) then 4 else
  if p = (100,156) then 5 else
  if p = (114,4) then 5 else
  if p = (6,13) then 6 else
  if p = (9,150) then 6 else
  if p = (146,6) then 6 else
  if p = (150,150) then 6 else
  if p = (9,9) then 7 else
  if p = (13,153) then 7 else
  if p = (150,9) then 7 else
  if p = (153,146) then 7 else
  0
def tag129Fn (p : Pt) : Nat :=
  if p = (43,116) then 1 else
  if p = (116,116) then 1 else
  if p = (3,100) then 2 else
  if p = (155,114) then 2 else
  if p = (4,45) then 3 else
  if p = (156,59) then 3 else
  if p = (45,155) then 4 else
  if p = (59,3) then 4 else
  if p = (100,156) then 5 else
  if p = (114,4) then 5 else
  if p = (2,152) then 6 else
  if p = (6,13) then 6 else
  if p = (146,6) then 6 else
  if p = (150,150) then 6 else
  if p = (7,2) then 7 else
  if p = (9,150) then 7 else
  if p = (150,9) then 7 else
  if p = (152,157) then 7 else
  if p = (9,9) then 8 else
  if p = (13,153) then 8 else
  if p = (153,146) then 8 else
  if p = (157,7) then 8 else
  0
def tag130Fn (p : Pt) : Nat :=
  if p = (0,116) then 1 else
  if p = (43,116) then 1 else
  if p = (116,116) then 1 else
  if p = (0,83) then 2 else
  if p = (155,114) then 2 else
  if p = (3,100) then 3 else
  if p = (156,59) then 3 else
  if p = (4,45) then 4 else
  if p = (159,76) then 4 else
  if p = (45,155) then 5 else
  if p = (59,3) then 5 else
  if p = (76,0) then 6 else
  if p = (83,159) then 6 else
  if p = (100,156) then 7 else
  if p = (114,4) then 7 else
  if p = (2,152) then 8 else
  if p = (43,0) then 8 else
  if p = (150,150) then 8 else
  if p = (6,13) then 9 else
  if p = (9,150) then 9 else
  if p = (146,6) then 9 else
  if p = (152,157) then 9 else
  if p = (7,2) then 10 else
  if p = (13,153) then 10 else
  if p = (150,9) then 10 else
  if p = (153,146) then 10 else
  if p = (9,9) then 11 else
  if p = (116,159) then 11 else
  if p = (157,7) then 11 else
  0
def tag (n : Nat) (p : Pt) : Nat :=
  if n ≤ 120 then tag120Fn p else
  if n ≤ 123 then tag123Fn p else
  if n ≤ 125 then tag125Fn p else
  if n ≤ 126 then tag126Fn p else
  if n ≤ 127 then tag127Fn p else
  if n ≤ 129 then tag129Fn p else
  tag130Fn p
def anchor (p : Pt) : Pt := if p.2 = 43 then (47,43) else (112,116)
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

theorem tag120 : tagCheck 120 = true := by decide +kernel
theorem tag123 : tagCheck 123 = true := by decide +kernel
theorem tag125 : tagCheck 125 = true := by decide +kernel
theorem tag126 : tagCheck 126 = true := by decide +kernel
theorem tag127 : tagCheck 127 = true := by decide +kernel
theorem tag129 : tagCheck 129 = true := by decide +kernel
theorem tag130 : tagCheck 130 = true := by decide +kernel
theorem inner {s : List Pt} {n : Nat} (f : Fits n (s ++ core))
    {p : Pt} (h : p ∈ s) : Inside n p := by
  have inS : p ∈ s ++ core := List.mem_append.mpr (.inl h)
  have ad : ∀ a ∈ core, a ∈ s ++ core := fun a ha => List.mem_append.mpr (.inr ha)
  exact ⟨(f p inS (30,83) (ad _ (by decide +kernel))).1,
    (f p inS (66,30) (ad _ (by decide +kernel))).2,
    (f (129,66) (ad _ (by decide +kernel)) p inS).1,
    (f (83,129) (ad _ (by decide +kernel)) p inS).2⟩

theorem extra_open {n : Nat} {s : List Pt} (g : Good n s) (up : n ≤ 130)
    (coverage : ∀ x y : Nat, x < 160 → y < 160 → Covered (x,y))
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

theorem upperAt {n : Nat} {s : List Pt} (g : Good n s) (up : n ≤ 130)
    (coverage : ∀ x y : Nat, x < 160 → y < 160 → Covered (x,y))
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

theorem upperUsing (coverage : ∀ x y : Nat, x < 160 → y < 160 → Covered (x,y))
    {n : Nat} (_lo : 100 ≤ n) (up : n ≤ 130)
    {s : List Pt} (g : Good n s) : s.length ≤ cap n := by
  by_cases h120 : n ≤ 120
  · have hm := upperAt (bigger g (k:=120) (by omega)) (by decide) coverage tag120
    simp only [cap,ite_eq_left h120]
    exact hm
  by_cases h123 : n ≤ 123
  · have hm := upperAt (bigger g (k:=123) (by omega)) (by decide) coverage tag123
    simp only [cap,ite_eq_right h120,ite_eq_left h123]
    exact hm
  by_cases h125 : n ≤ 125
  · have hm := upperAt (bigger g (k:=125) (by omega)) (by decide) coverage tag125
    simp only [cap,ite_eq_right h120,ite_eq_right h123,ite_eq_left h125]
    exact hm
  by_cases h126 : n ≤ 126
  · have hm := upperAt (bigger g (k:=126) (by omega)) (by decide) coverage tag126
    simp only [cap,ite_eq_right h120,ite_eq_right h123,ite_eq_right h125,ite_eq_left h126]
    exact hm
  by_cases h127 : n ≤ 127
  · have hm := upperAt (bigger g (k:=127) (by omega)) (by decide) coverage tag127
    simp only [cap,ite_eq_right h120,ite_eq_right h123,ite_eq_right h125,ite_eq_right h126,ite_eq_left h127]
    exact hm
  by_cases h129 : n ≤ 129
  · have hm := upperAt (bigger g (k:=129) (by omega)) (by decide) coverage tag129
    simp only [cap,ite_eq_right h120,ite_eq_right h123,ite_eq_right h125,ite_eq_right h126,ite_eq_right h127,ite_eq_left h129]
    exact hm
  have hm := upperAt (bigger g (k:=130) (by omega)) (by decide) coverage tag130
  simp only [cap,ite_eq_right h120,ite_eq_right h123,ite_eq_right h125,ite_eq_right h126,ite_eq_right h127,ite_eq_right h129]
  exact hm
#print axioms upperUsing
end SeedV
