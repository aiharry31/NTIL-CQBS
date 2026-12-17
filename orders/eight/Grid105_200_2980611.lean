/- 105_200_2980611.txt SHA256 d636329584c57dfb5f9985ed28559ca7649b92e21c680c84c8b1ff43dffdfc5d -/
import Std
set_option maxHeartbeats 10000000
set_option maxRecDepth 10000
abbrev Pt := Nat × Nat
def col (a b c : Pt) : Bool :=
  a.1 * b.2 + b.1 * c.2 + c.1 * a.2 == a.2 * b.1 + b.2 * c.1 + c.2 * a.1
def pairsOK (a : Pt) : List Pt → Bool
  | [] => true
  | b :: bs => bs.all (fun c => !(col a b c)) && pairsOK a bs
def triplesOK : List Pt → Bool
  | [] => true
  | a :: rest => pairsOK a rest && triplesOK rest
def inside (p : Pt) := p.1 < 105 && p.2 < 105
def pts199 : List Pt := [(104,61)]
def pts198 : List Pt := (104,50) :: pts199
def pts197 : List Pt := (103,64) :: pts198
def pts196 : List Pt := (103,42) :: pts197
def pts195 : List Pt := (102,81) :: pts196
def pts194 : List Pt := (102,30) :: pts195
def pts193 : List Pt := (101,71) :: pts194
def pts192 : List Pt := (101,29) :: pts193
def pts191 : List Pt := (100,41) :: pts192
def pts190 : List Pt := (100,17) :: pts191
def pts189 : List Pt := (99,91) :: pts190
def pts188 : List Pt := (99,80) :: pts189
def pts187 : List Pt := (98,25) :: pts188
def pts186 : List Pt := (98,22) :: pts187
def pts185 : List Pt := (97,53) :: pts186
def pts184 : List Pt := (97,16) :: pts185
def pts183 : List Pt := (96,94) :: pts184
def pts182 : List Pt := (96,31) :: pts183
def pts181 : List Pt := (95,60) :: pts182
def pts180 : List Pt := (95,42) :: pts181
def pts179 : List Pt := (94,88) :: pts180
def pts178 : List Pt := (94,8) :: pts179
def pts177 : List Pt := (93,53) :: pts178
def pts176 : List Pt := (93,38) :: pts177
def pts175 : List Pt := (92,48) :: pts176
def pts174 : List Pt := (92,26) :: pts175
def pts173 : List Pt := (91,61) :: pts174
def pts172 : List Pt := (91,5) :: pts173
def pts171 : List Pt := (90,83) :: pts172
def pts170 : List Pt := (90,78) :: pts171
def pts169 : List Pt := (89,71) :: pts170
def pts168 : List Pt := (89,67) :: pts169
def pts167 : List Pt := (88,97) :: pts168
def pts166 : List Pt := (88,10) :: pts167
def pts165 : List Pt := (87,100) :: pts166
def pts164 : List Pt := (87,31) :: pts165
def pts163 : List Pt := (86,39) :: pts164
def pts162 : List Pt := (86,20) :: pts163
def pts161 : List Pt := (85,46) :: pts162
def pts160 : List Pt := (85,32) :: pts161
def pts159 : List Pt := (84,86) :: pts160
def pts158 : List Pt := (84,52) :: pts159
def pts157 : List Pt := (83,80) :: pts158
def pts156 : List Pt := (83,14) :: pts157
def pts155 : List Pt := (82,98) :: pts156
def pts154 : List Pt := (82,70) :: pts155
def pts153 : List Pt := (81,47) :: pts154
def pts152 : List Pt := (81,2) :: pts153
def pts151 : List Pt := (80,21) :: pts152
def pts150 : List Pt := (80,5) :: pts151
def pts149 : List Pt := (79,98) :: pts150
def pts148 : List Pt := (79,36) :: pts149
def pts147 : List Pt := (78,92) :: pts148
def pts146 : List Pt := (78,14) :: pts147
def pts145 : List Pt := (77,74) :: pts146
def pts144 : List Pt := (77,72) :: pts145
def pts143 : List Pt := (76,69) :: pts144
def pts142 : List Pt := (76,65) :: pts143
def pts141 : List Pt := (75,101) :: pts142
def pts140 : List Pt := (75,47) :: pts141
def pts139 : List Pt := (74,102) :: pts140
def pts138 : List Pt := (74,27) :: pts139
def pts137 : List Pt := (73,96) :: pts138
def pts136 : List Pt := (73,87) :: pts137
def pts135 : List Pt := (72,85) :: pts136
def pts134 : List Pt := (72,27) :: pts135
def pts133 : List Pt := (71,15) :: pts134
def pts132 : List Pt := (71,3) :: pts133
def pts131 : List Pt := (70,54) :: pts132
def pts130 : List Pt := (70,22) :: pts131
def pts129 : List Pt := (69,44) :: pts130
def pts128 : List Pt := (69,28) :: pts129
def pts127 : List Pt := (68,79) :: pts128
def pts126 : List Pt := (67,66) :: pts127
def pts125 : List Pt := (67,15) :: pts126
def pts124 : List Pt := (66,93) :: pts125
def pts123 : List Pt := (66,37) :: pts124
def pts122 : List Pt := (65,86) :: pts123
def pts121 : List Pt := (65,28) :: pts122
def pts120 : List Pt := (64,1) :: pts121
def pts119 : List Pt := (63,100) :: pts120
def pts118 : List Pt := (63,58) :: pts119
def pts117 : List Pt := (62,103) :: pts118
def pts116 : List Pt := (62,95) :: pts117
def pts115 : List Pt := (61,13) :: pts116
def pts114 : List Pt := (61,0) :: pts115
def pts113 : List Pt := (60,69) :: pts114
def pts112 : List Pt := (60,9) :: pts113
def pts111 : List Pt := (59,49) :: pts112
def pts110 : List Pt := (58,85) :: pts111
def pts109 : List Pt := (58,41) :: pts110
def pts108 : List Pt := (57,81) :: pts109
def pts107 : List Pt := (57,75) :: pts108
def pts106 : List Pt := (56,92) :: pts107
def pts105 : List Pt := (55,59) :: pts106
def pts104 : List Pt := (54,104) :: pts105
def pts103 : List Pt := (54,34) :: pts104
def pts102 : List Pt := (53,11) :: pts103
def pts101 : List Pt := (53,7) :: pts102
def pts100 : List Pt := (52,84) :: pts101
def pts99 : List Pt := (52,20) :: pts100
def pts98 : List Pt := (51,97) :: pts99
def pts97 : List Pt := (51,93) :: pts98
def pts96 : List Pt := (50,70) :: pts97
def pts95 : List Pt := (50,0) :: pts96
def pts94 : List Pt := (49,45) :: pts95
def pts93 : List Pt := (48,12) :: pts94
def pts92 : List Pt := (47,29) :: pts93
def pts91 : List Pt := (47,23) :: pts92
def pts90 : List Pt := (46,63) :: pts91
def pts89 : List Pt := (46,19) :: pts90
def pts88 : List Pt := (45,55) :: pts89
def pts87 : List Pt := (44,95) :: pts88
def pts86 : List Pt := (44,35) :: pts87
def pts85 : List Pt := (43,104) :: pts86
def pts84 : List Pt := (43,91) :: pts85
def pts83 : List Pt := (42,9) :: pts84
def pts82 : List Pt := (42,1) :: pts83
def pts81 : List Pt := (41,46) :: pts82
def pts80 : List Pt := (41,4) :: pts81
def pts79 : List Pt := (40,103) :: pts80
def pts78 : List Pt := (39,76) :: pts79
def pts77 : List Pt := (39,18) :: pts78
def pts76 : List Pt := (38,67) :: pts77
def pts75 : List Pt := (38,11) :: pts76
def pts74 : List Pt := (37,89) :: pts75
def pts73 : List Pt := (37,38) :: pts74
def pts72 : List Pt := (36,25) :: pts73
def pts71 : List Pt := (35,76) :: pts72
def pts70 : List Pt := (35,60) :: pts71
def pts69 : List Pt := (34,82) :: pts70
def pts68 : List Pt := (34,50) :: pts69
def pts67 : List Pt := (33,101) :: pts68
def pts66 : List Pt := (33,89) :: pts67
def pts65 : List Pt := (32,77) :: pts66
def pts64 : List Pt := (32,19) :: pts65
def pts63 : List Pt := (31,17) :: pts64
def pts62 : List Pt := (31,8) :: pts63
def pts61 : List Pt := (30,77) :: pts62
def pts60 : List Pt := (30,2) :: pts61
def pts59 : List Pt := (29,57) :: pts60
def pts58 : List Pt := (29,3) :: pts59
def pts57 : List Pt := (28,39) :: pts58
def pts56 : List Pt := (28,35) :: pts57
def pts55 : List Pt := (27,32) :: pts56
def pts54 : List Pt := (27,30) :: pts55
def pts53 : List Pt := (26,90) :: pts54
def pts52 : List Pt := (26,12) :: pts53
def pts51 : List Pt := (25,68) :: pts52
def pts50 : List Pt := (25,6) :: pts51
def pts49 : List Pt := (24,99) :: pts50
def pts48 : List Pt := (24,83) :: pts49
def pts47 : List Pt := (23,102) :: pts48
def pts46 : List Pt := (23,57) :: pts47
def pts45 : List Pt := (22,34) :: pts46
def pts44 : List Pt := (22,6) :: pts45
def pts43 : List Pt := (21,90) :: pts44
def pts42 : List Pt := (21,24) :: pts43
def pts41 : List Pt := (20,52) :: pts42
def pts40 : List Pt := (20,18) :: pts41
def pts39 : List Pt := (19,72) :: pts40
def pts38 : List Pt := (19,58) :: pts39
def pts37 : List Pt := (18,84) :: pts38
def pts36 : List Pt := (18,65) :: pts37
def pts35 : List Pt := (17,73) :: pts36
def pts34 : List Pt := (17,4) :: pts35
def pts33 : List Pt := (16,94) :: pts34
def pts32 : List Pt := (16,7) :: pts33
def pts31 : List Pt := (15,37) :: pts32
def pts30 : List Pt := (15,33) :: pts31
def pts29 : List Pt := (14,26) :: pts30
def pts28 : List Pt := (14,21) :: pts29
def pts27 : List Pt := (13,99) :: pts28
def pts26 : List Pt := (13,43) :: pts27
def pts25 : List Pt := (12,78) :: pts26
def pts24 : List Pt := (12,56) :: pts25
def pts23 : List Pt := (11,66) :: pts24
def pts22 : List Pt := (11,51) :: pts23
def pts21 : List Pt := (10,96) :: pts22
def pts20 : List Pt := (10,16) :: pts21
def pts19 : List Pt := (9,62) :: pts20
def pts18 : List Pt := (9,44) :: pts19
def pts17 : List Pt := (8,73) :: pts18
def pts16 : List Pt := (8,10) :: pts17
def pts15 : List Pt := (7,88) :: pts16
def pts14 : List Pt := (7,51) :: pts15
def pts13 : List Pt := (6,82) :: pts14
def pts12 : List Pt := (6,79) :: pts13
def pts11 : List Pt := (5,24) :: pts12
def pts10 : List Pt := (5,13) :: pts11
def pts9 : List Pt := (4,87) :: pts10
def pts8 : List Pt := (4,63) :: pts9
def pts7 : List Pt := (3,75) :: pts8
def pts6 : List Pt := (3,33) :: pts7
def pts5 : List Pt := (2,74) :: pts6
def pts4 : List Pt := (2,23) :: pts5
def pts3 : List Pt := (1,62) :: pts4
def pts2 : List Pt := (1,40) :: pts3
def pts1 : List Pt := (0,54) :: pts2
def pts0 : List Pt := (0,43) :: pts1
def dataPts : List Pt := pts0

theorem pairsSound (a : Pt) (l : List Pt) (h : pairsOK a l = true) :
    l.Pairwise (fun b c => col a b c = false) := by
  induction l with
  | nil => exact List.Pairwise.nil
  | cons b bs ih =>
    simp only [pairsOK, Bool.and_eq_true] at h
    exact List.pairwise_cons.mpr ⟨fun c hc => by
      simpa using List.all_eq_true.mp h.1 c hc, ih h.2⟩

theorem checkSound (l : List Pt) (h : triplesOK l = true)
    (i j k : Nat) (hi : i < l.length) (hj : j < l.length) (hk : k < l.length)
    (hij : i < j) (hjk : j < k) : col l[i] l[j] l[k] = false := by
  induction l generalizing i j k with
  | nil => simp at hi
  | cons a l ih =>
    simp only [triplesOK, Bool.and_eq_true] at h
    simp only [List.length_cons] at hi hj hk
    cases j with
    | zero => omega
    | succ j =>
      cases k with
      | zero => omega
      | succ k =>
        cases i with
        | zero =>
          exact List.pairwise_iff_getElem.mp (pairsSound a l h.1) j k (by omega) (by omega) (by omega)
        | succ i =>
          exact ih h.2 i j k (by omega) (by omega) (by omega) (by omega) (by omega)

theorem hcount : dataPts.length = 200 := by decide +kernel
theorem hgrid : dataPts.all inside = true := by decide +kernel
theorem hdistinct : dataPts.Nodup := by decide +kernel
theorem last : triplesOK pts198 = true := by decide +kernel
theorem h197 : pairsOK (103,64) pts198 = true := by decide +kernel
theorem h196 : pairsOK (103,42) pts197 = true := by decide +kernel
theorem h195 : pairsOK (102,81) pts196 = true := by decide +kernel
theorem h194 : pairsOK (102,30) pts195 = true := by decide +kernel
theorem h193 : pairsOK (101,71) pts194 = true := by decide +kernel
theorem h192 : pairsOK (101,29) pts193 = true := by decide +kernel
theorem h191 : pairsOK (100,41) pts192 = true := by decide +kernel
theorem h190 : pairsOK (100,17) pts191 = true := by decide +kernel
theorem h189 : pairsOK (99,91) pts190 = true := by decide +kernel
theorem h188 : pairsOK (99,80) pts189 = true := by decide +kernel
theorem h187 : pairsOK (98,25) pts188 = true := by decide +kernel
theorem h186 : pairsOK (98,22) pts187 = true := by decide +kernel
theorem h185 : pairsOK (97,53) pts186 = true := by decide +kernel
theorem h184 : pairsOK (97,16) pts185 = true := by decide +kernel
theorem h183 : pairsOK (96,94) pts184 = true := by decide +kernel
theorem h182 : pairsOK (96,31) pts183 = true := by decide +kernel
theorem h181 : pairsOK (95,60) pts182 = true := by decide +kernel
theorem h180 : pairsOK (95,42) pts181 = true := by decide +kernel
theorem h179 : pairsOK (94,88) pts180 = true := by decide +kernel
theorem h178 : pairsOK (94,8) pts179 = true := by decide +kernel
theorem h177 : pairsOK (93,53) pts178 = true := by decide +kernel
theorem h176 : pairsOK (93,38) pts177 = true := by decide +kernel
theorem h175 : pairsOK (92,48) pts176 = true := by decide +kernel
theorem h174 : pairsOK (92,26) pts175 = true := by decide +kernel
theorem h173 : pairsOK (91,61) pts174 = true := by decide +kernel
theorem h172 : pairsOK (91,5) pts173 = true := by decide +kernel
theorem h171 : pairsOK (90,83) pts172 = true := by decide +kernel
theorem h170 : pairsOK (90,78) pts171 = true := by decide +kernel
theorem h169 : pairsOK (89,71) pts170 = true := by decide +kernel
theorem h168 : pairsOK (89,67) pts169 = true := by decide +kernel
theorem h167 : pairsOK (88,97) pts168 = true := by decide +kernel
theorem h166 : pairsOK (88,10) pts167 = true := by decide +kernel
theorem h165 : pairsOK (87,100) pts166 = true := by decide +kernel
theorem h164 : pairsOK (87,31) pts165 = true := by decide +kernel
theorem h163 : pairsOK (86,39) pts164 = true := by decide +kernel
theorem h162 : pairsOK (86,20) pts163 = true := by decide +kernel
theorem h161 : pairsOK (85,46) pts162 = true := by decide +kernel
theorem h160 : pairsOK (85,32) pts161 = true := by decide +kernel
theorem h159 : pairsOK (84,86) pts160 = true := by decide +kernel
theorem h158 : pairsOK (84,52) pts159 = true := by decide +kernel
theorem h157 : pairsOK (83,80) pts158 = true := by decide +kernel
theorem h156 : pairsOK (83,14) pts157 = true := by decide +kernel
theorem h155 : pairsOK (82,98) pts156 = true := by decide +kernel
theorem h154 : pairsOK (82,70) pts155 = true := by decide +kernel
theorem h153 : pairsOK (81,47) pts154 = true := by decide +kernel
theorem h152 : pairsOK (81,2) pts153 = true := by decide +kernel
theorem h151 : pairsOK (80,21) pts152 = true := by decide +kernel
theorem h150 : pairsOK (80,5) pts151 = true := by decide +kernel
theorem h149 : pairsOK (79,98) pts150 = true := by decide +kernel
theorem h148 : pairsOK (79,36) pts149 = true := by decide +kernel
theorem h147 : pairsOK (78,92) pts148 = true := by decide +kernel
theorem h146 : pairsOK (78,14) pts147 = true := by decide +kernel
theorem h145 : pairsOK (77,74) pts146 = true := by decide +kernel
theorem h144 : pairsOK (77,72) pts145 = true := by decide +kernel
theorem h143 : pairsOK (76,69) pts144 = true := by decide +kernel
theorem h142 : pairsOK (76,65) pts143 = true := by decide +kernel
theorem h141 : pairsOK (75,101) pts142 = true := by decide +kernel
theorem h140 : pairsOK (75,47) pts141 = true := by decide +kernel
theorem h139 : pairsOK (74,102) pts140 = true := by decide +kernel
theorem h138 : pairsOK (74,27) pts139 = true := by decide +kernel
theorem h137 : pairsOK (73,96) pts138 = true := by decide +kernel
theorem h136 : pairsOK (73,87) pts137 = true := by decide +kernel
theorem h135 : pairsOK (72,85) pts136 = true := by decide +kernel
theorem h134 : pairsOK (72,27) pts135 = true := by decide +kernel
theorem h133 : pairsOK (71,15) pts134 = true := by decide +kernel
theorem h132 : pairsOK (71,3) pts133 = true := by decide +kernel
theorem h131 : pairsOK (70,54) pts132 = true := by decide +kernel
theorem h130 : pairsOK (70,22) pts131 = true := by decide +kernel
theorem h129 : pairsOK (69,44) pts130 = true := by decide +kernel
theorem h128 : pairsOK (69,28) pts129 = true := by decide +kernel
theorem h127 : pairsOK (68,79) pts128 = true := by decide +kernel
theorem h126 : pairsOK (67,66) pts127 = true := by decide +kernel
theorem h125 : pairsOK (67,15) pts126 = true := by decide +kernel
theorem h124 : pairsOK (66,93) pts125 = true := by decide +kernel
theorem h123 : pairsOK (66,37) pts124 = true := by decide +kernel
theorem h122 : pairsOK (65,86) pts123 = true := by decide +kernel
theorem h121 : pairsOK (65,28) pts122 = true := by decide +kernel
theorem h120 : pairsOK (64,1) pts121 = true := by decide +kernel
theorem h119 : pairsOK (63,100) pts120 = true := by decide +kernel
theorem h118 : pairsOK (63,58) pts119 = true := by decide +kernel
theorem h117 : pairsOK (62,103) pts118 = true := by decide +kernel
theorem h116 : pairsOK (62,95) pts117 = true := by decide +kernel
theorem h115 : pairsOK (61,13) pts116 = true := by decide +kernel
theorem h114 : pairsOK (61,0) pts115 = true := by decide +kernel
theorem h113 : pairsOK (60,69) pts114 = true := by decide +kernel
theorem h112 : pairsOK (60,9) pts113 = true := by decide +kernel
theorem h111 : pairsOK (59,49) pts112 = true := by decide +kernel
theorem h110 : pairsOK (58,85) pts111 = true := by decide +kernel
theorem h109 : pairsOK (58,41) pts110 = true := by decide +kernel
theorem h108 : pairsOK (57,81) pts109 = true := by decide +kernel
theorem h107 : pairsOK (57,75) pts108 = true := by decide +kernel
theorem h106 : pairsOK (56,92) pts107 = true := by decide +kernel
theorem h105 : pairsOK (55,59) pts106 = true := by decide +kernel
theorem h104 : pairsOK (54,104) pts105 = true := by decide +kernel
theorem h103 : pairsOK (54,34) pts104 = true := by decide +kernel
theorem h102 : pairsOK (53,11) pts103 = true := by decide +kernel
theorem h101 : pairsOK (53,7) pts102 = true := by decide +kernel
theorem h100 : pairsOK (52,84) pts101 = true := by decide +kernel
theorem h99 : pairsOK (52,20) pts100 = true := by decide +kernel
theorem h98 : pairsOK (51,97) pts99 = true := by decide +kernel
theorem h97 : pairsOK (51,93) pts98 = true := by decide +kernel
theorem h96 : pairsOK (50,70) pts97 = true := by decide +kernel
theorem h95 : pairsOK (50,0) pts96 = true := by decide +kernel
theorem h94 : pairsOK (49,45) pts95 = true := by decide +kernel
theorem h93 : pairsOK (48,12) pts94 = true := by decide +kernel
theorem h92 : pairsOK (47,29) pts93 = true := by decide +kernel
theorem h91 : pairsOK (47,23) pts92 = true := by decide +kernel
theorem h90 : pairsOK (46,63) pts91 = true := by decide +kernel
theorem h89 : pairsOK (46,19) pts90 = true := by decide +kernel
theorem h88 : pairsOK (45,55) pts89 = true := by decide +kernel
theorem h87 : pairsOK (44,95) pts88 = true := by decide +kernel
theorem h86 : pairsOK (44,35) pts87 = true := by decide +kernel
theorem h85 : pairsOK (43,104) pts86 = true := by decide +kernel
theorem h84 : pairsOK (43,91) pts85 = true := by decide +kernel
theorem h83 : pairsOK (42,9) pts84 = true := by decide +kernel
theorem h82 : pairsOK (42,1) pts83 = true := by decide +kernel
theorem h81 : pairsOK (41,46) pts82 = true := by decide +kernel
theorem h80 : pairsOK (41,4) pts81 = true := by decide +kernel
theorem h79 : pairsOK (40,103) pts80 = true := by decide +kernel
theorem h78 : pairsOK (39,76) pts79 = true := by decide +kernel
theorem h77 : pairsOK (39,18) pts78 = true := by decide +kernel
theorem h76 : pairsOK (38,67) pts77 = true := by decide +kernel
theorem h75 : pairsOK (38,11) pts76 = true := by decide +kernel
theorem h74 : pairsOK (37,89) pts75 = true := by decide +kernel
theorem h73 : pairsOK (37,38) pts74 = true := by decide +kernel
theorem h72 : pairsOK (36,25) pts73 = true := by decide +kernel
theorem h71 : pairsOK (35,76) pts72 = true := by decide +kernel
theorem h70 : pairsOK (35,60) pts71 = true := by decide +kernel
theorem h69 : pairsOK (34,82) pts70 = true := by decide +kernel
theorem h68 : pairsOK (34,50) pts69 = true := by decide +kernel
theorem h67 : pairsOK (33,101) pts68 = true := by decide +kernel
theorem h66 : pairsOK (33,89) pts67 = true := by decide +kernel
theorem h65 : pairsOK (32,77) pts66 = true := by decide +kernel
theorem h64 : pairsOK (32,19) pts65 = true := by decide +kernel
theorem h63 : pairsOK (31,17) pts64 = true := by decide +kernel
theorem h62 : pairsOK (31,8) pts63 = true := by decide +kernel
theorem h61 : pairsOK (30,77) pts62 = true := by decide +kernel
theorem h60 : pairsOK (30,2) pts61 = true := by decide +kernel
theorem h59 : pairsOK (29,57) pts60 = true := by decide +kernel
theorem h58 : pairsOK (29,3) pts59 = true := by decide +kernel
theorem h57 : pairsOK (28,39) pts58 = true := by decide +kernel
theorem h56 : pairsOK (28,35) pts57 = true := by decide +kernel
theorem h55 : pairsOK (27,32) pts56 = true := by decide +kernel
theorem h54 : pairsOK (27,30) pts55 = true := by decide +kernel
theorem h53 : pairsOK (26,90) pts54 = true := by decide +kernel
theorem h52 : pairsOK (26,12) pts53 = true := by decide +kernel
theorem h51 : pairsOK (25,68) pts52 = true := by decide +kernel
theorem h50 : pairsOK (25,6) pts51 = true := by decide +kernel
theorem h49 : pairsOK (24,99) pts50 = true := by decide +kernel
theorem h48 : pairsOK (24,83) pts49 = true := by decide +kernel
theorem h47 : pairsOK (23,102) pts48 = true := by decide +kernel
theorem h46 : pairsOK (23,57) pts47 = true := by decide +kernel
theorem h45 : pairsOK (22,34) pts46 = true := by decide +kernel
theorem h44 : pairsOK (22,6) pts45 = true := by decide +kernel
theorem h43 : pairsOK (21,90) pts44 = true := by decide +kernel
theorem h42 : pairsOK (21,24) pts43 = true := by decide +kernel
theorem h41 : pairsOK (20,52) pts42 = true := by decide +kernel
theorem h40 : pairsOK (20,18) pts41 = true := by decide +kernel
theorem h39 : pairsOK (19,72) pts40 = true := by decide +kernel
theorem h38 : pairsOK (19,58) pts39 = true := by decide +kernel
theorem h37 : pairsOK (18,84) pts38 = true := by decide +kernel
theorem h36 : pairsOK (18,65) pts37 = true := by decide +kernel
theorem h35 : pairsOK (17,73) pts36 = true := by decide +kernel
theorem h34 : pairsOK (17,4) pts35 = true := by decide +kernel
theorem h33 : pairsOK (16,94) pts34 = true := by decide +kernel
theorem h32 : pairsOK (16,7) pts33 = true := by decide +kernel
theorem h31 : pairsOK (15,37) pts32 = true := by decide +kernel
theorem h30 : pairsOK (15,33) pts31 = true := by decide +kernel
theorem h29 : pairsOK (14,26) pts30 = true := by decide +kernel
theorem h28 : pairsOK (14,21) pts29 = true := by decide +kernel
theorem h27 : pairsOK (13,99) pts28 = true := by decide +kernel
theorem h26 : pairsOK (13,43) pts27 = true := by decide +kernel
theorem h25 : pairsOK (12,78) pts26 = true := by decide +kernel
theorem h24 : pairsOK (12,56) pts25 = true := by decide +kernel
theorem h23 : pairsOK (11,66) pts24 = true := by decide +kernel
theorem h22 : pairsOK (11,51) pts23 = true := by decide +kernel
theorem h21 : pairsOK (10,96) pts22 = true := by decide +kernel
theorem h20 : pairsOK (10,16) pts21 = true := by decide +kernel
theorem h19 : pairsOK (9,62) pts20 = true := by decide +kernel
theorem h18 : pairsOK (9,44) pts19 = true := by decide +kernel
theorem h17 : pairsOK (8,73) pts18 = true := by decide +kernel
theorem h16 : pairsOK (8,10) pts17 = true := by decide +kernel
theorem h15 : pairsOK (7,88) pts16 = true := by decide +kernel
theorem h14 : pairsOK (7,51) pts15 = true := by decide +kernel
theorem h13 : pairsOK (6,82) pts14 = true := by decide +kernel
theorem h12 : pairsOK (6,79) pts13 = true := by decide +kernel
theorem h11 : pairsOK (5,24) pts12 = true := by decide +kernel
theorem h10 : pairsOK (5,13) pts11 = true := by decide +kernel
theorem h9 : pairsOK (4,87) pts10 = true := by decide +kernel
theorem h8 : pairsOK (4,63) pts9 = true := by decide +kernel
theorem h7 : pairsOK (3,75) pts8 = true := by decide +kernel
theorem h6 : pairsOK (3,33) pts7 = true := by decide +kernel
theorem h5 : pairsOK (2,74) pts6 = true := by decide +kernel
theorem h4 : pairsOK (2,23) pts5 = true := by decide +kernel
theorem h3 : pairsOK (1,62) pts4 = true := by decide +kernel
theorem h2 : pairsOK (1,40) pts3 = true := by decide +kernel
theorem h1 : pairsOK (0,54) pts2 = true := by decide +kernel
theorem h0 : pairsOK (0,43) pts1 = true := by decide +kernel
theorem ok197 : triplesOK pts197 = true := Bool.and_eq_true _ _ |>.mpr ⟨h197, last⟩
theorem ok196 : triplesOK pts196 = true := Bool.and_eq_true _ _ |>.mpr ⟨h196, ok197⟩
theorem ok195 : triplesOK pts195 = true := Bool.and_eq_true _ _ |>.mpr ⟨h195, ok196⟩
theorem ok194 : triplesOK pts194 = true := Bool.and_eq_true _ _ |>.mpr ⟨h194, ok195⟩
theorem ok193 : triplesOK pts193 = true := Bool.and_eq_true _ _ |>.mpr ⟨h193, ok194⟩
theorem ok192 : triplesOK pts192 = true := Bool.and_eq_true _ _ |>.mpr ⟨h192, ok193⟩
theorem ok191 : triplesOK pts191 = true := Bool.and_eq_true _ _ |>.mpr ⟨h191, ok192⟩
theorem ok190 : triplesOK pts190 = true := Bool.and_eq_true _ _ |>.mpr ⟨h190, ok191⟩
theorem ok189 : triplesOK pts189 = true := Bool.and_eq_true _ _ |>.mpr ⟨h189, ok190⟩
theorem ok188 : triplesOK pts188 = true := Bool.and_eq_true _ _ |>.mpr ⟨h188, ok189⟩
theorem ok187 : triplesOK pts187 = true := Bool.and_eq_true _ _ |>.mpr ⟨h187, ok188⟩
theorem ok186 : triplesOK pts186 = true := Bool.and_eq_true _ _ |>.mpr ⟨h186, ok187⟩
theorem ok185 : triplesOK pts185 = true := Bool.and_eq_true _ _ |>.mpr ⟨h185, ok186⟩
theorem ok184 : triplesOK pts184 = true := Bool.and_eq_true _ _ |>.mpr ⟨h184, ok185⟩
theorem ok183 : triplesOK pts183 = true := Bool.and_eq_true _ _ |>.mpr ⟨h183, ok184⟩
theorem ok182 : triplesOK pts182 = true := Bool.and_eq_true _ _ |>.mpr ⟨h182, ok183⟩
theorem ok181 : triplesOK pts181 = true := Bool.and_eq_true _ _ |>.mpr ⟨h181, ok182⟩
theorem ok180 : triplesOK pts180 = true := Bool.and_eq_true _ _ |>.mpr ⟨h180, ok181⟩
theorem ok179 : triplesOK pts179 = true := Bool.and_eq_true _ _ |>.mpr ⟨h179, ok180⟩
theorem ok178 : triplesOK pts178 = true := Bool.and_eq_true _ _ |>.mpr ⟨h178, ok179⟩
theorem ok177 : triplesOK pts177 = true := Bool.and_eq_true _ _ |>.mpr ⟨h177, ok178⟩
theorem ok176 : triplesOK pts176 = true := Bool.and_eq_true _ _ |>.mpr ⟨h176, ok177⟩
theorem ok175 : triplesOK pts175 = true := Bool.and_eq_true _ _ |>.mpr ⟨h175, ok176⟩
theorem ok174 : triplesOK pts174 = true := Bool.and_eq_true _ _ |>.mpr ⟨h174, ok175⟩
theorem ok173 : triplesOK pts173 = true := Bool.and_eq_true _ _ |>.mpr ⟨h173, ok174⟩
theorem ok172 : triplesOK pts172 = true := Bool.and_eq_true _ _ |>.mpr ⟨h172, ok173⟩
theorem ok171 : triplesOK pts171 = true := Bool.and_eq_true _ _ |>.mpr ⟨h171, ok172⟩
theorem ok170 : triplesOK pts170 = true := Bool.and_eq_true _ _ |>.mpr ⟨h170, ok171⟩
theorem ok169 : triplesOK pts169 = true := Bool.and_eq_true _ _ |>.mpr ⟨h169, ok170⟩
theorem ok168 : triplesOK pts168 = true := Bool.and_eq_true _ _ |>.mpr ⟨h168, ok169⟩
theorem ok167 : triplesOK pts167 = true := Bool.and_eq_true _ _ |>.mpr ⟨h167, ok168⟩
theorem ok166 : triplesOK pts166 = true := Bool.and_eq_true _ _ |>.mpr ⟨h166, ok167⟩
theorem ok165 : triplesOK pts165 = true := Bool.and_eq_true _ _ |>.mpr ⟨h165, ok166⟩
theorem ok164 : triplesOK pts164 = true := Bool.and_eq_true _ _ |>.mpr ⟨h164, ok165⟩
theorem ok163 : triplesOK pts163 = true := Bool.and_eq_true _ _ |>.mpr ⟨h163, ok164⟩
theorem ok162 : triplesOK pts162 = true := Bool.and_eq_true _ _ |>.mpr ⟨h162, ok163⟩
theorem ok161 : triplesOK pts161 = true := Bool.and_eq_true _ _ |>.mpr ⟨h161, ok162⟩
theorem ok160 : triplesOK pts160 = true := Bool.and_eq_true _ _ |>.mpr ⟨h160, ok161⟩
theorem ok159 : triplesOK pts159 = true := Bool.and_eq_true _ _ |>.mpr ⟨h159, ok160⟩
theorem ok158 : triplesOK pts158 = true := Bool.and_eq_true _ _ |>.mpr ⟨h158, ok159⟩
theorem ok157 : triplesOK pts157 = true := Bool.and_eq_true _ _ |>.mpr ⟨h157, ok158⟩
theorem ok156 : triplesOK pts156 = true := Bool.and_eq_true _ _ |>.mpr ⟨h156, ok157⟩
theorem ok155 : triplesOK pts155 = true := Bool.and_eq_true _ _ |>.mpr ⟨h155, ok156⟩
theorem ok154 : triplesOK pts154 = true := Bool.and_eq_true _ _ |>.mpr ⟨h154, ok155⟩
theorem ok153 : triplesOK pts153 = true := Bool.and_eq_true _ _ |>.mpr ⟨h153, ok154⟩
theorem ok152 : triplesOK pts152 = true := Bool.and_eq_true _ _ |>.mpr ⟨h152, ok153⟩
theorem ok151 : triplesOK pts151 = true := Bool.and_eq_true _ _ |>.mpr ⟨h151, ok152⟩
theorem ok150 : triplesOK pts150 = true := Bool.and_eq_true _ _ |>.mpr ⟨h150, ok151⟩
theorem ok149 : triplesOK pts149 = true := Bool.and_eq_true _ _ |>.mpr ⟨h149, ok150⟩
theorem ok148 : triplesOK pts148 = true := Bool.and_eq_true _ _ |>.mpr ⟨h148, ok149⟩
theorem ok147 : triplesOK pts147 = true := Bool.and_eq_true _ _ |>.mpr ⟨h147, ok148⟩
theorem ok146 : triplesOK pts146 = true := Bool.and_eq_true _ _ |>.mpr ⟨h146, ok147⟩
theorem ok145 : triplesOK pts145 = true := Bool.and_eq_true _ _ |>.mpr ⟨h145, ok146⟩
theorem ok144 : triplesOK pts144 = true := Bool.and_eq_true _ _ |>.mpr ⟨h144, ok145⟩
theorem ok143 : triplesOK pts143 = true := Bool.and_eq_true _ _ |>.mpr ⟨h143, ok144⟩
theorem ok142 : triplesOK pts142 = true := Bool.and_eq_true _ _ |>.mpr ⟨h142, ok143⟩
theorem ok141 : triplesOK pts141 = true := Bool.and_eq_true _ _ |>.mpr ⟨h141, ok142⟩
theorem ok140 : triplesOK pts140 = true := Bool.and_eq_true _ _ |>.mpr ⟨h140, ok141⟩
theorem ok139 : triplesOK pts139 = true := Bool.and_eq_true _ _ |>.mpr ⟨h139, ok140⟩
theorem ok138 : triplesOK pts138 = true := Bool.and_eq_true _ _ |>.mpr ⟨h138, ok139⟩
theorem ok137 : triplesOK pts137 = true := Bool.and_eq_true _ _ |>.mpr ⟨h137, ok138⟩
theorem ok136 : triplesOK pts136 = true := Bool.and_eq_true _ _ |>.mpr ⟨h136, ok137⟩
theorem ok135 : triplesOK pts135 = true := Bool.and_eq_true _ _ |>.mpr ⟨h135, ok136⟩
theorem ok134 : triplesOK pts134 = true := Bool.and_eq_true _ _ |>.mpr ⟨h134, ok135⟩
theorem ok133 : triplesOK pts133 = true := Bool.and_eq_true _ _ |>.mpr ⟨h133, ok134⟩
theorem ok132 : triplesOK pts132 = true := Bool.and_eq_true _ _ |>.mpr ⟨h132, ok133⟩
theorem ok131 : triplesOK pts131 = true := Bool.and_eq_true _ _ |>.mpr ⟨h131, ok132⟩
theorem ok130 : triplesOK pts130 = true := Bool.and_eq_true _ _ |>.mpr ⟨h130, ok131⟩
theorem ok129 : triplesOK pts129 = true := Bool.and_eq_true _ _ |>.mpr ⟨h129, ok130⟩
theorem ok128 : triplesOK pts128 = true := Bool.and_eq_true _ _ |>.mpr ⟨h128, ok129⟩
theorem ok127 : triplesOK pts127 = true := Bool.and_eq_true _ _ |>.mpr ⟨h127, ok128⟩
theorem ok126 : triplesOK pts126 = true := Bool.and_eq_true _ _ |>.mpr ⟨h126, ok127⟩
theorem ok125 : triplesOK pts125 = true := Bool.and_eq_true _ _ |>.mpr ⟨h125, ok126⟩
theorem ok124 : triplesOK pts124 = true := Bool.and_eq_true _ _ |>.mpr ⟨h124, ok125⟩
theorem ok123 : triplesOK pts123 = true := Bool.and_eq_true _ _ |>.mpr ⟨h123, ok124⟩
theorem ok122 : triplesOK pts122 = true := Bool.and_eq_true _ _ |>.mpr ⟨h122, ok123⟩
theorem ok121 : triplesOK pts121 = true := Bool.and_eq_true _ _ |>.mpr ⟨h121, ok122⟩
theorem ok120 : triplesOK pts120 = true := Bool.and_eq_true _ _ |>.mpr ⟨h120, ok121⟩
theorem ok119 : triplesOK pts119 = true := Bool.and_eq_true _ _ |>.mpr ⟨h119, ok120⟩
theorem ok118 : triplesOK pts118 = true := Bool.and_eq_true _ _ |>.mpr ⟨h118, ok119⟩
theorem ok117 : triplesOK pts117 = true := Bool.and_eq_true _ _ |>.mpr ⟨h117, ok118⟩
theorem ok116 : triplesOK pts116 = true := Bool.and_eq_true _ _ |>.mpr ⟨h116, ok117⟩
theorem ok115 : triplesOK pts115 = true := Bool.and_eq_true _ _ |>.mpr ⟨h115, ok116⟩
theorem ok114 : triplesOK pts114 = true := Bool.and_eq_true _ _ |>.mpr ⟨h114, ok115⟩
theorem ok113 : triplesOK pts113 = true := Bool.and_eq_true _ _ |>.mpr ⟨h113, ok114⟩
theorem ok112 : triplesOK pts112 = true := Bool.and_eq_true _ _ |>.mpr ⟨h112, ok113⟩
theorem ok111 : triplesOK pts111 = true := Bool.and_eq_true _ _ |>.mpr ⟨h111, ok112⟩
theorem ok110 : triplesOK pts110 = true := Bool.and_eq_true _ _ |>.mpr ⟨h110, ok111⟩
theorem ok109 : triplesOK pts109 = true := Bool.and_eq_true _ _ |>.mpr ⟨h109, ok110⟩
theorem ok108 : triplesOK pts108 = true := Bool.and_eq_true _ _ |>.mpr ⟨h108, ok109⟩
theorem ok107 : triplesOK pts107 = true := Bool.and_eq_true _ _ |>.mpr ⟨h107, ok108⟩
theorem ok106 : triplesOK pts106 = true := Bool.and_eq_true _ _ |>.mpr ⟨h106, ok107⟩
theorem ok105 : triplesOK pts105 = true := Bool.and_eq_true _ _ |>.mpr ⟨h105, ok106⟩
theorem ok104 : triplesOK pts104 = true := Bool.and_eq_true _ _ |>.mpr ⟨h104, ok105⟩
theorem ok103 : triplesOK pts103 = true := Bool.and_eq_true _ _ |>.mpr ⟨h103, ok104⟩
theorem ok102 : triplesOK pts102 = true := Bool.and_eq_true _ _ |>.mpr ⟨h102, ok103⟩
theorem ok101 : triplesOK pts101 = true := Bool.and_eq_true _ _ |>.mpr ⟨h101, ok102⟩
theorem ok100 : triplesOK pts100 = true := Bool.and_eq_true _ _ |>.mpr ⟨h100, ok101⟩
theorem ok99 : triplesOK pts99 = true := Bool.and_eq_true _ _ |>.mpr ⟨h99, ok100⟩
theorem ok98 : triplesOK pts98 = true := Bool.and_eq_true _ _ |>.mpr ⟨h98, ok99⟩
theorem ok97 : triplesOK pts97 = true := Bool.and_eq_true _ _ |>.mpr ⟨h97, ok98⟩
theorem ok96 : triplesOK pts96 = true := Bool.and_eq_true _ _ |>.mpr ⟨h96, ok97⟩
theorem ok95 : triplesOK pts95 = true := Bool.and_eq_true _ _ |>.mpr ⟨h95, ok96⟩
theorem ok94 : triplesOK pts94 = true := Bool.and_eq_true _ _ |>.mpr ⟨h94, ok95⟩
theorem ok93 : triplesOK pts93 = true := Bool.and_eq_true _ _ |>.mpr ⟨h93, ok94⟩
theorem ok92 : triplesOK pts92 = true := Bool.and_eq_true _ _ |>.mpr ⟨h92, ok93⟩
theorem ok91 : triplesOK pts91 = true := Bool.and_eq_true _ _ |>.mpr ⟨h91, ok92⟩
theorem ok90 : triplesOK pts90 = true := Bool.and_eq_true _ _ |>.mpr ⟨h90, ok91⟩
theorem ok89 : triplesOK pts89 = true := Bool.and_eq_true _ _ |>.mpr ⟨h89, ok90⟩
theorem ok88 : triplesOK pts88 = true := Bool.and_eq_true _ _ |>.mpr ⟨h88, ok89⟩
theorem ok87 : triplesOK pts87 = true := Bool.and_eq_true _ _ |>.mpr ⟨h87, ok88⟩
theorem ok86 : triplesOK pts86 = true := Bool.and_eq_true _ _ |>.mpr ⟨h86, ok87⟩
theorem ok85 : triplesOK pts85 = true := Bool.and_eq_true _ _ |>.mpr ⟨h85, ok86⟩
theorem ok84 : triplesOK pts84 = true := Bool.and_eq_true _ _ |>.mpr ⟨h84, ok85⟩
theorem ok83 : triplesOK pts83 = true := Bool.and_eq_true _ _ |>.mpr ⟨h83, ok84⟩
theorem ok82 : triplesOK pts82 = true := Bool.and_eq_true _ _ |>.mpr ⟨h82, ok83⟩
theorem ok81 : triplesOK pts81 = true := Bool.and_eq_true _ _ |>.mpr ⟨h81, ok82⟩
theorem ok80 : triplesOK pts80 = true := Bool.and_eq_true _ _ |>.mpr ⟨h80, ok81⟩
theorem ok79 : triplesOK pts79 = true := Bool.and_eq_true _ _ |>.mpr ⟨h79, ok80⟩
theorem ok78 : triplesOK pts78 = true := Bool.and_eq_true _ _ |>.mpr ⟨h78, ok79⟩
theorem ok77 : triplesOK pts77 = true := Bool.and_eq_true _ _ |>.mpr ⟨h77, ok78⟩
theorem ok76 : triplesOK pts76 = true := Bool.and_eq_true _ _ |>.mpr ⟨h76, ok77⟩
theorem ok75 : triplesOK pts75 = true := Bool.and_eq_true _ _ |>.mpr ⟨h75, ok76⟩
theorem ok74 : triplesOK pts74 = true := Bool.and_eq_true _ _ |>.mpr ⟨h74, ok75⟩
theorem ok73 : triplesOK pts73 = true := Bool.and_eq_true _ _ |>.mpr ⟨h73, ok74⟩
theorem ok72 : triplesOK pts72 = true := Bool.and_eq_true _ _ |>.mpr ⟨h72, ok73⟩
theorem ok71 : triplesOK pts71 = true := Bool.and_eq_true _ _ |>.mpr ⟨h71, ok72⟩
theorem ok70 : triplesOK pts70 = true := Bool.and_eq_true _ _ |>.mpr ⟨h70, ok71⟩
theorem ok69 : triplesOK pts69 = true := Bool.and_eq_true _ _ |>.mpr ⟨h69, ok70⟩
theorem ok68 : triplesOK pts68 = true := Bool.and_eq_true _ _ |>.mpr ⟨h68, ok69⟩
theorem ok67 : triplesOK pts67 = true := Bool.and_eq_true _ _ |>.mpr ⟨h67, ok68⟩
theorem ok66 : triplesOK pts66 = true := Bool.and_eq_true _ _ |>.mpr ⟨h66, ok67⟩
theorem ok65 : triplesOK pts65 = true := Bool.and_eq_true _ _ |>.mpr ⟨h65, ok66⟩
theorem ok64 : triplesOK pts64 = true := Bool.and_eq_true _ _ |>.mpr ⟨h64, ok65⟩
theorem ok63 : triplesOK pts63 = true := Bool.and_eq_true _ _ |>.mpr ⟨h63, ok64⟩
theorem ok62 : triplesOK pts62 = true := Bool.and_eq_true _ _ |>.mpr ⟨h62, ok63⟩
theorem ok61 : triplesOK pts61 = true := Bool.and_eq_true _ _ |>.mpr ⟨h61, ok62⟩
theorem ok60 : triplesOK pts60 = true := Bool.and_eq_true _ _ |>.mpr ⟨h60, ok61⟩
theorem ok59 : triplesOK pts59 = true := Bool.and_eq_true _ _ |>.mpr ⟨h59, ok60⟩
theorem ok58 : triplesOK pts58 = true := Bool.and_eq_true _ _ |>.mpr ⟨h58, ok59⟩
theorem ok57 : triplesOK pts57 = true := Bool.and_eq_true _ _ |>.mpr ⟨h57, ok58⟩
theorem ok56 : triplesOK pts56 = true := Bool.and_eq_true _ _ |>.mpr ⟨h56, ok57⟩
theorem ok55 : triplesOK pts55 = true := Bool.and_eq_true _ _ |>.mpr ⟨h55, ok56⟩
theorem ok54 : triplesOK pts54 = true := Bool.and_eq_true _ _ |>.mpr ⟨h54, ok55⟩
theorem ok53 : triplesOK pts53 = true := Bool.and_eq_true _ _ |>.mpr ⟨h53, ok54⟩
theorem ok52 : triplesOK pts52 = true := Bool.and_eq_true _ _ |>.mpr ⟨h52, ok53⟩
theorem ok51 : triplesOK pts51 = true := Bool.and_eq_true _ _ |>.mpr ⟨h51, ok52⟩
theorem ok50 : triplesOK pts50 = true := Bool.and_eq_true _ _ |>.mpr ⟨h50, ok51⟩
theorem ok49 : triplesOK pts49 = true := Bool.and_eq_true _ _ |>.mpr ⟨h49, ok50⟩
theorem ok48 : triplesOK pts48 = true := Bool.and_eq_true _ _ |>.mpr ⟨h48, ok49⟩
theorem ok47 : triplesOK pts47 = true := Bool.and_eq_true _ _ |>.mpr ⟨h47, ok48⟩
theorem ok46 : triplesOK pts46 = true := Bool.and_eq_true _ _ |>.mpr ⟨h46, ok47⟩
theorem ok45 : triplesOK pts45 = true := Bool.and_eq_true _ _ |>.mpr ⟨h45, ok46⟩
theorem ok44 : triplesOK pts44 = true := Bool.and_eq_true _ _ |>.mpr ⟨h44, ok45⟩
theorem ok43 : triplesOK pts43 = true := Bool.and_eq_true _ _ |>.mpr ⟨h43, ok44⟩
theorem ok42 : triplesOK pts42 = true := Bool.and_eq_true _ _ |>.mpr ⟨h42, ok43⟩
theorem ok41 : triplesOK pts41 = true := Bool.and_eq_true _ _ |>.mpr ⟨h41, ok42⟩
theorem ok40 : triplesOK pts40 = true := Bool.and_eq_true _ _ |>.mpr ⟨h40, ok41⟩
theorem ok39 : triplesOK pts39 = true := Bool.and_eq_true _ _ |>.mpr ⟨h39, ok40⟩
theorem ok38 : triplesOK pts38 = true := Bool.and_eq_true _ _ |>.mpr ⟨h38, ok39⟩
theorem ok37 : triplesOK pts37 = true := Bool.and_eq_true _ _ |>.mpr ⟨h37, ok38⟩
theorem ok36 : triplesOK pts36 = true := Bool.and_eq_true _ _ |>.mpr ⟨h36, ok37⟩
theorem ok35 : triplesOK pts35 = true := Bool.and_eq_true _ _ |>.mpr ⟨h35, ok36⟩
theorem ok34 : triplesOK pts34 = true := Bool.and_eq_true _ _ |>.mpr ⟨h34, ok35⟩
theorem ok33 : triplesOK pts33 = true := Bool.and_eq_true _ _ |>.mpr ⟨h33, ok34⟩
theorem ok32 : triplesOK pts32 = true := Bool.and_eq_true _ _ |>.mpr ⟨h32, ok33⟩
theorem ok31 : triplesOK pts31 = true := Bool.and_eq_true _ _ |>.mpr ⟨h31, ok32⟩
theorem ok30 : triplesOK pts30 = true := Bool.and_eq_true _ _ |>.mpr ⟨h30, ok31⟩
theorem ok29 : triplesOK pts29 = true := Bool.and_eq_true _ _ |>.mpr ⟨h29, ok30⟩
theorem ok28 : triplesOK pts28 = true := Bool.and_eq_true _ _ |>.mpr ⟨h28, ok29⟩
theorem ok27 : triplesOK pts27 = true := Bool.and_eq_true _ _ |>.mpr ⟨h27, ok28⟩
theorem ok26 : triplesOK pts26 = true := Bool.and_eq_true _ _ |>.mpr ⟨h26, ok27⟩
theorem ok25 : triplesOK pts25 = true := Bool.and_eq_true _ _ |>.mpr ⟨h25, ok26⟩
theorem ok24 : triplesOK pts24 = true := Bool.and_eq_true _ _ |>.mpr ⟨h24, ok25⟩
theorem ok23 : triplesOK pts23 = true := Bool.and_eq_true _ _ |>.mpr ⟨h23, ok24⟩
theorem ok22 : triplesOK pts22 = true := Bool.and_eq_true _ _ |>.mpr ⟨h22, ok23⟩
theorem ok21 : triplesOK pts21 = true := Bool.and_eq_true _ _ |>.mpr ⟨h21, ok22⟩
theorem ok20 : triplesOK pts20 = true := Bool.and_eq_true _ _ |>.mpr ⟨h20, ok21⟩
theorem ok19 : triplesOK pts19 = true := Bool.and_eq_true _ _ |>.mpr ⟨h19, ok20⟩
theorem ok18 : triplesOK pts18 = true := Bool.and_eq_true _ _ |>.mpr ⟨h18, ok19⟩
theorem ok17 : triplesOK pts17 = true := Bool.and_eq_true _ _ |>.mpr ⟨h17, ok18⟩
theorem ok16 : triplesOK pts16 = true := Bool.and_eq_true _ _ |>.mpr ⟨h16, ok17⟩
theorem ok15 : triplesOK pts15 = true := Bool.and_eq_true _ _ |>.mpr ⟨h15, ok16⟩
theorem ok14 : triplesOK pts14 = true := Bool.and_eq_true _ _ |>.mpr ⟨h14, ok15⟩
theorem ok13 : triplesOK pts13 = true := Bool.and_eq_true _ _ |>.mpr ⟨h13, ok14⟩
theorem ok12 : triplesOK pts12 = true := Bool.and_eq_true _ _ |>.mpr ⟨h12, ok13⟩
theorem ok11 : triplesOK pts11 = true := Bool.and_eq_true _ _ |>.mpr ⟨h11, ok12⟩
theorem ok10 : triplesOK pts10 = true := Bool.and_eq_true _ _ |>.mpr ⟨h10, ok11⟩
theorem ok9 : triplesOK pts9 = true := Bool.and_eq_true _ _ |>.mpr ⟨h9, ok10⟩
theorem ok8 : triplesOK pts8 = true := Bool.and_eq_true _ _ |>.mpr ⟨h8, ok9⟩
theorem ok7 : triplesOK pts7 = true := Bool.and_eq_true _ _ |>.mpr ⟨h7, ok8⟩
theorem ok6 : triplesOK pts6 = true := Bool.and_eq_true _ _ |>.mpr ⟨h6, ok7⟩
theorem ok5 : triplesOK pts5 = true := Bool.and_eq_true _ _ |>.mpr ⟨h5, ok6⟩
theorem ok4 : triplesOK pts4 = true := Bool.and_eq_true _ _ |>.mpr ⟨h4, ok5⟩
theorem ok3 : triplesOK pts3 = true := Bool.and_eq_true _ _ |>.mpr ⟨h3, ok4⟩
theorem ok2 : triplesOK pts2 = true := Bool.and_eq_true _ _ |>.mpr ⟨h2, ok3⟩
theorem ok1 : triplesOK pts1 = true := Bool.and_eq_true _ _ |>.mpr ⟨h1, ok2⟩
theorem ok0 : triplesOK pts0 = true := Bool.and_eq_true _ _ |>.mpr ⟨h0, ok1⟩
theorem htriple : triplesOK dataPts = true := ok0

theorem grid_bound :
    ∃ l : List Pt, l.length = 200 ∧ l.Nodup ∧
    (∀ p ∈ l, p.1 < 105 ∧ p.2 < 105) ∧
    (∀ i j k : Nat, ∀ hi : i < l.length, ∀ hj : j < l.length, ∀ hk : k < l.length,
       i < j → j < k →
       l[i].1*l[j].2 + l[j].1*l[k].2 + l[k].1*l[i].2 ≠
       l[i].2*l[j].1 + l[j].2*l[k].1 + l[k].2*l[i].1) := by
  refine ⟨dataPts, hcount, hdistinct, ?_, ?_⟩
  · intro p hp
    simpa [inside] using List.all_eq_true.mp hgrid p hp
  · intro i j k hi hj hk hij hjk
    simpa [col] using checkSound dataPts htriple i j k hi hj hk hij hjk
#print axioms grid_bound
