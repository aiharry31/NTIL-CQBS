import Std
/- Exact n=100 finite certificate, evaluated in the Lean kernel. -/
namespace GridCost
set_option maxRecDepth 8192
set_option maxHeartbeats 12000000
def f (x : Nat) : Nat := (if x < 50 then (if x < 25 then (if x < 12 then (if x < 6 then (if x < 3 then (if x < 1 then 1042717096 else (if x < 2 then 977531195 else 915776132)) else (if x < 4 then 857451905 else (if x < 5 then 802558515 else 751095962))) else (if x < 9 then (if x < 7 then 703064246 else (if x < 8 then 658463366 else 617293324)) else (if x < 10 then 579554118 else (if x < 11 then 545245750 else 514301507)))) else (if x < 18 then (if x < 15 then (if x < 13 then 485329996 else (if x < 14 then 458010369 else 432342626)) else (if x < 16 then 408326768 else (if x < 17 then 384997077 else 362353554))) else (if x < 21 then (if x < 19 then 340396198 else (if x < 20 then 319125010 else 298539988)) else (if x < 23 then (if x < 22 then 278641134 else 259428448) else (if x < 24 then 240901929 else 223061577))))) else (if x < 37 then (if x < 31 then (if x < 28 then (if x < 26 then 205907393 else (if x < 27 then 189439376 else 173657526)) else (if x < 29 then 158561844 else (if x < 30 then 144152329 else 130428982))) else (if x < 34 then (if x < 32 then 117391802 else (if x < 33 then 105040789 else 93375943)) else (if x < 35 then 82397265 else (if x < 36 then 72104755 else 62498412)))) else (if x < 43 then (if x < 40 then (if x < 38 then 53578236 else (if x < 39 then 45344227 else 37796386)) else (if x < 41 then 30934712 else (if x < 42 then 24759206 else 19269867))) else (if x < 46 then (if x < 44 then 14466695 else (if x < 45 then 10349691 else 6918854)) else (if x < 48 then (if x < 47 then 4174185 else 2115683) else (if x < 49 then 743348 else 57181)))))) else (if x < 75 then (if x < 62 then (if x < 56 then (if x < 53 then (if x < 51 then 57181 else (if x < 52 then 743348 else 2115683)) else (if x < 54 then 4174185 else (if x < 55 then 6918854 else 10349691))) else (if x < 59 then (if x < 57 then 14466695 else (if x < 58 then 19269867 else 24759206)) else (if x < 60 then 30934712 else (if x < 61 then 37796386 else 45344227)))) else (if x < 68 then (if x < 65 then (if x < 63 then 53578236 else (if x < 64 then 62498412 else 72104755)) else (if x < 66 then 82397265 else (if x < 67 then 93375943 else 105040789))) else (if x < 71 then (if x < 69 then 117391802 else (if x < 70 then 130428982 else 144152329)) else (if x < 73 then (if x < 72 then 158561844 else 173657526) else (if x < 74 then 189439376 else 205907393))))) else (if x < 87 then (if x < 81 then (if x < 78 then (if x < 76 then 223061577 else (if x < 77 then 240901929 else 259428448)) else (if x < 79 then 278641134 else (if x < 80 then 298539988 else 319125010))) else (if x < 84 then (if x < 82 then 340396198 else (if x < 83 then 362353554 else 384997077)) else (if x < 85 then 408326768 else (if x < 86 then 432342626 else 458010369)))) else (if x < 93 then (if x < 90 then (if x < 88 then 485329996 else (if x < 89 then 514301507 else 545245750)) else (if x < 91 then 579554118 else (if x < 92 then 617293324 else 658463366))) else (if x < 96 then (if x < 94 then 703064246 else (if x < 95 then 751095962 else 802558515)) else (if x < 98 then (if x < 97 then 857451905 else 915776132) else (if x < 99 then 977531195 else 1042717096)))))))
def g (x : Nat) : Nat := (if x < 99 then (if x < 49 then (if x < 24 then (if x < 12 then (if x < 6 then (if x < 3 then (if x < 1 then 0 else (if x < 2 then 0 else 0)) else (if x < 4 then 0 else (if x < 5 then 0 else 0))) else (if x < 9 then (if x < 7 then 0 else (if x < 8 then 0 else 0)) else (if x < 10 then 0 else (if x < 11 then 0 else 0)))) else (if x < 18 then (if x < 15 then (if x < 13 then 0 else (if x < 14 then 0 else 0)) else (if x < 16 then 0 else (if x < 17 then 0 else 0))) else (if x < 21 then (if x < 19 then 0 else (if x < 20 then 0 else 0)) else (if x < 22 then 0 else (if x < 23 then 0 else 0))))) else (if x < 36 then (if x < 30 then (if x < 27 then (if x < 25 then 14279270 else (if x < 26 then 28145569 else 41598897)) else (if x < 28 then 54639254 else (if x < 29 then 68043343 else 81709510))) else (if x < 33 then (if x < 31 then 95490038 else (if x < 32 then 109499288 else 123622900)) else (if x < 34 then 137975234 else (if x < 35 then 152441930 else 167137348)))) else (if x < 42 then (if x < 39 then (if x < 37 then 181947127 else (if x < 38 then 196985629 else 212138491)) else (if x < 40 then 227520077 else (if x < 41 then 243016023 else 258740692))) else (if x < 45 then (if x < 43 then 274579722 else (if x < 44 then 290647475 else 306829589)) else (if x < 47 then (if x < 46 then 323240425 else 339765623) else (if x < 48 then 356519543 else 373387824)))))) else (if x < 74 then (if x < 61 then (if x < 55 then (if x < 52 then (if x < 50 then 390484828 else (if x < 51 then 407410290 else 424164210)) else (if x < 53 then 440346324 else (if x < 54 then 456356896 else 471910023))) else (if x < 58 then (if x < 56 then 487291608 else (if x < 57 then 502101388 else 516739625)) else (if x < 59 then 530920417 else (if x < 60 then 544929668 else 558367112)))) else (if x < 67 then (if x < 64 then (if x < 62 then 571633015 else (if x < 63 then 584441472 else 597078388)) else (if x < 65 then 609143498 else (if x < 66 then 621037066 else 632473189))) else (if x < 70 then (if x < 68 then 643737770 else (if x < 69 then 654430545 else 664951778)) else (if x < 72 then (if x < 71 then 675015566 else 684907812) else (if x < 73 then 694228252 else 703377151))))) else (if x < 86 then (if x < 80 then (if x < 77 then (if x < 75 then 712068604 else (if x < 76 then 720588516 else 728536621)) else (if x < 78 then 736313185 else (if x < 79 then 743632303 else 750779880))) else (if x < 83 then (if x < 81 then 757355651 else (if x < 82 then 763759880 else 769706663)) else (if x < 84 then 775481906 else (if x < 85 then 780685341 else 785717236)))) else (if x < 92 then (if x < 89 then (if x < 87 then 790291685 else (if x < 88 then 794694592 else 798525693)) else (if x < 90 then 802185252 else (if x < 91 then 805387367 else 808417939))) else (if x < 95 then (if x < 93 then 810876706 else (if x < 94 then 813163930 else 814993710)) else (if x < 97 then (if x < 96 then 816594767 else 817814620) else (if x < 98 then 818847048 else 819466505))))))) else (if x < 149 then (if x < 124 then (if x < 111 then (if x < 105 then (if x < 102 then (if x < 100 then 819672990 else (if x < 101 then 819466505 else 818847048)) else (if x < 103 then 817814620 else (if x < 104 then 816594767 else 814993710))) else (if x < 108 then (if x < 106 then 813163930 else (if x < 107 then 810876706 else 808417939)) else (if x < 109 then 805387367 else (if x < 110 then 802185252 else 798525693)))) else (if x < 117 then (if x < 114 then (if x < 112 then 794694592 else (if x < 113 then 790291685 else 785717236)) else (if x < 115 then 780685341 else (if x < 116 then 775481906 else 769706663))) else (if x < 120 then (if x < 118 then 763759880 else (if x < 119 then 757355651 else 750779880)) else (if x < 122 then (if x < 121 then 743632303 else 736313185) else (if x < 123 then 728536621 else 720588516))))) else (if x < 136 then (if x < 130 then (if x < 127 then (if x < 125 then 712068604 else (if x < 126 then 703377151 else 694228252)) else (if x < 128 then 684907812 else (if x < 129 then 675015566 else 664951778))) else (if x < 133 then (if x < 131 then 654430545 else (if x < 132 then 643737770 else 632473189)) else (if x < 134 then 621037066 else (if x < 135 then 609143498 else 597078388)))) else (if x < 142 then (if x < 139 then (if x < 137 then 584441472 else (if x < 138 then 571633015 else 558367112)) else (if x < 140 then 544929668 else (if x < 141 then 530920417 else 516739625))) else (if x < 145 then (if x < 143 then 502101388 else (if x < 144 then 487291608 else 471910023)) else (if x < 147 then (if x < 146 then 456356896 else 440346324) else (if x < 148 then 424164210 else 407410290)))))) else (if x < 174 then (if x < 161 then (if x < 155 then (if x < 152 then (if x < 150 then 390484828 else (if x < 151 then 373387824 else 356519543)) else (if x < 153 then 339765623 else (if x < 154 then 323240425 else 306829589))) else (if x < 158 then (if x < 156 then 290647475 else (if x < 157 then 274579722 else 258740692)) else (if x < 159 then 243016023 else (if x < 160 then 227520077 else 212138491)))) else (if x < 167 then (if x < 164 then (if x < 162 then 196985629 else (if x < 163 then 181947127 else 167137348)) else (if x < 165 then 152441930 else (if x < 166 then 137975234 else 123622900))) else (if x < 170 then (if x < 168 then 109499288 else (if x < 169 then 95490038 else 81709510)) else (if x < 172 then (if x < 171 then 68043343 else 54639254) else (if x < 173 then 41598897 else 28145569))))) else (if x < 186 then (if x < 180 then (if x < 177 then (if x < 175 then 14279270 else (if x < 176 then 0 else 0)) else (if x < 178 then 0 else (if x < 179 then 0 else 0))) else (if x < 183 then (if x < 181 then 0 else (if x < 182 then 0 else 0)) else (if x < 184 then 0 else (if x < 185 then 0 else 0)))) else (if x < 192 then (if x < 189 then (if x < 187 then 0 else (if x < 188 then 0 else 0)) else (if x < 190 then 0 else (if x < 191 then 0 else 0))) else (if x < 195 then (if x < 193 then 0 else (if x < 194 then 0 else 0)) else (if x < 197 then (if x < 196 then 0 else 0) else (if x < 198 then 0 else 0))))))))
def D : Nat := 1000000000
def debt : Nat := 1638564510
def ceiling : Nat := 431320586272
def initial : Nat → (Nat → Bool) → Bool
  | 0, _ => true
  | k+1, P => initial k P && P k

theorem every {k : Nat} {P : Nat → Bool} (all : initial k P = true)
    (i : Nat) (hi : i < k) : P i = true := by
  induction k with
  | zero => omega
  | succ k h =>
    simp only [initial, Bool.and_eq_true] at all
    by_cases e : i = k
    · exact e ▸ all.2
    · exact h all.1 (by omega)

def cell (i j : Nat) : Bool :=
  let a := f i + f j
  let b := g (i + j) + g (i + 99 - j)
  decide (debt ≤ a + b) && decide (D + debt ≤ a + 2*b)
def row (i : Nat) : Bool := initial 100 (cell i)

theorem test_0 : row 0 = true := by decide +kernel
theorem test_1 : row 1 = true := by decide +kernel
theorem test_2 : row 2 = true := by decide +kernel
theorem test_3 : row 3 = true := by decide +kernel
theorem test_4 : row 4 = true := by decide +kernel
theorem test_5 : row 5 = true := by decide +kernel
theorem test_6 : row 6 = true := by decide +kernel
theorem test_7 : row 7 = true := by decide +kernel
theorem test_8 : row 8 = true := by decide +kernel
theorem test_9 : row 9 = true := by decide +kernel
theorem test_10 : row 10 = true := by decide +kernel
theorem test_11 : row 11 = true := by decide +kernel
theorem test_12 : row 12 = true := by decide +kernel
theorem test_13 : row 13 = true := by decide +kernel
theorem test_14 : row 14 = true := by decide +kernel
theorem test_15 : row 15 = true := by decide +kernel
theorem test_16 : row 16 = true := by decide +kernel
theorem test_17 : row 17 = true := by decide +kernel
theorem test_18 : row 18 = true := by decide +kernel
theorem test_19 : row 19 = true := by decide +kernel
theorem test_20 : row 20 = true := by decide +kernel
theorem test_21 : row 21 = true := by decide +kernel
theorem test_22 : row 22 = true := by decide +kernel
theorem test_23 : row 23 = true := by decide +kernel
theorem test_24 : row 24 = true := by decide +kernel
theorem test_25 : row 25 = true := by decide +kernel
theorem test_26 : row 26 = true := by decide +kernel
theorem test_27 : row 27 = true := by decide +kernel
theorem test_28 : row 28 = true := by decide +kernel
theorem test_29 : row 29 = true := by decide +kernel
theorem test_30 : row 30 = true := by decide +kernel
theorem test_31 : row 31 = true := by decide +kernel
theorem test_32 : row 32 = true := by decide +kernel
theorem test_33 : row 33 = true := by decide +kernel
theorem test_34 : row 34 = true := by decide +kernel
theorem test_35 : row 35 = true := by decide +kernel
theorem test_36 : row 36 = true := by decide +kernel
theorem test_37 : row 37 = true := by decide +kernel
theorem test_38 : row 38 = true := by decide +kernel
theorem test_39 : row 39 = true := by decide +kernel
theorem test_40 : row 40 = true := by decide +kernel
theorem test_41 : row 41 = true := by decide +kernel
theorem test_42 : row 42 = true := by decide +kernel
theorem test_43 : row 43 = true := by decide +kernel
theorem test_44 : row 44 = true := by decide +kernel
theorem test_45 : row 45 = true := by decide +kernel
theorem test_46 : row 46 = true := by decide +kernel
theorem test_47 : row 47 = true := by decide +kernel
theorem test_48 : row 48 = true := by decide +kernel
theorem test_49 : row 49 = true := by decide +kernel
theorem test_50 : row 50 = true := by decide +kernel
theorem test_51 : row 51 = true := by decide +kernel
theorem test_52 : row 52 = true := by decide +kernel
theorem test_53 : row 53 = true := by decide +kernel
theorem test_54 : row 54 = true := by decide +kernel
theorem test_55 : row 55 = true := by decide +kernel
theorem test_56 : row 56 = true := by decide +kernel
theorem test_57 : row 57 = true := by decide +kernel
theorem test_58 : row 58 = true := by decide +kernel
theorem test_59 : row 59 = true := by decide +kernel
theorem test_60 : row 60 = true := by decide +kernel
theorem test_61 : row 61 = true := by decide +kernel
theorem test_62 : row 62 = true := by decide +kernel
theorem test_63 : row 63 = true := by decide +kernel
theorem test_64 : row 64 = true := by decide +kernel
theorem test_65 : row 65 = true := by decide +kernel
theorem test_66 : row 66 = true := by decide +kernel
theorem test_67 : row 67 = true := by decide +kernel
theorem test_68 : row 68 = true := by decide +kernel
theorem test_69 : row 69 = true := by decide +kernel
theorem test_70 : row 70 = true := by decide +kernel
theorem test_71 : row 71 = true := by decide +kernel
theorem test_72 : row 72 = true := by decide +kernel
theorem test_73 : row 73 = true := by decide +kernel
theorem test_74 : row 74 = true := by decide +kernel
theorem test_75 : row 75 = true := by decide +kernel
theorem test_76 : row 76 = true := by decide +kernel
theorem test_77 : row 77 = true := by decide +kernel
theorem test_78 : row 78 = true := by decide +kernel
theorem test_79 : row 79 = true := by decide +kernel
theorem test_80 : row 80 = true := by decide +kernel
theorem test_81 : row 81 = true := by decide +kernel
theorem test_82 : row 82 = true := by decide +kernel
theorem test_83 : row 83 = true := by decide +kernel
theorem test_84 : row 84 = true := by decide +kernel
theorem test_85 : row 85 = true := by decide +kernel
theorem test_86 : row 86 = true := by decide +kernel
theorem test_87 : row 87 = true := by decide +kernel
theorem test_88 : row 88 = true := by decide +kernel
theorem test_89 : row 89 = true := by decide +kernel
theorem test_90 : row 90 = true := by decide +kernel
theorem test_91 : row 91 = true := by decide +kernel
theorem test_92 : row 92 = true := by decide +kernel
theorem test_93 : row 93 = true := by decide +kernel
theorem test_94 : row 94 = true := by decide +kernel
theorem test_95 : row 95 = true := by decide +kernel
theorem test_96 : row 96 = true := by decide +kernel
theorem test_97 : row 97 = true := by decide +kernel
theorem test_98 : row 98 = true := by decide +kernel
theorem test_99 : row 99 = true := by decide +kernel
theorem covered : initial 100 row = true := by
  simp only [initial, test_0, test_1, test_2, test_3, test_4, test_5, test_6, test_7, test_8, test_9, test_10, test_11, test_12, test_13, test_14, test_15, test_16, test_17, test_18, test_19, test_20, test_21, test_22, test_23, test_24, test_25, test_26, test_27, test_28, test_29, test_30, test_31, test_32, test_33, test_34, test_35, test_36, test_37, test_38, test_39, test_40, test_41, test_42, test_43, test_44, test_45, test_46, test_47, test_48, test_49, test_50, test_51, test_52, test_53, test_54, test_55, test_56, test_57, test_58, test_59, test_60, test_61, test_62, test_63, test_64, test_65, test_66, test_67, test_68, test_69, test_70, test_71, test_72, test_73, test_74, test_75, test_76, test_77, test_78, test_79, test_80, test_81, test_82, test_83, test_84, test_85, test_86, test_87, test_88, test_89, test_90, test_91, test_92, test_93, test_94, test_95, test_96, test_97, test_98, test_99, Bool.and_self]
theorem cell_ineq (i j : Nat) (hi : i < 100) (hj : j < 100) :
    debt ≤ f i + f j + (g (i+j) + g (i+99-j)) ∧
    D + debt ≤ f i + f j + 2*(g (i+j) + g (i+99-j)) := by
  have h : initial 100 (cell i) = true := every covered i hi
  have q := every h j hj
  simpa [cell] using q

#print axioms cell_ineq
end GridCost
