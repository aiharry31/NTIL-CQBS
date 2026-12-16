import Triangles
set_option maxHeartbeats 20000000
set_option maxRecDepth 20000

-- Verify one 195-set. The other three lower witnesses are tails of it.
def v194 : List Pt := [(126,86)]
def v193 : List Pt := (126,78) :: v194
def v192 : List Pt := (125,92) :: v193
def v191 : List Pt := (125,63) :: v192
def v190 : List Pt := (124,88) :: v191
def v189 : List Pt := (124,45) :: v190
def v188 : List Pt := (123,77) :: v189
def v187 : List Pt := (123,41) :: v188
def v186 : List Pt := (122,92) :: v187
def v185 : List Pt := (122,69) :: v186
def v184 : List Pt := (121,101) :: v185
def v183 : List Pt := (121,43) :: v184
def v182 : List Pt := (120,64) :: v183
def v181 : List Pt := (120,54) :: v182
def v180 : List Pt := (119,70) :: v181
def v179 : List Pt := (119,42) :: v180
def v178 : List Pt := (118,54) :: v179
def v177 : List Pt := (118,38) :: v178
def v176 : List Pt := (117,62) :: v177
def v175 : List Pt := (116,91) :: v176
def v174 : List Pt := (116,49) :: v175
def v173 : List Pt := (115,118) :: v174
def v172 : List Pt := (115,86) :: v173
def v171 : List Pt := (114,109) :: v172
def v170 : List Pt := (114,53) :: v171
def v169 : List Pt := (113,103) :: v170
def v168 : List Pt := (113,58) :: v169
def v167 : List Pt := (112,123) :: v168
def v166 : List Pt := (112,50) :: v167
def v165 : List Pt := (111,119) :: v166
def v164 : List Pt := (111,79) :: v165
def v163 : List Pt := (110,121) :: v164
def v162 : List Pt := (110,101) :: v163
def v161 : List Pt := (109,107) :: v162
def v160 : List Pt := (109,39) :: v161
def v159 : List Pt := (108,124) :: v160
def v158 : List Pt := (108,98) :: v159
def v157 : List Pt := (107,65) :: v158
def v156 : List Pt := (107,44) :: v157
def v155 : List Pt := (106,105) :: v156
def v154 : List Pt := (106,60) :: v155
def v153 : List Pt := (105,85) :: v154
def v152 : List Pt := (105,47) :: v153
def v151 : List Pt := (104,116) :: v152
def v150 : List Pt := (104,64) :: v151
def v149 : List Pt := (103,112) :: v150
def v148 : List Pt := (103,40) :: v149
def v147 : List Pt := (102,73) :: v148
def v146 : List Pt := (102,57) :: v147
def v145 : List Pt := (101,43) :: v146
def v144 : List Pt := (101,32) :: v145
def v143 : List Pt := (100,114) :: v144
def v142 : List Pt := (100,79) :: v143
def v141 : List Pt := (99,120) :: v142
def v140 : List Pt := (99,118) :: v141
def v139 : List Pt := (98,71) :: v140
def v138 : List Pt := (98,45) :: v139
def v137 : List Pt := (97,90) :: v138
def v136 : List Pt := (97,83) :: v137
def v135 : List Pt := (96,102) :: v136
def v134 : List Pt := (95,113) :: v135
def v133 : List Pt := (94,72) :: v134
def v132 : List Pt := (94,71) :: v133
def v131 : List Pt := (93,106) :: v132
def v130 : List Pt := (93,85) :: v131
def v129 : List Pt := (92,31) :: v130
def v128 : List Pt := (92,28) :: v129
def v127 : List Pt := (91,117) :: v128
def v126 : List Pt := (91,37) :: v127
def v125 : List Pt := (90,125) :: v126
def v124 : List Pt := (90,56) :: v125
def v123 : List Pt := (89,120) :: v124
def v122 : List Pt := (89,104) :: v123
def v121 : List Pt := (88,107) :: v122
def v120 : List Pt := (88,29) :: v121
def v119 : List Pt := (87,81) :: v120
def v118 : List Pt := (87,69) :: v119
def v117 : List Pt := (86,38) :: v118
def v116 : List Pt := (86,27) :: v117
def v115 : List Pt := (85,60) :: v116
def v114 : List Pt := (85,48) :: v115
def v113 : List Pt := (84,122) :: v114
def v112 : List Pt := (84,87) :: v113
def v111 : List Pt := (83,119) :: v112
def v110 : List Pt := (83,56) :: v111
def v109 : List Pt := (82,98) :: v110
def v108 : List Pt := (82,94) :: v109
def v107 : List Pt := (81,94) :: v108
def v106 : List Pt := (81,66) :: v107
def v105 : List Pt := (80,102) :: v106
def v104 : List Pt := (79,53) :: v105
def v103 : List Pt := (79,42) :: v104
def v102 : List Pt := (78,27) :: v103
def v101 : List Pt := (77,30) :: v102
def v100 : List Pt := (76,123) :: v101
def v99 : List Pt := (75,126) :: v100
def v98 : List Pt := (74,111) :: v99
def v97 : List Pt := (74,100) :: v98
def v96 : List Pt := (73,51) :: v97
def v95 : List Pt := (72,87) :: v96
def v94 : List Pt := (72,59) :: v95
def v93 : List Pt := (71,59) :: v94
def v92 : List Pt := (71,55) :: v93
def v91 : List Pt := (70,97) :: v92
def v90 : List Pt := (70,34) :: v91
def v89 : List Pt := (69,66) :: v90
def v88 : List Pt := (69,31) :: v89
def v87 : List Pt := (68,105) :: v88
def v86 : List Pt := (68,93) :: v87
def v85 : List Pt := (67,126) :: v86
def v84 : List Pt := (67,115) :: v85
def v83 : List Pt := (66,84) :: v84
def v82 : List Pt := (66,72) :: v83
def v81 : List Pt := (65,124) :: v82
def v80 : List Pt := (65,46) :: v81
def v79 : List Pt := (64,49) :: v80
def v78 : List Pt := (64,33) :: v79
def v77 : List Pt := (63,97) :: v78
def v76 : List Pt := (63,28) :: v77
def v75 : List Pt := (62,116) :: v76
def v74 : List Pt := (62,36) :: v75
def v73 : List Pt := (61,125) :: v74
def v72 : List Pt := (61,122) :: v73
def v71 : List Pt := (60,68) :: v72
def v70 : List Pt := (60,47) :: v71
def v69 : List Pt := (59,82) :: v70
def v68 : List Pt := (59,81) :: v69
def v67 : List Pt := (58,40) :: v68
def v66 : List Pt := (57,51) :: v67
def v65 : List Pt := (56,70) :: v66
def v64 : List Pt := (56,63) :: v65
def v63 : List Pt := (55,108) :: v64
def v62 : List Pt := (55,82) :: v63
def v61 : List Pt := (54,35) :: v62
def v60 : List Pt := (54,33) :: v61
def v59 : List Pt := (53,74) :: v60
def v58 : List Pt := (53,39) :: v59
def v57 : List Pt := (52,121) :: v58
def v56 : List Pt := (52,110) :: v57
def v55 : List Pt := (51,96) :: v56
def v54 : List Pt := (51,80) :: v55
def v53 : List Pt := (50,113) :: v54
def v52 : List Pt := (50,41) :: v53
def v51 : List Pt := (49,89) :: v52
def v50 : List Pt := (49,37) :: v51
def v49 : List Pt := (48,106) :: v50
def v48 : List Pt := (48,68) :: v49
def v47 : List Pt := (47,93) :: v48
def v46 : List Pt := (47,48) :: v47
def v45 : List Pt := (46,109) :: v46
def v44 : List Pt := (46,88) :: v45
def v43 : List Pt := (45,55) :: v44
def v42 : List Pt := (45,29) :: v43
def v41 : List Pt := (44,114) :: v42
def v40 : List Pt := (44,46) :: v41
def v39 : List Pt := (43,52) :: v40
def v38 : List Pt := (43,32) :: v39
def v37 : List Pt := (42,74) :: v38
def v36 : List Pt := (42,34) :: v37
def v35 : List Pt := (41,103) :: v36
def v34 : List Pt := (41,30) :: v35
def v33 : List Pt := (40,95) :: v34
def v32 : List Pt := (40,50) :: v33
def v31 : List Pt := (39,100) :: v32
def v30 : List Pt := (39,44) :: v31
def v29 : List Pt := (38,67) :: v30
def v28 : List Pt := (38,35) :: v29
def v27 : List Pt := (37,104) :: v28
def v26 : List Pt := (37,62) :: v27
def v25 : List Pt := (36,91) :: v26
def v24 : List Pt := (35,115) :: v25
def v23 : List Pt := (35,99) :: v24
def v22 : List Pt := (34,111) :: v23
def v21 : List Pt := (34,83) :: v22
def v20 : List Pt := (33,99) :: v21
def v19 : List Pt := (33,89) :: v20
def v18 : List Pt := (32,110) :: v19
def v17 : List Pt := (32,52) :: v18
def v16 : List Pt := (31,84) :: v17
def v15 : List Pt := (31,61) :: v16
def v14 : List Pt := (30,112) :: v15
def v13 : List Pt := (30,76) :: v14
def v12 : List Pt := (29,108) :: v13
def v11 : List Pt := (29,65) :: v12
def v10 : List Pt := (28,90) :: v11
def v9 : List Pt := (28,61) :: v10
def v8 : List Pt := (27,75) :: v9
def v7 : List Pt := (27,67) :: v8
def v6 : List Pt := (57,57) :: v7
def v5 : List Pt := (96,96) :: v6
def v4 : List Pt := (26,95) :: v5
def v3 : List Pt := (58,26) :: v4
def v2 : List Pt := (127,58) :: v3
def v1 : List Pt := (95,127) :: v2
def v0 : List Pt := (1,151) :: v1
theorem h194 : tested v194 = true := by decide +kernel
theorem p193 : pairs (126,78) v194 = true := by decide +kernel
theorem h193 : tested v193 = true := (Bool.and_eq_true _ _).mpr ⟨p193, h194⟩
theorem p192 : pairs (125,92) v193 = true := by decide +kernel
theorem h192 : tested v192 = true := (Bool.and_eq_true _ _).mpr ⟨p192, h193⟩
theorem p191 : pairs (125,63) v192 = true := by decide +kernel
theorem h191 : tested v191 = true := (Bool.and_eq_true _ _).mpr ⟨p191, h192⟩
theorem p190 : pairs (124,88) v191 = true := by decide +kernel
theorem h190 : tested v190 = true := (Bool.and_eq_true _ _).mpr ⟨p190, h191⟩
theorem p189 : pairs (124,45) v190 = true := by decide +kernel
theorem h189 : tested v189 = true := (Bool.and_eq_true _ _).mpr ⟨p189, h190⟩
theorem p188 : pairs (123,77) v189 = true := by decide +kernel
theorem h188 : tested v188 = true := (Bool.and_eq_true _ _).mpr ⟨p188, h189⟩
theorem p187 : pairs (123,41) v188 = true := by decide +kernel
theorem h187 : tested v187 = true := (Bool.and_eq_true _ _).mpr ⟨p187, h188⟩
theorem p186 : pairs (122,92) v187 = true := by decide +kernel
theorem h186 : tested v186 = true := (Bool.and_eq_true _ _).mpr ⟨p186, h187⟩
theorem p185 : pairs (122,69) v186 = true := by decide +kernel
theorem h185 : tested v185 = true := (Bool.and_eq_true _ _).mpr ⟨p185, h186⟩
theorem p184 : pairs (121,101) v185 = true := by decide +kernel
theorem h184 : tested v184 = true := (Bool.and_eq_true _ _).mpr ⟨p184, h185⟩
theorem p183 : pairs (121,43) v184 = true := by decide +kernel
theorem h183 : tested v183 = true := (Bool.and_eq_true _ _).mpr ⟨p183, h184⟩
theorem p182 : pairs (120,64) v183 = true := by decide +kernel
theorem h182 : tested v182 = true := (Bool.and_eq_true _ _).mpr ⟨p182, h183⟩
theorem p181 : pairs (120,54) v182 = true := by decide +kernel
theorem h181 : tested v181 = true := (Bool.and_eq_true _ _).mpr ⟨p181, h182⟩
theorem p180 : pairs (119,70) v181 = true := by decide +kernel
theorem h180 : tested v180 = true := (Bool.and_eq_true _ _).mpr ⟨p180, h181⟩
theorem p179 : pairs (119,42) v180 = true := by decide +kernel
theorem h179 : tested v179 = true := (Bool.and_eq_true _ _).mpr ⟨p179, h180⟩
theorem p178 : pairs (118,54) v179 = true := by decide +kernel
theorem h178 : tested v178 = true := (Bool.and_eq_true _ _).mpr ⟨p178, h179⟩
theorem p177 : pairs (118,38) v178 = true := by decide +kernel
theorem h177 : tested v177 = true := (Bool.and_eq_true _ _).mpr ⟨p177, h178⟩
theorem p176 : pairs (117,62) v177 = true := by decide +kernel
theorem h176 : tested v176 = true := (Bool.and_eq_true _ _).mpr ⟨p176, h177⟩
theorem p175 : pairs (116,91) v176 = true := by decide +kernel
theorem h175 : tested v175 = true := (Bool.and_eq_true _ _).mpr ⟨p175, h176⟩
theorem p174 : pairs (116,49) v175 = true := by decide +kernel
theorem h174 : tested v174 = true := (Bool.and_eq_true _ _).mpr ⟨p174, h175⟩
theorem p173 : pairs (115,118) v174 = true := by decide +kernel
theorem h173 : tested v173 = true := (Bool.and_eq_true _ _).mpr ⟨p173, h174⟩
theorem p172 : pairs (115,86) v173 = true := by decide +kernel
theorem h172 : tested v172 = true := (Bool.and_eq_true _ _).mpr ⟨p172, h173⟩
theorem p171 : pairs (114,109) v172 = true := by decide +kernel
theorem h171 : tested v171 = true := (Bool.and_eq_true _ _).mpr ⟨p171, h172⟩
theorem p170 : pairs (114,53) v171 = true := by decide +kernel
theorem h170 : tested v170 = true := (Bool.and_eq_true _ _).mpr ⟨p170, h171⟩
theorem p169 : pairs (113,103) v170 = true := by decide +kernel
theorem h169 : tested v169 = true := (Bool.and_eq_true _ _).mpr ⟨p169, h170⟩
theorem p168 : pairs (113,58) v169 = true := by decide +kernel
theorem h168 : tested v168 = true := (Bool.and_eq_true _ _).mpr ⟨p168, h169⟩
theorem p167 : pairs (112,123) v168 = true := by decide +kernel
theorem h167 : tested v167 = true := (Bool.and_eq_true _ _).mpr ⟨p167, h168⟩
theorem p166 : pairs (112,50) v167 = true := by decide +kernel
theorem h166 : tested v166 = true := (Bool.and_eq_true _ _).mpr ⟨p166, h167⟩
theorem p165 : pairs (111,119) v166 = true := by decide +kernel
theorem h165 : tested v165 = true := (Bool.and_eq_true _ _).mpr ⟨p165, h166⟩
theorem p164 : pairs (111,79) v165 = true := by decide +kernel
theorem h164 : tested v164 = true := (Bool.and_eq_true _ _).mpr ⟨p164, h165⟩
theorem p163 : pairs (110,121) v164 = true := by decide +kernel
theorem h163 : tested v163 = true := (Bool.and_eq_true _ _).mpr ⟨p163, h164⟩
theorem p162 : pairs (110,101) v163 = true := by decide +kernel
theorem h162 : tested v162 = true := (Bool.and_eq_true _ _).mpr ⟨p162, h163⟩
theorem p161 : pairs (109,107) v162 = true := by decide +kernel
theorem h161 : tested v161 = true := (Bool.and_eq_true _ _).mpr ⟨p161, h162⟩
theorem p160 : pairs (109,39) v161 = true := by decide +kernel
theorem h160 : tested v160 = true := (Bool.and_eq_true _ _).mpr ⟨p160, h161⟩
theorem p159 : pairs (108,124) v160 = true := by decide +kernel
theorem h159 : tested v159 = true := (Bool.and_eq_true _ _).mpr ⟨p159, h160⟩
theorem p158 : pairs (108,98) v159 = true := by decide +kernel
theorem h158 : tested v158 = true := (Bool.and_eq_true _ _).mpr ⟨p158, h159⟩
theorem p157 : pairs (107,65) v158 = true := by decide +kernel
theorem h157 : tested v157 = true := (Bool.and_eq_true _ _).mpr ⟨p157, h158⟩
theorem p156 : pairs (107,44) v157 = true := by decide +kernel
theorem h156 : tested v156 = true := (Bool.and_eq_true _ _).mpr ⟨p156, h157⟩
theorem p155 : pairs (106,105) v156 = true := by decide +kernel
theorem h155 : tested v155 = true := (Bool.and_eq_true _ _).mpr ⟨p155, h156⟩
theorem p154 : pairs (106,60) v155 = true := by decide +kernel
theorem h154 : tested v154 = true := (Bool.and_eq_true _ _).mpr ⟨p154, h155⟩
theorem p153 : pairs (105,85) v154 = true := by decide +kernel
theorem h153 : tested v153 = true := (Bool.and_eq_true _ _).mpr ⟨p153, h154⟩
theorem p152 : pairs (105,47) v153 = true := by decide +kernel
theorem h152 : tested v152 = true := (Bool.and_eq_true _ _).mpr ⟨p152, h153⟩
theorem p151 : pairs (104,116) v152 = true := by decide +kernel
theorem h151 : tested v151 = true := (Bool.and_eq_true _ _).mpr ⟨p151, h152⟩
theorem p150 : pairs (104,64) v151 = true := by decide +kernel
theorem h150 : tested v150 = true := (Bool.and_eq_true _ _).mpr ⟨p150, h151⟩
theorem p149 : pairs (103,112) v150 = true := by decide +kernel
theorem h149 : tested v149 = true := (Bool.and_eq_true _ _).mpr ⟨p149, h150⟩
theorem p148 : pairs (103,40) v149 = true := by decide +kernel
theorem h148 : tested v148 = true := (Bool.and_eq_true _ _).mpr ⟨p148, h149⟩
theorem p147 : pairs (102,73) v148 = true := by decide +kernel
theorem h147 : tested v147 = true := (Bool.and_eq_true _ _).mpr ⟨p147, h148⟩
theorem p146 : pairs (102,57) v147 = true := by decide +kernel
theorem h146 : tested v146 = true := (Bool.and_eq_true _ _).mpr ⟨p146, h147⟩
theorem p145 : pairs (101,43) v146 = true := by decide +kernel
theorem h145 : tested v145 = true := (Bool.and_eq_true _ _).mpr ⟨p145, h146⟩
theorem p144 : pairs (101,32) v145 = true := by decide +kernel
theorem h144 : tested v144 = true := (Bool.and_eq_true _ _).mpr ⟨p144, h145⟩
theorem p143 : pairs (100,114) v144 = true := by decide +kernel
theorem h143 : tested v143 = true := (Bool.and_eq_true _ _).mpr ⟨p143, h144⟩
theorem p142 : pairs (100,79) v143 = true := by decide +kernel
theorem h142 : tested v142 = true := (Bool.and_eq_true _ _).mpr ⟨p142, h143⟩
theorem p141 : pairs (99,120) v142 = true := by decide +kernel
theorem h141 : tested v141 = true := (Bool.and_eq_true _ _).mpr ⟨p141, h142⟩
theorem p140 : pairs (99,118) v141 = true := by decide +kernel
theorem h140 : tested v140 = true := (Bool.and_eq_true _ _).mpr ⟨p140, h141⟩
theorem p139 : pairs (98,71) v140 = true := by decide +kernel
theorem h139 : tested v139 = true := (Bool.and_eq_true _ _).mpr ⟨p139, h140⟩
theorem p138 : pairs (98,45) v139 = true := by decide +kernel
theorem h138 : tested v138 = true := (Bool.and_eq_true _ _).mpr ⟨p138, h139⟩
theorem p137 : pairs (97,90) v138 = true := by decide +kernel
theorem h137 : tested v137 = true := (Bool.and_eq_true _ _).mpr ⟨p137, h138⟩
theorem p136 : pairs (97,83) v137 = true := by decide +kernel
theorem h136 : tested v136 = true := (Bool.and_eq_true _ _).mpr ⟨p136, h137⟩
theorem p135 : pairs (96,102) v136 = true := by decide +kernel
theorem h135 : tested v135 = true := (Bool.and_eq_true _ _).mpr ⟨p135, h136⟩
theorem p134 : pairs (95,113) v135 = true := by decide +kernel
theorem h134 : tested v134 = true := (Bool.and_eq_true _ _).mpr ⟨p134, h135⟩
theorem p133 : pairs (94,72) v134 = true := by decide +kernel
theorem h133 : tested v133 = true := (Bool.and_eq_true _ _).mpr ⟨p133, h134⟩
theorem p132 : pairs (94,71) v133 = true := by decide +kernel
theorem h132 : tested v132 = true := (Bool.and_eq_true _ _).mpr ⟨p132, h133⟩
theorem p131 : pairs (93,106) v132 = true := by decide +kernel
theorem h131 : tested v131 = true := (Bool.and_eq_true _ _).mpr ⟨p131, h132⟩
theorem p130 : pairs (93,85) v131 = true := by decide +kernel
theorem h130 : tested v130 = true := (Bool.and_eq_true _ _).mpr ⟨p130, h131⟩
theorem p129 : pairs (92,31) v130 = true := by decide +kernel
theorem h129 : tested v129 = true := (Bool.and_eq_true _ _).mpr ⟨p129, h130⟩
theorem p128 : pairs (92,28) v129 = true := by decide +kernel
theorem h128 : tested v128 = true := (Bool.and_eq_true _ _).mpr ⟨p128, h129⟩
theorem p127 : pairs (91,117) v128 = true := by decide +kernel
theorem h127 : tested v127 = true := (Bool.and_eq_true _ _).mpr ⟨p127, h128⟩
theorem p126 : pairs (91,37) v127 = true := by decide +kernel
theorem h126 : tested v126 = true := (Bool.and_eq_true _ _).mpr ⟨p126, h127⟩
theorem p125 : pairs (90,125) v126 = true := by decide +kernel
theorem h125 : tested v125 = true := (Bool.and_eq_true _ _).mpr ⟨p125, h126⟩
theorem p124 : pairs (90,56) v125 = true := by decide +kernel
theorem h124 : tested v124 = true := (Bool.and_eq_true _ _).mpr ⟨p124, h125⟩
theorem p123 : pairs (89,120) v124 = true := by decide +kernel
theorem h123 : tested v123 = true := (Bool.and_eq_true _ _).mpr ⟨p123, h124⟩
theorem p122 : pairs (89,104) v123 = true := by decide +kernel
theorem h122 : tested v122 = true := (Bool.and_eq_true _ _).mpr ⟨p122, h123⟩
theorem p121 : pairs (88,107) v122 = true := by decide +kernel
theorem h121 : tested v121 = true := (Bool.and_eq_true _ _).mpr ⟨p121, h122⟩
theorem p120 : pairs (88,29) v121 = true := by decide +kernel
theorem h120 : tested v120 = true := (Bool.and_eq_true _ _).mpr ⟨p120, h121⟩
theorem p119 : pairs (87,81) v120 = true := by decide +kernel
theorem h119 : tested v119 = true := (Bool.and_eq_true _ _).mpr ⟨p119, h120⟩
theorem p118 : pairs (87,69) v119 = true := by decide +kernel
theorem h118 : tested v118 = true := (Bool.and_eq_true _ _).mpr ⟨p118, h119⟩
theorem p117 : pairs (86,38) v118 = true := by decide +kernel
theorem h117 : tested v117 = true := (Bool.and_eq_true _ _).mpr ⟨p117, h118⟩
theorem p116 : pairs (86,27) v117 = true := by decide +kernel
theorem h116 : tested v116 = true := (Bool.and_eq_true _ _).mpr ⟨p116, h117⟩
theorem p115 : pairs (85,60) v116 = true := by decide +kernel
theorem h115 : tested v115 = true := (Bool.and_eq_true _ _).mpr ⟨p115, h116⟩
theorem p114 : pairs (85,48) v115 = true := by decide +kernel
theorem h114 : tested v114 = true := (Bool.and_eq_true _ _).mpr ⟨p114, h115⟩
theorem p113 : pairs (84,122) v114 = true := by decide +kernel
theorem h113 : tested v113 = true := (Bool.and_eq_true _ _).mpr ⟨p113, h114⟩
theorem p112 : pairs (84,87) v113 = true := by decide +kernel
theorem h112 : tested v112 = true := (Bool.and_eq_true _ _).mpr ⟨p112, h113⟩
theorem p111 : pairs (83,119) v112 = true := by decide +kernel
theorem h111 : tested v111 = true := (Bool.and_eq_true _ _).mpr ⟨p111, h112⟩
theorem p110 : pairs (83,56) v111 = true := by decide +kernel
theorem h110 : tested v110 = true := (Bool.and_eq_true _ _).mpr ⟨p110, h111⟩
theorem p109 : pairs (82,98) v110 = true := by decide +kernel
theorem h109 : tested v109 = true := (Bool.and_eq_true _ _).mpr ⟨p109, h110⟩
theorem p108 : pairs (82,94) v109 = true := by decide +kernel
theorem h108 : tested v108 = true := (Bool.and_eq_true _ _).mpr ⟨p108, h109⟩
theorem p107 : pairs (81,94) v108 = true := by decide +kernel
theorem h107 : tested v107 = true := (Bool.and_eq_true _ _).mpr ⟨p107, h108⟩
theorem p106 : pairs (81,66) v107 = true := by decide +kernel
theorem h106 : tested v106 = true := (Bool.and_eq_true _ _).mpr ⟨p106, h107⟩
theorem p105 : pairs (80,102) v106 = true := by decide +kernel
theorem h105 : tested v105 = true := (Bool.and_eq_true _ _).mpr ⟨p105, h106⟩
theorem p104 : pairs (79,53) v105 = true := by decide +kernel
theorem h104 : tested v104 = true := (Bool.and_eq_true _ _).mpr ⟨p104, h105⟩
theorem p103 : pairs (79,42) v104 = true := by decide +kernel
theorem h103 : tested v103 = true := (Bool.and_eq_true _ _).mpr ⟨p103, h104⟩
theorem p102 : pairs (78,27) v103 = true := by decide +kernel
theorem h102 : tested v102 = true := (Bool.and_eq_true _ _).mpr ⟨p102, h103⟩
theorem p101 : pairs (77,30) v102 = true := by decide +kernel
theorem h101 : tested v101 = true := (Bool.and_eq_true _ _).mpr ⟨p101, h102⟩
theorem p100 : pairs (76,123) v101 = true := by decide +kernel
theorem h100 : tested v100 = true := (Bool.and_eq_true _ _).mpr ⟨p100, h101⟩
theorem p99 : pairs (75,126) v100 = true := by decide +kernel
theorem h99 : tested v99 = true := (Bool.and_eq_true _ _).mpr ⟨p99, h100⟩
theorem p98 : pairs (74,111) v99 = true := by decide +kernel
theorem h98 : tested v98 = true := (Bool.and_eq_true _ _).mpr ⟨p98, h99⟩
theorem p97 : pairs (74,100) v98 = true := by decide +kernel
theorem h97 : tested v97 = true := (Bool.and_eq_true _ _).mpr ⟨p97, h98⟩
theorem p96 : pairs (73,51) v97 = true := by decide +kernel
theorem h96 : tested v96 = true := (Bool.and_eq_true _ _).mpr ⟨p96, h97⟩
theorem p95 : pairs (72,87) v96 = true := by decide +kernel
theorem h95 : tested v95 = true := (Bool.and_eq_true _ _).mpr ⟨p95, h96⟩
theorem p94 : pairs (72,59) v95 = true := by decide +kernel
theorem h94 : tested v94 = true := (Bool.and_eq_true _ _).mpr ⟨p94, h95⟩
theorem p93 : pairs (71,59) v94 = true := by decide +kernel
theorem h93 : tested v93 = true := (Bool.and_eq_true _ _).mpr ⟨p93, h94⟩
theorem p92 : pairs (71,55) v93 = true := by decide +kernel
theorem h92 : tested v92 = true := (Bool.and_eq_true _ _).mpr ⟨p92, h93⟩
theorem p91 : pairs (70,97) v92 = true := by decide +kernel
theorem h91 : tested v91 = true := (Bool.and_eq_true _ _).mpr ⟨p91, h92⟩
theorem p90 : pairs (70,34) v91 = true := by decide +kernel
theorem h90 : tested v90 = true := (Bool.and_eq_true _ _).mpr ⟨p90, h91⟩
theorem p89 : pairs (69,66) v90 = true := by decide +kernel
theorem h89 : tested v89 = true := (Bool.and_eq_true _ _).mpr ⟨p89, h90⟩
theorem p88 : pairs (69,31) v89 = true := by decide +kernel
theorem h88 : tested v88 = true := (Bool.and_eq_true _ _).mpr ⟨p88, h89⟩
theorem p87 : pairs (68,105) v88 = true := by decide +kernel
theorem h87 : tested v87 = true := (Bool.and_eq_true _ _).mpr ⟨p87, h88⟩
theorem p86 : pairs (68,93) v87 = true := by decide +kernel
theorem h86 : tested v86 = true := (Bool.and_eq_true _ _).mpr ⟨p86, h87⟩
theorem p85 : pairs (67,126) v86 = true := by decide +kernel
theorem h85 : tested v85 = true := (Bool.and_eq_true _ _).mpr ⟨p85, h86⟩
theorem p84 : pairs (67,115) v85 = true := by decide +kernel
theorem h84 : tested v84 = true := (Bool.and_eq_true _ _).mpr ⟨p84, h85⟩
theorem p83 : pairs (66,84) v84 = true := by decide +kernel
theorem h83 : tested v83 = true := (Bool.and_eq_true _ _).mpr ⟨p83, h84⟩
theorem p82 : pairs (66,72) v83 = true := by decide +kernel
theorem h82 : tested v82 = true := (Bool.and_eq_true _ _).mpr ⟨p82, h83⟩
theorem p81 : pairs (65,124) v82 = true := by decide +kernel
theorem h81 : tested v81 = true := (Bool.and_eq_true _ _).mpr ⟨p81, h82⟩
theorem p80 : pairs (65,46) v81 = true := by decide +kernel
theorem h80 : tested v80 = true := (Bool.and_eq_true _ _).mpr ⟨p80, h81⟩
theorem p79 : pairs (64,49) v80 = true := by decide +kernel
theorem h79 : tested v79 = true := (Bool.and_eq_true _ _).mpr ⟨p79, h80⟩
theorem p78 : pairs (64,33) v79 = true := by decide +kernel
theorem h78 : tested v78 = true := (Bool.and_eq_true _ _).mpr ⟨p78, h79⟩
theorem p77 : pairs (63,97) v78 = true := by decide +kernel
theorem h77 : tested v77 = true := (Bool.and_eq_true _ _).mpr ⟨p77, h78⟩
theorem p76 : pairs (63,28) v77 = true := by decide +kernel
theorem h76 : tested v76 = true := (Bool.and_eq_true _ _).mpr ⟨p76, h77⟩
theorem p75 : pairs (62,116) v76 = true := by decide +kernel
theorem h75 : tested v75 = true := (Bool.and_eq_true _ _).mpr ⟨p75, h76⟩
theorem p74 : pairs (62,36) v75 = true := by decide +kernel
theorem h74 : tested v74 = true := (Bool.and_eq_true _ _).mpr ⟨p74, h75⟩
theorem p73 : pairs (61,125) v74 = true := by decide +kernel
theorem h73 : tested v73 = true := (Bool.and_eq_true _ _).mpr ⟨p73, h74⟩
theorem p72 : pairs (61,122) v73 = true := by decide +kernel
theorem h72 : tested v72 = true := (Bool.and_eq_true _ _).mpr ⟨p72, h73⟩
theorem p71 : pairs (60,68) v72 = true := by decide +kernel
theorem h71 : tested v71 = true := (Bool.and_eq_true _ _).mpr ⟨p71, h72⟩
theorem p70 : pairs (60,47) v71 = true := by decide +kernel
theorem h70 : tested v70 = true := (Bool.and_eq_true _ _).mpr ⟨p70, h71⟩
theorem p69 : pairs (59,82) v70 = true := by decide +kernel
theorem h69 : tested v69 = true := (Bool.and_eq_true _ _).mpr ⟨p69, h70⟩
theorem p68 : pairs (59,81) v69 = true := by decide +kernel
theorem h68 : tested v68 = true := (Bool.and_eq_true _ _).mpr ⟨p68, h69⟩
theorem p67 : pairs (58,40) v68 = true := by decide +kernel
theorem h67 : tested v67 = true := (Bool.and_eq_true _ _).mpr ⟨p67, h68⟩
theorem p66 : pairs (57,51) v67 = true := by decide +kernel
theorem h66 : tested v66 = true := (Bool.and_eq_true _ _).mpr ⟨p66, h67⟩
theorem p65 : pairs (56,70) v66 = true := by decide +kernel
theorem h65 : tested v65 = true := (Bool.and_eq_true _ _).mpr ⟨p65, h66⟩
theorem p64 : pairs (56,63) v65 = true := by decide +kernel
theorem h64 : tested v64 = true := (Bool.and_eq_true _ _).mpr ⟨p64, h65⟩
theorem p63 : pairs (55,108) v64 = true := by decide +kernel
theorem h63 : tested v63 = true := (Bool.and_eq_true _ _).mpr ⟨p63, h64⟩
theorem p62 : pairs (55,82) v63 = true := by decide +kernel
theorem h62 : tested v62 = true := (Bool.and_eq_true _ _).mpr ⟨p62, h63⟩
theorem p61 : pairs (54,35) v62 = true := by decide +kernel
theorem h61 : tested v61 = true := (Bool.and_eq_true _ _).mpr ⟨p61, h62⟩
theorem p60 : pairs (54,33) v61 = true := by decide +kernel
theorem h60 : tested v60 = true := (Bool.and_eq_true _ _).mpr ⟨p60, h61⟩
theorem p59 : pairs (53,74) v60 = true := by decide +kernel
theorem h59 : tested v59 = true := (Bool.and_eq_true _ _).mpr ⟨p59, h60⟩
theorem p58 : pairs (53,39) v59 = true := by decide +kernel
theorem h58 : tested v58 = true := (Bool.and_eq_true _ _).mpr ⟨p58, h59⟩
theorem p57 : pairs (52,121) v58 = true := by decide +kernel
theorem h57 : tested v57 = true := (Bool.and_eq_true _ _).mpr ⟨p57, h58⟩
theorem p56 : pairs (52,110) v57 = true := by decide +kernel
theorem h56 : tested v56 = true := (Bool.and_eq_true _ _).mpr ⟨p56, h57⟩
theorem p55 : pairs (51,96) v56 = true := by decide +kernel
theorem h55 : tested v55 = true := (Bool.and_eq_true _ _).mpr ⟨p55, h56⟩
theorem p54 : pairs (51,80) v55 = true := by decide +kernel
theorem h54 : tested v54 = true := (Bool.and_eq_true _ _).mpr ⟨p54, h55⟩
theorem p53 : pairs (50,113) v54 = true := by decide +kernel
theorem h53 : tested v53 = true := (Bool.and_eq_true _ _).mpr ⟨p53, h54⟩
theorem p52 : pairs (50,41) v53 = true := by decide +kernel
theorem h52 : tested v52 = true := (Bool.and_eq_true _ _).mpr ⟨p52, h53⟩
theorem p51 : pairs (49,89) v52 = true := by decide +kernel
theorem h51 : tested v51 = true := (Bool.and_eq_true _ _).mpr ⟨p51, h52⟩
theorem p50 : pairs (49,37) v51 = true := by decide +kernel
theorem h50 : tested v50 = true := (Bool.and_eq_true _ _).mpr ⟨p50, h51⟩
theorem p49 : pairs (48,106) v50 = true := by decide +kernel
theorem h49 : tested v49 = true := (Bool.and_eq_true _ _).mpr ⟨p49, h50⟩
theorem p48 : pairs (48,68) v49 = true := by decide +kernel
theorem h48 : tested v48 = true := (Bool.and_eq_true _ _).mpr ⟨p48, h49⟩
theorem p47 : pairs (47,93) v48 = true := by decide +kernel
theorem h47 : tested v47 = true := (Bool.and_eq_true _ _).mpr ⟨p47, h48⟩
theorem p46 : pairs (47,48) v47 = true := by decide +kernel
theorem h46 : tested v46 = true := (Bool.and_eq_true _ _).mpr ⟨p46, h47⟩
theorem p45 : pairs (46,109) v46 = true := by decide +kernel
theorem h45 : tested v45 = true := (Bool.and_eq_true _ _).mpr ⟨p45, h46⟩
theorem p44 : pairs (46,88) v45 = true := by decide +kernel
theorem h44 : tested v44 = true := (Bool.and_eq_true _ _).mpr ⟨p44, h45⟩
theorem p43 : pairs (45,55) v44 = true := by decide +kernel
theorem h43 : tested v43 = true := (Bool.and_eq_true _ _).mpr ⟨p43, h44⟩
theorem p42 : pairs (45,29) v43 = true := by decide +kernel
theorem h42 : tested v42 = true := (Bool.and_eq_true _ _).mpr ⟨p42, h43⟩
theorem p41 : pairs (44,114) v42 = true := by decide +kernel
theorem h41 : tested v41 = true := (Bool.and_eq_true _ _).mpr ⟨p41, h42⟩
theorem p40 : pairs (44,46) v41 = true := by decide +kernel
theorem h40 : tested v40 = true := (Bool.and_eq_true _ _).mpr ⟨p40, h41⟩
theorem p39 : pairs (43,52) v40 = true := by decide +kernel
theorem h39 : tested v39 = true := (Bool.and_eq_true _ _).mpr ⟨p39, h40⟩
theorem p38 : pairs (43,32) v39 = true := by decide +kernel
theorem h38 : tested v38 = true := (Bool.and_eq_true _ _).mpr ⟨p38, h39⟩
theorem p37 : pairs (42,74) v38 = true := by decide +kernel
theorem h37 : tested v37 = true := (Bool.and_eq_true _ _).mpr ⟨p37, h38⟩
theorem p36 : pairs (42,34) v37 = true := by decide +kernel
theorem h36 : tested v36 = true := (Bool.and_eq_true _ _).mpr ⟨p36, h37⟩
theorem p35 : pairs (41,103) v36 = true := by decide +kernel
theorem h35 : tested v35 = true := (Bool.and_eq_true _ _).mpr ⟨p35, h36⟩
theorem p34 : pairs (41,30) v35 = true := by decide +kernel
theorem h34 : tested v34 = true := (Bool.and_eq_true _ _).mpr ⟨p34, h35⟩
theorem p33 : pairs (40,95) v34 = true := by decide +kernel
theorem h33 : tested v33 = true := (Bool.and_eq_true _ _).mpr ⟨p33, h34⟩
theorem p32 : pairs (40,50) v33 = true := by decide +kernel
theorem h32 : tested v32 = true := (Bool.and_eq_true _ _).mpr ⟨p32, h33⟩
theorem p31 : pairs (39,100) v32 = true := by decide +kernel
theorem h31 : tested v31 = true := (Bool.and_eq_true _ _).mpr ⟨p31, h32⟩
theorem p30 : pairs (39,44) v31 = true := by decide +kernel
theorem h30 : tested v30 = true := (Bool.and_eq_true _ _).mpr ⟨p30, h31⟩
theorem p29 : pairs (38,67) v30 = true := by decide +kernel
theorem h29 : tested v29 = true := (Bool.and_eq_true _ _).mpr ⟨p29, h30⟩
theorem p28 : pairs (38,35) v29 = true := by decide +kernel
theorem h28 : tested v28 = true := (Bool.and_eq_true _ _).mpr ⟨p28, h29⟩
theorem p27 : pairs (37,104) v28 = true := by decide +kernel
theorem h27 : tested v27 = true := (Bool.and_eq_true _ _).mpr ⟨p27, h28⟩
theorem p26 : pairs (37,62) v27 = true := by decide +kernel
theorem h26 : tested v26 = true := (Bool.and_eq_true _ _).mpr ⟨p26, h27⟩
theorem p25 : pairs (36,91) v26 = true := by decide +kernel
theorem h25 : tested v25 = true := (Bool.and_eq_true _ _).mpr ⟨p25, h26⟩
theorem p24 : pairs (35,115) v25 = true := by decide +kernel
theorem h24 : tested v24 = true := (Bool.and_eq_true _ _).mpr ⟨p24, h25⟩
theorem p23 : pairs (35,99) v24 = true := by decide +kernel
theorem h23 : tested v23 = true := (Bool.and_eq_true _ _).mpr ⟨p23, h24⟩
theorem p22 : pairs (34,111) v23 = true := by decide +kernel
theorem h22 : tested v22 = true := (Bool.and_eq_true _ _).mpr ⟨p22, h23⟩
theorem p21 : pairs (34,83) v22 = true := by decide +kernel
theorem h21 : tested v21 = true := (Bool.and_eq_true _ _).mpr ⟨p21, h22⟩
theorem p20 : pairs (33,99) v21 = true := by decide +kernel
theorem h20 : tested v20 = true := (Bool.and_eq_true _ _).mpr ⟨p20, h21⟩
theorem p19 : pairs (33,89) v20 = true := by decide +kernel
theorem h19 : tested v19 = true := (Bool.and_eq_true _ _).mpr ⟨p19, h20⟩
theorem p18 : pairs (32,110) v19 = true := by decide +kernel
theorem h18 : tested v18 = true := (Bool.and_eq_true _ _).mpr ⟨p18, h19⟩
theorem p17 : pairs (32,52) v18 = true := by decide +kernel
theorem h17 : tested v17 = true := (Bool.and_eq_true _ _).mpr ⟨p17, h18⟩
theorem p16 : pairs (31,84) v17 = true := by decide +kernel
theorem h16 : tested v16 = true := (Bool.and_eq_true _ _).mpr ⟨p16, h17⟩
theorem p15 : pairs (31,61) v16 = true := by decide +kernel
theorem h15 : tested v15 = true := (Bool.and_eq_true _ _).mpr ⟨p15, h16⟩
theorem p14 : pairs (30,112) v15 = true := by decide +kernel
theorem h14 : tested v14 = true := (Bool.and_eq_true _ _).mpr ⟨p14, h15⟩
theorem p13 : pairs (30,76) v14 = true := by decide +kernel
theorem h13 : tested v13 = true := (Bool.and_eq_true _ _).mpr ⟨p13, h14⟩
theorem p12 : pairs (29,108) v13 = true := by decide +kernel
theorem h12 : tested v12 = true := (Bool.and_eq_true _ _).mpr ⟨p12, h13⟩
theorem p11 : pairs (29,65) v12 = true := by decide +kernel
theorem h11 : tested v11 = true := (Bool.and_eq_true _ _).mpr ⟨p11, h12⟩
theorem p10 : pairs (28,90) v11 = true := by decide +kernel
theorem h10 : tested v10 = true := (Bool.and_eq_true _ _).mpr ⟨p10, h11⟩
theorem p9 : pairs (28,61) v10 = true := by decide +kernel
theorem h9 : tested v9 = true := (Bool.and_eq_true _ _).mpr ⟨p9, h10⟩
theorem p8 : pairs (27,75) v9 = true := by decide +kernel
theorem h8 : tested v8 = true := (Bool.and_eq_true _ _).mpr ⟨p8, h9⟩
theorem p7 : pairs (27,67) v8 = true := by decide +kernel
theorem h7 : tested v7 = true := (Bool.and_eq_true _ _).mpr ⟨p7, h8⟩
theorem p6 : pairs (57,57) v7 = true := by decide +kernel
theorem h6 : tested v6 = true := (Bool.and_eq_true _ _).mpr ⟨p6, h7⟩
theorem p5 : pairs (96,96) v6 = true := by decide +kernel
theorem h5 : tested v5 = true := (Bool.and_eq_true _ _).mpr ⟨p5, h6⟩
theorem p4 : pairs (26,95) v5 = true := by decide +kernel
theorem h4 : tested v4 = true := (Bool.and_eq_true _ _).mpr ⟨p4, h5⟩
theorem p3 : pairs (58,26) v4 = true := by decide +kernel
theorem h3 : tested v3 = true := (Bool.and_eq_true _ _).mpr ⟨p3, h4⟩
theorem p2 : pairs (127,58) v3 = true := by decide +kernel
theorem h2 : tested v2 = true := (Bool.and_eq_true _ _).mpr ⟨p2, h3⟩
theorem p1 : pairs (95,127) v2 = true := by decide +kernel
theorem h1 : tested v1 = true := (Bool.and_eq_true _ _).mpr ⟨p1, h2⟩
theorem p0 : pairs (1,151) v1 = true := by decide +kernel
theorem h0 : tested v0 = true := (Bool.and_eq_true _ _).mpr ⟨p0, h1⟩

def ex2 : List Pt := [(96,96),(57,57)]
theorem same100 : ex2 ++ core = v5 := by decide +kernel
theorem g100 : Good 100 ex2 := by
  unfold Good
  rw [same100]
  exact ⟨by decide +kernel, tested_sound _ h5,
    boxFits (a:=27) (b:=27) (by decide +kernel)⟩

def ex4 : List Pt := [(58,26),(26,95),(96,96),(57,57)]
theorem same101 : ex4 ++ core = v3 := by decide +kernel
theorem g101 : Good 101 ex4 := by
  unfold Good
  rw [same101]
  exact ⟨by decide +kernel, tested_sound _ h3,
    boxFits (a:=26) (b:=26) (by decide +kernel)⟩

def ex6 : List Pt := [(95,127),(127,58),(58,26),(26,95),(96,96),(57,57)]
theorem same102 : ex6 ++ core = v1 := by decide +kernel
theorem g102 : Good 102 ex6 := by
  unfold Good
  rw [same102]
  exact ⟨by decide +kernel, tested_sound _ h1,
    boxFits (a:=26) (b:=26) (by decide +kernel)⟩

def ex7 : List Pt := [(1,151),(95,127),(127,58),(58,26),(26,95),(96,96),(57,57)]
theorem same127 : ex7 ++ core = v0 := by decide +kernel
theorem g127 : Good 127 ex7 := by
  unfold Good
  rw [same127]
  exact ⟨by decide +kernel, tested_sound _ h0,
    boxFits (a:=1) (b:=26) (by decide +kernel)⟩
#print axioms g127
