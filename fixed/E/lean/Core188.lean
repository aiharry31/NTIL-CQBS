/-
Fixed-core NTIL proof. All coordinates in this development are shifted
by (+27,+27) relative to the original 100-square, so that the window is
0..153. The core is the list of all 188 non-diagonal sites of E.
The following two SHA256 values identify the input and table.
 07adba4c0e4b013a05389ee488ab067e513edc27abbdca978b3002d272695f05
 76be9d23b873110f2b430c6626c1267497c31e0ccb4c6552bffd75e2d1a153bc
-/
import Std
set_option maxHeartbeats 8000000
set_option maxRecDepth 10000
abbrev Pt := Nat × Nat
def ptAt (i : Nat) : Pt :=
   (if i < 94 then (if i < 47 then (if i < 23 then (if i < 11 then (if i < 5 then (if i < 2 then (if i < 1 then (27,67) else
          (27,75)) else
         (if i < 3 then (28,61) else
          (if i < 4 then (28,90) else
           (29,65)))) else
        (if i < 8 then (if i < 6 then (29,108) else
          (if i < 7 then (30,76) else
           (30,112))) else
         (if i < 9 then (31,61) else
          (if i < 10 then (31,84) else
           (32,52))))) else
       (if i < 17 then (if i < 14 then (if i < 12 then (32,110) else
          (if i < 13 then (33,89) else
           (33,99))) else
         (if i < 15 then (34,83) else
          (if i < 16 then (34,111) else
           (35,99)))) else
        (if i < 20 then (if i < 18 then (35,115) else
          (if i < 19 then (36,91) else
           (37,62))) else
         (if i < 21 then (37,104) else
          (if i < 22 then (38,35) else
           (38,67)))))) else
      (if i < 35 then (if i < 29 then (if i < 26 then (if i < 24 then (39,44) else
          (if i < 25 then (39,100) else
           (40,50))) else
         (if i < 27 then (40,95) else
          (if i < 28 then (41,30) else
           (41,103)))) else
        (if i < 32 then (if i < 30 then (42,34) else
          (if i < 31 then (42,74) else
           (43,32))) else
         (if i < 33 then (43,52) else
          (if i < 34 then (44,46) else
           (44,114))))) else
       (if i < 41 then (if i < 38 then (if i < 36 then (45,29) else
          (if i < 37 then (45,55) else
           (46,88))) else
         (if i < 39 then (46,109) else
          (if i < 40 then (47,48) else
           (47,93)))) else
        (if i < 44 then (if i < 42 then (48,68) else
          (if i < 43 then (48,106) else
           (49,37))) else
         (if i < 45 then (49,89) else
          (if i < 46 then (50,41) else
           (50,113))))))) else
     (if i < 70 then (if i < 58 then (if i < 52 then (if i < 49 then (if i < 48 then (51,80) else
          (51,96)) else
         (if i < 50 then (52,110) else
          (if i < 51 then (52,121) else
           (53,39)))) else
        (if i < 55 then (if i < 53 then (53,74) else
          (if i < 54 then (54,33) else
           (54,35))) else
         (if i < 56 then (55,82) else
          (if i < 57 then (55,108) else
           (56,63))))) else
       (if i < 64 then (if i < 61 then (if i < 59 then (56,70) else
          (if i < 60 then (57,51) else
           (58,40))) else
         (if i < 62 then (59,81) else
          (if i < 63 then (59,82) else
           (60,47)))) else
        (if i < 67 then (if i < 65 then (60,68) else
          (if i < 66 then (61,122) else
           (61,125))) else
         (if i < 68 then (62,36) else
          (if i < 69 then (62,116) else
           (63,28)))))) else
      (if i < 82 then (if i < 76 then (if i < 73 then (if i < 71 then (63,97) else
          (if i < 72 then (64,33) else
           (64,49))) else
         (if i < 74 then (65,46) else
          (if i < 75 then (65,124) else
           (66,72)))) else
        (if i < 79 then (if i < 77 then (66,84) else
          (if i < 78 then (67,115) else
           (67,126))) else
         (if i < 80 then (68,93) else
          (if i < 81 then (68,105) else
           (69,31))))) else
       (if i < 88 then (if i < 85 then (if i < 83 then (69,66) else
          (if i < 84 then (70,34) else
           (70,97))) else
         (if i < 86 then (71,55) else
          (if i < 87 then (71,59) else
           (72,59)))) else
        (if i < 91 then (if i < 89 then (72,87) else
          (if i < 90 then (73,51) else
           (74,100))) else
         (if i < 92 then (74,111) else
          (if i < 93 then (75,126) else
           (76,123)))))))) else
    (if i < 141 then (if i < 117 then (if i < 105 then (if i < 99 then (if i < 96 then (if i < 95 then (77,30) else
          (78,27)) else
         (if i < 97 then (79,42) else
          (if i < 98 then (79,53) else
           (80,102)))) else
        (if i < 102 then (if i < 100 then (81,66) else
          (if i < 101 then (81,94) else
           (82,94))) else
         (if i < 103 then (82,98) else
          (if i < 104 then (83,56) else
           (83,119))))) else
       (if i < 111 then (if i < 108 then (if i < 106 then (84,87) else
          (if i < 107 then (84,122) else
           (85,48))) else
         (if i < 109 then (85,60) else
          (if i < 110 then (86,27) else
           (86,38)))) else
        (if i < 114 then (if i < 112 then (87,69) else
          (if i < 113 then (87,81) else
           (88,29))) else
         (if i < 115 then (88,107) else
          (if i < 116 then (89,104) else
           (89,120)))))) else
      (if i < 129 then (if i < 123 then (if i < 120 then (if i < 118 then (90,56) else
          (if i < 119 then (90,125) else
           (91,37))) else
         (if i < 121 then (91,117) else
          (if i < 122 then (92,28) else
           (92,31)))) else
        (if i < 126 then (if i < 124 then (93,85) else
          (if i < 125 then (93,106) else
           (94,71))) else
         (if i < 127 then (94,72) else
          (if i < 128 then (95,113) else
           (96,102))))) else
       (if i < 135 then (if i < 132 then (if i < 130 then (97,83) else
          (if i < 131 then (97,90) else
           (98,45))) else
         (if i < 133 then (98,71) else
          (if i < 134 then (99,118) else
           (99,120)))) else
        (if i < 138 then (if i < 136 then (100,79) else
          (if i < 137 then (100,114) else
           (101,32))) else
         (if i < 139 then (101,43) else
          (if i < 140 then (102,57) else
           (102,73))))))) else
     (if i < 164 then (if i < 152 then (if i < 146 then (if i < 143 then (if i < 142 then (103,40) else
          (103,112)) else
         (if i < 144 then (104,64) else
          (if i < 145 then (104,116) else
           (105,47)))) else
        (if i < 149 then (if i < 147 then (105,85) else
          (if i < 148 then (106,60) else
           (106,105))) else
         (if i < 150 then (107,44) else
          (if i < 151 then (107,65) else
           (108,98))))) else
       (if i < 158 then (if i < 155 then (if i < 153 then (108,124) else
          (if i < 154 then (109,39) else
           (109,107))) else
         (if i < 156 then (110,101) else
          (if i < 157 then (110,121) else
           (111,79)))) else
        (if i < 161 then (if i < 159 then (111,119) else
          (if i < 160 then (112,50) else
           (112,123))) else
         (if i < 162 then (113,58) else
          (if i < 163 then (113,103) else
           (114,53)))))) else
      (if i < 176 then (if i < 170 then (if i < 167 then (if i < 165 then (114,109) else
          (if i < 166 then (115,86) else
           (115,118))) else
         (if i < 168 then (116,49) else
          (if i < 169 then (116,91) else
           (117,62)))) else
        (if i < 173 then (if i < 171 then (118,38) else
          (if i < 172 then (118,54) else
           (119,42))) else
         (if i < 174 then (119,70) else
          (if i < 175 then (120,54) else
           (120,64))))) else
       (if i < 182 then (if i < 179 then (if i < 177 then (121,43) else
          (if i < 178 then (121,101) else
           (122,69))) else
         (if i < 180 then (122,92) else
          (if i < 181 then (123,41) else
           (123,77)))) else
        (if i < 185 then (if i < 183 then (124,45) else
          (if i < 184 then (124,88) else
           (125,63))) else
         (if i < 186 then (125,92) else
          (if i < 187 then (126,78) else
           (126,86)))))))))
def core : List Pt := (List.range 188).map ptAt
theorem core_size : core.length = 188 := by simp [core]
theorem core_mem {i : Nat} (h : i < 188) : ptAt i ∈ core :=
  List.mem_map.mpr ⟨i, List.mem_range.mpr h, rfl⟩

def air : List Pt :=
  [(57,57),(57,96),(96,57),(96,96),
   (26,95),(58,26),(127,58),(95,127),
   (1,151),(2,1),(152,2),(151,152)]

def col (a b c : Pt) : Bool :=
  a.1*b.2 + b.1*c.2 + c.1*a.2 == a.2*b.1 + b.2*c.1 + c.2*a.1

def Clear (s : List Pt) : Prop :=
  ∀ p ∈ s, ∀ a ∈ s, ∀ b ∈ s, p ≠ a → p ≠ b → a ≠ b → col p a b = false

def Fits (n : Nat) (s : List Pt) : Prop :=
  ∀ p ∈ s, ∀ q ∈ s, p.1 < q.1 + n ∧ p.2 < q.2 + n

def Good (n : Nat) (extra : List Pt) : Prop :=
  (extra ++ core).Nodup ∧ Clear (extra ++ core) ∧ Fits n (extra ++ core)

def cap (n : Nat) : Nat :=
  if n ≤ 100 then 2 else if n = 101 then 4 else if n ≤ 126 then 6 else 7

def Covered (p : Pt) : Prop := p ∈ air ∨ p ∈ core ∨
  ∃ a ∈ core, ∃ b ∈ core, a ≠ b ∧ col p a b = true

def siteOK (p : Pt) (code : Nat) : Bool :=
  if code = 65535 then decide (p ∈ air) else
  let i := code / 256
  let j := code % 256
  if i < 188 ∧ j < 188 then
    if i = j then decide (p = ptAt i)
    else decide (ptAt i ≠ ptAt j) && col p (ptAt i) (ptAt j)
  else false
theorem site_sound (p : Pt) (code : Nat) (h : siteOK p code = true) : Covered p := by
  unfold siteOK at h
  split at h
  · exact Or.inl (of_decide_eq_true h)
  · dsimp only at h
    split at h
    · rename_i ij
      split at h
      · have e := of_decide_eq_true h
        exact Or.inr (Or.inl (e.symm ▸ core_mem ij.1))
      · have z := (Bool.and_eq_true _ _).mp h
        exact Or.inr (Or.inr ⟨_, core_mem ij.1, _, core_mem ij.2, of_decide_eq_true z.1, z.2⟩)
    · contradiction

def rowOK (x y : Nat) : List Nat → Bool
  | [] => y == 154
  | c :: cs => siteOK (x,y) c && rowOK x (y+1) cs

theorem row_sound (x y : Nat) (xs : List Nat) (h : rowOK x y xs = true)
    (j : Nat) (low : y ≤ j) (hi : j < 154) : Covered (x,j) := by
  induction xs generalizing y with
  | nil =>
    have hy : y = 154 := by simpa [rowOK] using h
    omega
  | cons c cs ih =>
    rw [rowOK, Bool.and_eq_true] at h
    by_cases e : y = j
    · subst j; exact site_sound _ c h.1
    · exact ih (y+1) h.2 (by omega)

def boardOK (x : Nat) : List (List Nat) → Bool
  | [] => x == 154
  | l :: ls => rowOK x 0 l && boardOK (x+1) ls

theorem board_sound (x : Nat) (xs : List (List Nat)) (h : boardOK x xs = true)
    (i j : Nat) (lo : x ≤ i) (hi : i < 154) (hj : j < 154) : Covered (i,j) := by
  induction xs generalizing x with
  | nil =>
    have hx : x = 154 := by simpa [boardOK] using h
    omega
  | cons l ls ih =>
    rw [boardOK, Bool.and_eq_true] at h
    by_cases e : x = i
    · subst i; exact row_sound x 0 l h.1 j (Nat.zero_le _) hj
    · exact ih (x+1) h.2 (by omega)
