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

def core : List (Pt) := [(0, 7), (0, 15), (1, 9), (1, 18), (2, 14), (2, 20), (3, 2), (3, 6), (4, 10), (5, 1), (5, 16), (6, 11), (6, 20), (7, 5), (7, 23), (8, 0), (8, 10), (9, 2), (9, 22), (10, 15), (10, 19), (11, 17), (12, 6), (13, 4), (13, 8), (14, 1), (14, 21), (15, 13), (15, 23), (16, 0), (16, 18), (17, 3), (17, 12), (18, 7), (18, 22), (19, 13), (20, 17), (20, 21), (21, 3), (21, 9), (22, 5), (22, 14), (23, 8), (23, 16)]

def freeSites : List (Pt) := [(4, 4), (4, 19), (11, 11), (11, 12), (12, 11), (12, 12), (19, 4), (19, 19)]

def walls : List (Pt × Pt) := [((0, 7), (0, 15)), ((1, 9), (1, 18)), ((2, 14), (2, 20)), ((3, 2), (3, 6)), ((5, 1), (5, 16)), ((6, 11), (6, 20)), ((7, 5), (7, 23)), ((8, 0), (8, 10)), ((9, 2), (9, 22)), ((10, 15), (10, 19)), ((13, 4), (13, 8)), ((14, 1), (14, 21)), ((15, 13), (15, 23)), ((16, 0), (16, 18)), ((17, 3), (17, 12)), ((18, 7), (18, 22)), ((20, 17), (20, 21)), ((21, 3), (21, 9)), ((22, 5), (22, 14)), ((23, 8), (23, 16)), ((8, 0), (16, 0)), ((5, 1), (14, 1)), ((3, 2), (9, 2)), ((17, 3), (21, 3)), ((7, 5), (22, 5)), ((3, 6), (12, 6)), ((0, 7), (18, 7)), ((13, 8), (23, 8)), ((1, 9), (21, 9)), ((4, 10), (8, 10)), ((15, 13), (19, 13)), ((2, 14), (22, 14)), ((0, 15), (10, 15)), ((5, 16), (23, 16)), ((11, 17), (20, 17)), ((1, 18), (16, 18)), ((2, 20), (6, 20)), ((14, 21), (20, 21)), ((9, 22), (18, 22)), ((7, 23), (15, 23)), ((0, 7), (14, 21)), ((16, 0), (2, 14)), ((23, 16), (9, 2)), ((7, 23), (21, 9))]

def forbidden : List (Pt × Pt × Pt) := [((4, 4), (4, 10), (4, 19)), ((4, 4), (11, 11), (12, 12)), ((4, 4), (11, 11), (19, 19)), ((4, 4), (12, 12), (19, 19)), ((4, 4), (13, 4), (19, 4)), ((4, 19), (10, 19), (19, 19)), ((4, 19), (11, 12), (12, 11)), ((4, 19), (11, 12), (19, 4)), ((4, 19), (12, 11), (19, 4)), ((6, 11), (11, 11), (12, 11)), ((11, 11), (11, 12), (11, 17)), ((11, 11), (12, 12), (19, 19)), ((11, 12), (12, 11), (19, 4)), ((11, 12), (12, 12), (17, 12)), ((12, 6), (12, 11), (12, 12)), ((19, 4), (19, 13), (19, 19))]

def menus : List (List Pt) := [[(4, 19), (11, 11), (12, 12), (19, 4)], [(4, 4), (11, 12), (12, 11), (19, 19)], [(12, 12), (19, 19)], [(12, 11), (19, 4)], [(11, 12), (19, 4)], [(11, 11), (19, 19)], [(4, 19), (12, 11)], [(4, 19), (11, 12)], [(4, 4), (12, 12)], [(4, 4), (11, 11)]]

theorem orTrue {a b : Bool} (e : (a || b) = true) : a = true ∨ b = true := by
  cases a <;> cases b <;> simp_all
def Good (s : List Pt) : Prop :=
  s.Nodup ∧ Clear s ∧ ∀ p ∈ s, p.1 < 24 ∧ p.2 < 24

def turn (p : Pt) : Pt := (23 - p.2, p.1)
def Quarter (s : List Pt) : Prop := ∀ p ∈ s, turn p ∈ s
def Half (s : List Pt) : Prop := ∀ p ∈ s, turn (turn p) ∈ s
def checkGood (s : List Pt) : Bool :=
  decide s.Nodup && tested s && s.all (fun p => decide (p.1 < 24 ∧ p.2 < 24))
theorem check_sound {s : List Pt} (e : checkGood s = true) : Good s := by
  simp only [checkGood,Bool.and_eq_true,decide_eq_true_eq,List.all_eq_true] at e
  exact ⟨e.1.1,tested_sound s e.1.2,e.2⟩

theorem start_ok : Good core ∧ core.length = 44 ∧ Quarter core := by
  have h : checkGood core = true := by decide +kernel
  have k : core.all (fun p => decide (turn p ∈ core)) = true := by decide +kernel
  exact ⟨check_sound h,rfl,fun p hp => of_decide_eq_true (List.all_eq_true.mp k p hp)⟩

theorem locate {s : List Pt} (ok : Good s) (h : core ⊆ s) : s ⊆ core ++ freeSites := by
  have b : walls.all (fun z => decide (z.1 ∈ core ∧ z.2 ∈ core ∧ z.1 ≠ z.2)) = true := by decide +kernel
  have k : (List.range 24).all (fun x => (List.range 24).all (fun y =>
      decide ((x,y) ∈ core ++ freeSites) || walls.any (fun z => col (x,y) z.1 z.2))) = true := by decide +kernel
  intro p hp
  have bd := ok.2.2 p hp
  have q := List.all_eq_true.mp (List.all_eq_true.mp k p.1 (List.mem_range.mpr bd.1))
    p.2 (List.mem_range.mpr bd.2)
  rcases orTrue q with mv|w
  · exact of_decide_eq_true mv
  obtain ⟨z,hz,c⟩ := List.any_eq_true.mp w
  obtain ⟨a,b',d⟩ := of_decide_eq_true (List.all_eq_true.mp b z hz)
  by_cases pa : p = z.1
  · exact List.mem_append.mpr (Or.inl (pa.symm ▸ a))
  by_cases pb : p = z.2
  · exact List.mem_append.mpr (Or.inl (pb.symm ▸ b'))
  exact (Bool.false_ne_true ((ok.2.1 p hp z.1 (h a) z.2 (h b') pa pb d).symm.trans c)).elim

def powers : List Pt → List (List Pt)
 | [] => [[]]
 | p :: ps => powers ps ++ (powers ps).map (List.cons p)
theorem filter_case (s t : List Pt) : t.filter (fun p => decide (p ∈ s)) ∈ powers t := by
  induction t with
  | nil => simp [powers]
  | cons a t ih =>
    rw [powers,List.filter_cons]
    split
    · exact List.mem_append.mpr (Or.inr (List.mem_map.mpr ⟨_,ih,rfl⟩))
    · exact List.mem_append.mpr (Or.inl ih)
def containsBad (s : List Pt) : Bool :=
  forbidden.any (fun z => decide (z.1 ∈ s ∧ z.2.1 ∈ s ∧ z.2.2 ∈ s))

theorem classify {s : List Pt} (ok : Good s) (h : core ⊆ s) :
    ∃ m ∈ menus, s ⊆ core ++ m := by
  have k : (powers freeSites).all (fun w => menus.any (fun m => decide (w ⊆ m)) ||
     containsBad (core ++ w)) = true := by decide +kernel
  let w := freeSites.filter (fun p => decide (p ∈ s))
  have hj : s ⊆ core ++ w := by
    intro p hp
    rcases List.mem_append.mp (locate ok h hp) with a|b
    · exact List.mem_append.mpr (Or.inl a)
    · exact List.mem_append.mpr (Or.inr (List.mem_filter.mpr ⟨b,decide_eq_true hp⟩))
  have hk : core ++ w ⊆ s :=
    List.append_subset.mpr ⟨h,fun _ e => of_decide_eq_true (List.mem_filter.mp e).2⟩
  rcases orTrue (List.all_eq_true.mp k w (filter_case s freeSites)) with f|f
  · obtain ⟨m,hm,sub⟩ := List.any_eq_true.mp f
    exact ⟨m,hm,hj.trans (List.append_subset.mpr ⟨List.subset_append_left _ _,
      (of_decide_eq_true sub).trans (List.subset_append_right _ _)⟩)⟩
  have b : forbidden.all (fun z => decide (z.1 ≠ z.2.1 ∧ z.1 ≠ z.2.2 ∧ z.2.1 ≠ z.2.2 ∧
      col z.1 z.2.1 z.2.2 = true)) = true := by decide +kernel
  obtain ⟨z,hz,hz'⟩ := List.any_eq_true.mp f
  obtain ⟨a,u,v,c⟩ := of_decide_eq_true (List.all_eq_true.mp b z hz)
  obtain ⟨x,y,l⟩ := of_decide_eq_true hz'
  exact (Bool.false_ne_true ((ok.2.1 _ (hk x) _ (hk y) _ (hk l) a u v).symm.trans c)).elim

theorem no_quarter_extension {s : List Pt} (ok : Good s) (h : core ⊆ s) (rot : Quarter s) :
    s ⊆ core := by
  have k : menus.all (fun m => m.all (fun p => decide (turn p ∉ core ++ m))) = true := by decide +kernel
  obtain ⟨m,hm,sub⟩ := classify ok h
  intro p hp
  rcases List.mem_append.mp (sub hp) with a|a
  · exact a
  · exact (of_decide_eq_true (List.all_eq_true.mp (List.all_eq_true.mp k m hm) p a)
      (sub (rot p hp))).elim

theorem listed_ok (m : List Pt) (hm : m ∈ menus) : Good (core ++ m) := by
  have k : menus.all (fun v => checkGood (core ++ v)) = true := by decide +kernel
  exact check_sound (List.all_eq_true.mp k m hm)
def Maximal (s : List Pt) : Prop :=
  ∀ t : List Pt, Good t → s ⊆ t → t ⊆ s
theorem maximal_iff {s : List Pt} (ok : Good s) (h : core ⊆ s) :
    Maximal s ↔ ∃ m ∈ menus, s ⊆ core ++ m ∧ core ++ m ⊆ s := by
  have a : menus.all (fun m => menus.all (fun k =>
    decide (core ++ m ⊆ core ++ k → m = k))) = true := by decide +kernel
  constructor
  · intro mx
    obtain ⟨m,hm,sub⟩ := classify ok h
    exact ⟨m,hm,sub,mx _ (listed_ok m hm) sub⟩
  · rintro ⟨m,hm,_,back⟩ t gt st
    obtain ⟨k,hk,tk⟩ := classify gt (h.trans st)
    have e := of_decide_eq_true (List.all_eq_true.mp (List.all_eq_true.mp a m hm) k hk)
    have eq := e (back.trans (st.trans tk))
    subst k
    exact tk.trans back

theorem le_len {s t : List Pt} (nd : s.Nodup) (st : s ⊆ t) : s.length ≤ t.length := by
  induction s generalizing t with
  | nil => simp
  | cons p ps ih =>
    obtain ⟨px,nd'⟩ := List.nodup_cons.mp nd
    obtain ⟨pt,ps'⟩ := List.cons_subset.mp st
    have h : ps ⊆ t.erase p :=
      fun {x} hx => (List.mem_erase_of_ne (show x ≠ p from fun e => px (e ▸ hx))).mpr (ps' hx)
    have l := ih nd' h
    rw [List.length_erase_of_mem pt] at l
    have z := List.length_pos_of_mem pt
    simp only [List.length_cons]
    omega

theorem two_large :
    menus.Nodup ∧ menus.length = 10 ∧
    (menus.filter (fun m => m.length == 4)).length = 2 ∧
    (menus.filter (fun m => m.length == 2)).length = 8 := by decide +kernel

theorem full_classification {s : List Pt} (ok : Good s) (h : core ⊆ s) (l : s.length ≥ 48) :
    s.length = 48 ∧ Half s ∧ ∃ m ∈ menus, m.length = 4 ∧ s ⊆ core ++ m ∧ core ++ m ⊆ s := by
  have d : menus.all (fun m => decide (m.length = 2 ∨ m.length = 4)) = true := by decide +kernel
  have r : menus.all (fun m => (core ++ m).all (fun p =>
      decide (m.length = 4 → turn (turn p) ∈ core ++ m))) = true := by decide +kernel
  obtain ⟨m,hm,sub⟩ := classify ok h
  have u := le_len ok.1 sub
  rw [List.length_append,start_ok.2.1] at u
  have q := of_decide_eq_true (List.all_eq_true.mp d m hm)
  have k : m.length = 4 := by omega
  have back : core ++ m ⊆ s := by
    intro p hp
    apply Classical.byContradiction
    intro hn
    have ix := le_len (List.nodup_cons.mpr ⟨hn,ok.1⟩) (List.cons_subset.mpr ⟨hp,sub⟩)
    rw [List.length_append,start_ok.2.1,List.length_cons] at ix
    omega
  exact ⟨by omega,fun p hp => back
    (of_decide_eq_true (List.all_eq_true.mp (List.all_eq_true.mp r m hm) p (sub hp)) k),
    m,hm,k,sub,back⟩
#print axioms start_ok
#print axioms no_quarter_extension
#print axioms maximal_iff
#print axioms two_large
#print axioms full_classification

theorem ten_distinct (m k : List Pt) (hm : m ∈ menus) (hk : k ∈ menus)
    (sub : core ++ m ⊆ core ++ k) : m = k := by
  have d : menus.all (fun x => menus.all (fun y =>
      decide (core ++ x ⊆ core ++ y → x = y))) = true := by decide +kernel
  exact of_decide_eq_true (List.all_eq_true.mp (List.all_eq_true.mp d m hm) k hk) sub

theorem listed_maximal (m : List Pt) (hm : m ∈ menus) :
    Good (core ++ m) ∧ Maximal (core ++ m) ∧ (core ++ m).length = 44 + m.length := by
  have g := listed_ok m hm
  exact ⟨g,(maximal_iff g (List.subset_append_left _ _)).mpr
    ⟨m,hm,List.Subset.refl _,List.Subset.refl _⟩,by rw [List.length_append,start_ok.2.1]⟩

def A48 : List Pt := [(4,4),(11,12),(12,11),(19,19)]
def B48 : List Pt := [(4,19),(11,11),(12,12),(19,4)]
theorem catalogue : menus.filter (fun m => m.length == 4) = [B48,A48] ∧ A48 ≠ B48 := by decide +kernel
theorem witness_half : ∃ s : List Pt, Good s ∧ core ⊆ s ∧ Half s ∧ s.length = 48 := by
  have ok := listed_ok A48 (by decide +kernel)
  have h := List.subset_append_left core A48
  have l : (core ++ A48).length = 48 := rfl
  exact ⟨_,ok,h,(full_classification ok h (Nat.le_of_eq l.symm)).2.1,l⟩
#print axioms ten_distinct
#print axioms listed_maximal
#print axioms catalogue
#print axioms witness_half
