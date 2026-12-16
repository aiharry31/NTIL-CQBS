import Basis
set_option maxHeartbeats 20000000
set_option maxRecDepth 20000
namespace SeedU
-- Shift coordinates by (+30,+30). Input SHA256 5a4c61a4cb06a27cb52e3e5d230bb29f5c005c0ba358811dc2d208f893b2c973
def ptAt (i : Nat) : Pt :=
   (if i < 95 then (if i < 47 then (if i < 23 then (if i < 11 then (if i < 5 then (if i < 2 then (if i < 1 then (30,83) else
          (30,93)) else
         (if i < 3 then (31,63) else
          (if i < 4 then (31,68) else
           (32,56)))) else
        (if i < 8 then (if i < 6 then (32,110) else
          (if i < 7 then (33,63) else
           (33,99))) else
         (if i < 9 then (34,87) else
          (if i < 10 then (34,107) else
           (35,50))))) else
       (if i < 17 then (if i < 14 then (if i < 12 then (35,106) else
          (if i < 13 then (36,49) else
           (36,85))) else
         (if i < 15 then (37,70) else
          (if i < 16 then (37,81) else
           (38,40)))) else
        (if i < 20 then (if i < 18 then (38,92) else
          (if i < 19 then (39,65) else
           (39,117))) else
         (if i < 21 then (40,84) else
          (if i < 22 then (40,121) else
           (41,50)))))) else
      (if i < 35 then (if i < 29 then (if i < 26 then (if i < 24 then (41,70) else
          (if i < 25 then (42,39) else
           (42,78))) else
         (if i < 27 then (43,112) else
          (if i < 28 then (43,116) else
           (44,46)))) else
        (if i < 32 then (if i < 30 then (44,104) else
          (if i < 31 then (45,95) else
           (46,58))) else
         (if i < 33 then (46,115) else
          (if i < 34 then (47,43) else
           (47,84))))) else
       (if i < 41 then (if i < 38 then (if i < 36 then (48,61) else
          (if i < 37 then (48,90) else
           (49,32))) else
         (if i < 39 then (49,123) else
          (if i < 40 then (50,118) else
           (50,124)))) else
        (if i < 44 then (if i < 42 then (51,61) else
          (if i < 43 then (51,82) else
           (52,34))) else
         (if i < 45 then (52,106) else
          (if i < 46 then (53,35) else
           (53,52))))))) else
     (if i < 71 then (if i < 59 then (if i < 53 then (if i < 50 then (if i < 48 then (54,58) else
          (if i < 49 then (54,82) else
           (55,44))) else
         (if i < 51 then (55,95) else
          (if i < 52 then (56,71) else
           (56,127)))) else
        (if i < 56 then (if i < 54 then (57,67) else
          (if i < 55 then (57,97) else
           (58,105))) else
         (if i < 57 then (58,113) else
          (if i < 58 then (59,80) else
           (60,33))))) else
       (if i < 65 then (if i < 62 then (if i < 60 then (60,80) else
          (if i < 61 then (61,108) else
           (61,111))) else
         (if i < 63 then (62,57) else
          (if i < 64 then (62,86) else
           (63,126)))) else
        (if i < 68 then (if i < 66 then (63,128) else
          (if i < 67 then (64,45) else
           (64,55))) else
         (if i < 69 then (65,72) else
          (if i < 70 then (65,120) else
           (66,30)))))) else
      (if i < 83 then (if i < 77 then (if i < 74 then (if i < 72 then (67,38) else
          (if i < 73 then (67,102) else
           (68,90))) else
         (if i < 75 then (68,128) else
          (if i < 76 then (69,48) else
           (69,68)))) else
        (if i < 80 then (if i < 78 then (70,118) else
          (if i < 79 then (70,122) else
           (71,85))) else
         (if i < 81 then (71,103) else
          (if i < 82 then (72,34) else
           (72,94))))) else
       (if i < 89 then (if i < 86 then (if i < 84 then (73,62) else
          (if i < 85 then (74,36) else
           (74,71))) else
         (if i < 87 then (75,40) else
          (if i < 88 then (75,47) else
           (76,30)))) else
        (if i < 92 then (if i < 90 then (77,51) else
          (if i < 91 then (77,54) else
           (78,37))) else
         (if i < 93 then (78,117) else
          (if i < 94 then (79,59) else
           (79,60)))))))) else
    (if i < 142 then (if i < 118 then (if i < 106 then (if i < 100 then (if i < 97 then (if i < 96 then (80,99) else
          (80,100)) else
         (if i < 98 then (81,42) else
          (if i < 99 then (81,122) else
           (82,105)))) else
        (if i < 103 then (if i < 101 then (82,108) else
          (if i < 102 then (83,129) else
           (84,112))) else
         (if i < 104 then (84,119) else
          (if i < 105 then (85,88) else
           (85,123))))) else
       (if i < 112 then (if i < 109 then (if i < 107 then (86,97) else
          (if i < 108 then (87,65) else
           (87,125))) else
         (if i < 110 then (88,56) else
          (if i < 111 then (88,74) else
           (89,37)))) else
        (if i < 115 then (if i < 113 then (89,41) else
          (if i < 114 then (90,91) else
           (90,111))) else
         (if i < 116 then (91,31) else
          (if i < 117 then (91,69) else
           (92,57)))))) else
      (if i < 130 then (if i < 124 then (if i < 121 then (if i < 119 then (92,121) else
          (if i < 120 then (93,129) else
           (94,39))) else
         (if i < 122 then (94,87) else
          (if i < 123 then (95,104) else
           (95,114)))) else
        (if i < 127 then (if i < 125 then (96,31) else
          (if i < 126 then (96,33) else
           (97,73))) else
         (if i < 128 then (97,102) else
          (if i < 129 then (98,48) else
           (98,51))))) else
       (if i < 136 then (if i < 133 then (if i < 131 then (99,79) else
          (if i < 132 then (99,126) else
           (100,79))) else
         (if i < 134 then (101,46) else
          (if i < 135 then (101,54) else
           (102,62)))) else
        (if i < 139 then (if i < 137 then (102,92) else
          (if i < 138 then (103,32) else
           (103,88))) else
         (if i < 140 then (104,64) else
          (if i < 141 then (104,115) else
           (105,77))))))) else
     (if i < 166 then (if i < 154 then (if i < 148 then (if i < 145 then (if i < 143 then (105,101) else
          (if i < 144 then (106,107) else
           (106,124))) else
         (if i < 146 then (107,53) else
          (if i < 147 then (107,125) else
           (108,77)))) else
        (if i < 151 then (if i < 149 then (108,98) else
          (if i < 150 then (109,35) else
           (109,41))) else
         (if i < 152 then (110,36) else
          (if i < 153 then (110,127) else
           (111,69))))) else
       (if i < 160 then (if i < 157 then (if i < 155 then (111,98) else
          (if i < 156 then (112,75) else
           (112,116))) else
         (if i < 158 then (113,44) else
          (if i < 159 then (113,101) else
           (114,64)))) else
        (if i < 163 then (if i < 161 then (115,55) else
          (if i < 162 then (115,113) else
           (116,43))) else
         (if i < 164 then (116,47) else
          (if i < 165 then (117,81) else
           (117,120)))))) else
      (if i < 178 then (if i < 172 then (if i < 169 then (if i < 167 then (118,89) else
          (if i < 168 then (118,109) else
           (119,38))) else
         (if i < 170 then (119,75) else
          (if i < 171 then (120,42) else
           (120,94)))) else
        (if i < 175 then (if i < 173 then (121,67) else
          (if i < 174 then (121,119) else
           (122,78))) else
         (if i < 176 then (122,89) else
          (if i < 177 then (123,74) else
           (123,110))))) else
       (if i < 184 then (if i < 181 then (if i < 179 then (124,53) else
          (if i < 180 then (124,109) else
           (125,52))) else
         (if i < 182 then (125,72) else
          (if i < 183 then (126,60) else
           (126,96)))) else
        (if i < 187 then (if i < 185 then (127,49) else
          (if i < 186 then (127,103) else
           (128,91))) else
         (if i < 188 then (128,96) else
          (if i < 189 then (129,66) else
           (129,76)))))))))
def core : List Pt := (List.range 190).map ptAt
theorem core_size : core.length = 190 := by simp [core]
theorem core_mem {i : Nat} (h : i < 190) : ptAt i ∈ core :=
  List.mem_map.mpr ⟨i, List.mem_range.mpr h, rfl⟩

def air : List Pt :=
  [(0,83),(2,152),(3,100),(4,45),(6,13),(7,2),(9,9),(13,153),(45,155),(59,3),(76,0),(83,159),(100,156),(114,4),(146,6),(150,150),(152,157),(153,146),(155,114),(156,59),(157,7),(159,76)]
def Good (n : Nat) (extra : List Pt) : Prop :=
  (extra ++ core).Nodup ∧ Clear (extra ++ core) ∧ Fits n (extra ++ core)

def cap (n : Nat) : Nat :=
  if n ≤ 120 then 0 else
  if n ≤ 123 then 1 else
  if n ≤ 125 then 2 else
  if n ≤ 126 then 4 else
  if n ≤ 127 then 6 else
  if n ≤ 129 then 7 else
  9
def Covered (p : Pt) : Prop := p ∈ air ∨ p ∈ core ∨
  ∃ a ∈ core, ∃ b ∈ core, a ≠ b ∧ col p a b = true

def siteOK (p : Pt) (code : Nat) : Bool :=
  if code = 65535 then decide (p ∈ air) else
  let i := code / 256
  let j := code % 256
  if i < 190 ∧ j < 190 then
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
  | [] => y == 160
  | c :: cs => siteOK (x,y) c && rowOK x (y+1) cs

theorem row_sound (x y : Nat) (xs : List Nat) (h : rowOK x y xs = true)
    (j : Nat) (low : y ≤ j) (hi : j < 160) : Covered (x,j) := by
  induction xs generalizing y with
  | nil =>
    have hy : y = 160 := by simpa [rowOK] using h
    omega
  | cons c cs ih =>
    rw [rowOK, Bool.and_eq_true] at h
    by_cases e : y = j
    · subst j; exact site_sound _ c h.1
    · exact ih (y+1) h.2 (by omega)

def boardOK (x : Nat) : List (List Nat) → Bool
  | [] => x == 160
  | l :: ls => rowOK x 0 l && boardOK (x+1) ls

theorem board_sound (x : Nat) (xs : List (List Nat)) (h : boardOK x xs = true)
    (i j : Nat) (lo : x ≤ i) (hi : i < 160) (hj : j < 160) : Covered (i,j) := by
  induction xs generalizing x with
  | nil =>
    have hx : x = 160 := by simpa [boardOK] using h
    omega
  | cons l ls ih =>
    rw [boardOK, Bool.and_eq_true] at h
    by_cases e : x = i
    · subst i; exact row_sound x 0 l h.1 j (Nat.zero_le _) hj
    · exact ih (x+1) h.2 (by omega)


end SeedU
