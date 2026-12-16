import UCore
set_option maxHeartbeats 20000000
set_option maxRecDepth 20000
namespace SeedU

def v198 : List Pt := [(129,76)]
theorem h198 : tested v198 = true := by decide +kernel
def v197 : List Pt := (129,66) :: v198
theorem p197 : pairs (129,66) v198 = true := by decide +kernel
theorem h197 : tested v197 = true := (Bool.and_eq_true _ _).mpr ⟨p197, h198⟩
def v196 : List Pt := (128,96) :: v197
theorem p196 : pairs (128,96) v197 = true := by decide +kernel
theorem h196 : tested v196 = true := (Bool.and_eq_true _ _).mpr ⟨p196, h197⟩
def v195 : List Pt := (128,91) :: v196
theorem p195 : pairs (128,91) v196 = true := by decide +kernel
theorem h195 : tested v195 = true := (Bool.and_eq_true _ _).mpr ⟨p195, h196⟩
def v194 : List Pt := (127,103) :: v195
theorem p194 : pairs (127,103) v195 = true := by decide +kernel
theorem h194 : tested v194 = true := (Bool.and_eq_true _ _).mpr ⟨p194, h195⟩
def v193 : List Pt := (127,49) :: v194
theorem p193 : pairs (127,49) v194 = true := by decide +kernel
theorem h193 : tested v193 = true := (Bool.and_eq_true _ _).mpr ⟨p193, h194⟩
def v192 : List Pt := (126,96) :: v193
theorem p192 : pairs (126,96) v193 = true := by decide +kernel
theorem h192 : tested v192 = true := (Bool.and_eq_true _ _).mpr ⟨p192, h193⟩
def v191 : List Pt := (126,60) :: v192
theorem p191 : pairs (126,60) v192 = true := by decide +kernel
theorem h191 : tested v191 = true := (Bool.and_eq_true _ _).mpr ⟨p191, h192⟩
def v190 : List Pt := (125,72) :: v191
theorem p190 : pairs (125,72) v191 = true := by decide +kernel
theorem h190 : tested v190 = true := (Bool.and_eq_true _ _).mpr ⟨p190, h191⟩
def v189 : List Pt := (125,52) :: v190
theorem p189 : pairs (125,52) v190 = true := by decide +kernel
theorem h189 : tested v189 = true := (Bool.and_eq_true _ _).mpr ⟨p189, h190⟩
def v188 : List Pt := (124,109) :: v189
theorem p188 : pairs (124,109) v189 = true := by decide +kernel
theorem h188 : tested v188 = true := (Bool.and_eq_true _ _).mpr ⟨p188, h189⟩
def v187 : List Pt := (124,53) :: v188
theorem p187 : pairs (124,53) v188 = true := by decide +kernel
theorem h187 : tested v187 = true := (Bool.and_eq_true _ _).mpr ⟨p187, h188⟩
def v186 : List Pt := (123,110) :: v187
theorem p186 : pairs (123,110) v187 = true := by decide +kernel
theorem h186 : tested v186 = true := (Bool.and_eq_true _ _).mpr ⟨p186, h187⟩
def v185 : List Pt := (123,74) :: v186
theorem p185 : pairs (123,74) v186 = true := by decide +kernel
theorem h185 : tested v185 = true := (Bool.and_eq_true _ _).mpr ⟨p185, h186⟩
def v184 : List Pt := (122,89) :: v185
theorem p184 : pairs (122,89) v185 = true := by decide +kernel
theorem h184 : tested v184 = true := (Bool.and_eq_true _ _).mpr ⟨p184, h185⟩
def v183 : List Pt := (122,78) :: v184
theorem p183 : pairs (122,78) v184 = true := by decide +kernel
theorem h183 : tested v183 = true := (Bool.and_eq_true _ _).mpr ⟨p183, h184⟩
def v182 : List Pt := (121,119) :: v183
theorem p182 : pairs (121,119) v183 = true := by decide +kernel
theorem h182 : tested v182 = true := (Bool.and_eq_true _ _).mpr ⟨p182, h183⟩
def v181 : List Pt := (121,67) :: v182
theorem p181 : pairs (121,67) v182 = true := by decide +kernel
theorem h181 : tested v181 = true := (Bool.and_eq_true _ _).mpr ⟨p181, h182⟩
def v180 : List Pt := (120,94) :: v181
theorem p180 : pairs (120,94) v181 = true := by decide +kernel
theorem h180 : tested v180 = true := (Bool.and_eq_true _ _).mpr ⟨p180, h181⟩
def v179 : List Pt := (120,42) :: v180
theorem p179 : pairs (120,42) v180 = true := by decide +kernel
theorem h179 : tested v179 = true := (Bool.and_eq_true _ _).mpr ⟨p179, h180⟩
def v178 : List Pt := (119,75) :: v179
theorem p178 : pairs (119,75) v179 = true := by decide +kernel
theorem h178 : tested v178 = true := (Bool.and_eq_true _ _).mpr ⟨p178, h179⟩
def v177 : List Pt := (119,38) :: v178
theorem p177 : pairs (119,38) v178 = true := by decide +kernel
theorem h177 : tested v177 = true := (Bool.and_eq_true _ _).mpr ⟨p177, h178⟩
def v176 : List Pt := (118,109) :: v177
theorem p176 : pairs (118,109) v177 = true := by decide +kernel
theorem h176 : tested v176 = true := (Bool.and_eq_true _ _).mpr ⟨p176, h177⟩
def v175 : List Pt := (118,89) :: v176
theorem p175 : pairs (118,89) v176 = true := by decide +kernel
theorem h175 : tested v175 = true := (Bool.and_eq_true _ _).mpr ⟨p175, h176⟩
def v174 : List Pt := (117,120) :: v175
theorem p174 : pairs (117,120) v175 = true := by decide +kernel
theorem h174 : tested v174 = true := (Bool.and_eq_true _ _).mpr ⟨p174, h175⟩
def v173 : List Pt := (117,81) :: v174
theorem p173 : pairs (117,81) v174 = true := by decide +kernel
theorem h173 : tested v173 = true := (Bool.and_eq_true _ _).mpr ⟨p173, h174⟩
def v172 : List Pt := (116,47) :: v173
theorem p172 : pairs (116,47) v173 = true := by decide +kernel
theorem h172 : tested v172 = true := (Bool.and_eq_true _ _).mpr ⟨p172, h173⟩
def v171 : List Pt := (116,43) :: v172
theorem p171 : pairs (116,43) v172 = true := by decide +kernel
theorem h171 : tested v171 = true := (Bool.and_eq_true _ _).mpr ⟨p171, h172⟩
def v170 : List Pt := (115,113) :: v171
theorem p170 : pairs (115,113) v171 = true := by decide +kernel
theorem h170 : tested v170 = true := (Bool.and_eq_true _ _).mpr ⟨p170, h171⟩
def v169 : List Pt := (115,55) :: v170
theorem p169 : pairs (115,55) v170 = true := by decide +kernel
theorem h169 : tested v169 = true := (Bool.and_eq_true _ _).mpr ⟨p169, h170⟩
def v168 : List Pt := (114,64) :: v169
theorem p168 : pairs (114,64) v169 = true := by decide +kernel
theorem h168 : tested v168 = true := (Bool.and_eq_true _ _).mpr ⟨p168, h169⟩
def v167 : List Pt := (113,101) :: v168
theorem p167 : pairs (113,101) v168 = true := by decide +kernel
theorem h167 : tested v167 = true := (Bool.and_eq_true _ _).mpr ⟨p167, h168⟩
def v166 : List Pt := (113,44) :: v167
theorem p166 : pairs (113,44) v167 = true := by decide +kernel
theorem h166 : tested v166 = true := (Bool.and_eq_true _ _).mpr ⟨p166, h167⟩
def v165 : List Pt := (112,116) :: v166
theorem p165 : pairs (112,116) v166 = true := by decide +kernel
theorem h165 : tested v165 = true := (Bool.and_eq_true _ _).mpr ⟨p165, h166⟩
def v164 : List Pt := (112,75) :: v165
theorem p164 : pairs (112,75) v165 = true := by decide +kernel
theorem h164 : tested v164 = true := (Bool.and_eq_true _ _).mpr ⟨p164, h165⟩
def v163 : List Pt := (111,98) :: v164
theorem p163 : pairs (111,98) v164 = true := by decide +kernel
theorem h163 : tested v163 = true := (Bool.and_eq_true _ _).mpr ⟨p163, h164⟩
def v162 : List Pt := (111,69) :: v163
theorem p162 : pairs (111,69) v163 = true := by decide +kernel
theorem h162 : tested v162 = true := (Bool.and_eq_true _ _).mpr ⟨p162, h163⟩
def v161 : List Pt := (110,127) :: v162
theorem p161 : pairs (110,127) v162 = true := by decide +kernel
theorem h161 : tested v161 = true := (Bool.and_eq_true _ _).mpr ⟨p161, h162⟩
def v160 : List Pt := (110,36) :: v161
theorem p160 : pairs (110,36) v161 = true := by decide +kernel
theorem h160 : tested v160 = true := (Bool.and_eq_true _ _).mpr ⟨p160, h161⟩
def v159 : List Pt := (109,41) :: v160
theorem p159 : pairs (109,41) v160 = true := by decide +kernel
theorem h159 : tested v159 = true := (Bool.and_eq_true _ _).mpr ⟨p159, h160⟩
def v158 : List Pt := (109,35) :: v159
theorem p158 : pairs (109,35) v159 = true := by decide +kernel
theorem h158 : tested v158 = true := (Bool.and_eq_true _ _).mpr ⟨p158, h159⟩
def v157 : List Pt := (108,98) :: v158
theorem p157 : pairs (108,98) v158 = true := by decide +kernel
theorem h157 : tested v157 = true := (Bool.and_eq_true _ _).mpr ⟨p157, h158⟩
def v156 : List Pt := (108,77) :: v157
theorem p156 : pairs (108,77) v157 = true := by decide +kernel
theorem h156 : tested v156 = true := (Bool.and_eq_true _ _).mpr ⟨p156, h157⟩
def v155 : List Pt := (107,125) :: v156
theorem p155 : pairs (107,125) v156 = true := by decide +kernel
theorem h155 : tested v155 = true := (Bool.and_eq_true _ _).mpr ⟨p155, h156⟩
def v154 : List Pt := (107,53) :: v155
theorem p154 : pairs (107,53) v155 = true := by decide +kernel
theorem h154 : tested v154 = true := (Bool.and_eq_true _ _).mpr ⟨p154, h155⟩
def v153 : List Pt := (106,124) :: v154
theorem p153 : pairs (106,124) v154 = true := by decide +kernel
theorem h153 : tested v153 = true := (Bool.and_eq_true _ _).mpr ⟨p153, h154⟩
def v152 : List Pt := (106,107) :: v153
theorem p152 : pairs (106,107) v153 = true := by decide +kernel
theorem h152 : tested v152 = true := (Bool.and_eq_true _ _).mpr ⟨p152, h153⟩
def v151 : List Pt := (105,101) :: v152
theorem p151 : pairs (105,101) v152 = true := by decide +kernel
theorem h151 : tested v151 = true := (Bool.and_eq_true _ _).mpr ⟨p151, h152⟩
def v150 : List Pt := (105,77) :: v151
theorem p150 : pairs (105,77) v151 = true := by decide +kernel
theorem h150 : tested v150 = true := (Bool.and_eq_true _ _).mpr ⟨p150, h151⟩
def v149 : List Pt := (104,115) :: v150
theorem p149 : pairs (104,115) v150 = true := by decide +kernel
theorem h149 : tested v149 = true := (Bool.and_eq_true _ _).mpr ⟨p149, h150⟩
def v148 : List Pt := (104,64) :: v149
theorem p148 : pairs (104,64) v149 = true := by decide +kernel
theorem h148 : tested v148 = true := (Bool.and_eq_true _ _).mpr ⟨p148, h149⟩
def v147 : List Pt := (103,88) :: v148
theorem p147 : pairs (103,88) v148 = true := by decide +kernel
theorem h147 : tested v147 = true := (Bool.and_eq_true _ _).mpr ⟨p147, h148⟩
def v146 : List Pt := (103,32) :: v147
theorem p146 : pairs (103,32) v147 = true := by decide +kernel
theorem h146 : tested v146 = true := (Bool.and_eq_true _ _).mpr ⟨p146, h147⟩
def v145 : List Pt := (102,92) :: v146
theorem p145 : pairs (102,92) v146 = true := by decide +kernel
theorem h145 : tested v145 = true := (Bool.and_eq_true _ _).mpr ⟨p145, h146⟩
def v144 : List Pt := (102,62) :: v145
theorem p144 : pairs (102,62) v145 = true := by decide +kernel
theorem h144 : tested v144 = true := (Bool.and_eq_true _ _).mpr ⟨p144, h145⟩
def v143 : List Pt := (101,54) :: v144
theorem p143 : pairs (101,54) v144 = true := by decide +kernel
theorem h143 : tested v143 = true := (Bool.and_eq_true _ _).mpr ⟨p143, h144⟩
def v142 : List Pt := (101,46) :: v143
theorem p142 : pairs (101,46) v143 = true := by decide +kernel
theorem h142 : tested v142 = true := (Bool.and_eq_true _ _).mpr ⟨p142, h143⟩
def v141 : List Pt := (100,79) :: v142
theorem p141 : pairs (100,79) v142 = true := by decide +kernel
theorem h141 : tested v141 = true := (Bool.and_eq_true _ _).mpr ⟨p141, h142⟩
def v140 : List Pt := (99,126) :: v141
theorem p140 : pairs (99,126) v141 = true := by decide +kernel
theorem h140 : tested v140 = true := (Bool.and_eq_true _ _).mpr ⟨p140, h141⟩
def v139 : List Pt := (99,79) :: v140
theorem p139 : pairs (99,79) v140 = true := by decide +kernel
theorem h139 : tested v139 = true := (Bool.and_eq_true _ _).mpr ⟨p139, h140⟩
def v138 : List Pt := (98,51) :: v139
theorem p138 : pairs (98,51) v139 = true := by decide +kernel
theorem h138 : tested v138 = true := (Bool.and_eq_true _ _).mpr ⟨p138, h139⟩
def v137 : List Pt := (98,48) :: v138
theorem p137 : pairs (98,48) v138 = true := by decide +kernel
theorem h137 : tested v137 = true := (Bool.and_eq_true _ _).mpr ⟨p137, h138⟩
def v136 : List Pt := (97,102) :: v137
theorem p136 : pairs (97,102) v137 = true := by decide +kernel
theorem h136 : tested v136 = true := (Bool.and_eq_true _ _).mpr ⟨p136, h137⟩
def v135 : List Pt := (97,73) :: v136
theorem p135 : pairs (97,73) v136 = true := by decide +kernel
theorem h135 : tested v135 = true := (Bool.and_eq_true _ _).mpr ⟨p135, h136⟩
def v134 : List Pt := (96,33) :: v135
theorem p134 : pairs (96,33) v135 = true := by decide +kernel
theorem h134 : tested v134 = true := (Bool.and_eq_true _ _).mpr ⟨p134, h135⟩
def v133 : List Pt := (96,31) :: v134
theorem p133 : pairs (96,31) v134 = true := by decide +kernel
theorem h133 : tested v133 = true := (Bool.and_eq_true _ _).mpr ⟨p133, h134⟩
def v132 : List Pt := (95,114) :: v133
theorem p132 : pairs (95,114) v133 = true := by decide +kernel
theorem h132 : tested v132 = true := (Bool.and_eq_true _ _).mpr ⟨p132, h133⟩
def v131 : List Pt := (95,104) :: v132
theorem p131 : pairs (95,104) v132 = true := by decide +kernel
theorem h131 : tested v131 = true := (Bool.and_eq_true _ _).mpr ⟨p131, h132⟩
def v130 : List Pt := (94,87) :: v131
theorem p130 : pairs (94,87) v131 = true := by decide +kernel
theorem h130 : tested v130 = true := (Bool.and_eq_true _ _).mpr ⟨p130, h131⟩
def v129 : List Pt := (94,39) :: v130
theorem p129 : pairs (94,39) v130 = true := by decide +kernel
theorem h129 : tested v129 = true := (Bool.and_eq_true _ _).mpr ⟨p129, h130⟩
def v128 : List Pt := (93,129) :: v129
theorem p128 : pairs (93,129) v129 = true := by decide +kernel
theorem h128 : tested v128 = true := (Bool.and_eq_true _ _).mpr ⟨p128, h129⟩
def v127 : List Pt := (92,121) :: v128
theorem p127 : pairs (92,121) v128 = true := by decide +kernel
theorem h127 : tested v127 = true := (Bool.and_eq_true _ _).mpr ⟨p127, h128⟩
def v126 : List Pt := (92,57) :: v127
theorem p126 : pairs (92,57) v127 = true := by decide +kernel
theorem h126 : tested v126 = true := (Bool.and_eq_true _ _).mpr ⟨p126, h127⟩
def v125 : List Pt := (91,69) :: v126
theorem p125 : pairs (91,69) v126 = true := by decide +kernel
theorem h125 : tested v125 = true := (Bool.and_eq_true _ _).mpr ⟨p125, h126⟩
def v124 : List Pt := (91,31) :: v125
theorem p124 : pairs (91,31) v125 = true := by decide +kernel
theorem h124 : tested v124 = true := (Bool.and_eq_true _ _).mpr ⟨p124, h125⟩
def v123 : List Pt := (90,111) :: v124
theorem p123 : pairs (90,111) v124 = true := by decide +kernel
theorem h123 : tested v123 = true := (Bool.and_eq_true _ _).mpr ⟨p123, h124⟩
def v122 : List Pt := (90,91) :: v123
theorem p122 : pairs (90,91) v123 = true := by decide +kernel
theorem h122 : tested v122 = true := (Bool.and_eq_true _ _).mpr ⟨p122, h123⟩
def v121 : List Pt := (89,41) :: v122
theorem p121 : pairs (89,41) v122 = true := by decide +kernel
theorem h121 : tested v121 = true := (Bool.and_eq_true _ _).mpr ⟨p121, h122⟩
def v120 : List Pt := (89,37) :: v121
theorem p120 : pairs (89,37) v121 = true := by decide +kernel
theorem h120 : tested v120 = true := (Bool.and_eq_true _ _).mpr ⟨p120, h121⟩
def v119 : List Pt := (88,74) :: v120
theorem p119 : pairs (88,74) v120 = true := by decide +kernel
theorem h119 : tested v119 = true := (Bool.and_eq_true _ _).mpr ⟨p119, h120⟩
def v118 : List Pt := (88,56) :: v119
theorem p118 : pairs (88,56) v119 = true := by decide +kernel
theorem h118 : tested v118 = true := (Bool.and_eq_true _ _).mpr ⟨p118, h119⟩
def v117 : List Pt := (87,125) :: v118
theorem p117 : pairs (87,125) v118 = true := by decide +kernel
theorem h117 : tested v117 = true := (Bool.and_eq_true _ _).mpr ⟨p117, h118⟩
def v116 : List Pt := (87,65) :: v117
theorem p116 : pairs (87,65) v117 = true := by decide +kernel
theorem h116 : tested v116 = true := (Bool.and_eq_true _ _).mpr ⟨p116, h117⟩
def v115 : List Pt := (86,97) :: v116
theorem p115 : pairs (86,97) v116 = true := by decide +kernel
theorem h115 : tested v115 = true := (Bool.and_eq_true _ _).mpr ⟨p115, h116⟩
def v114 : List Pt := (85,123) :: v115
theorem p114 : pairs (85,123) v115 = true := by decide +kernel
theorem h114 : tested v114 = true := (Bool.and_eq_true _ _).mpr ⟨p114, h115⟩
def v113 : List Pt := (85,88) :: v114
theorem p113 : pairs (85,88) v114 = true := by decide +kernel
theorem h113 : tested v113 = true := (Bool.and_eq_true _ _).mpr ⟨p113, h114⟩
def v112 : List Pt := (84,119) :: v113
theorem p112 : pairs (84,119) v113 = true := by decide +kernel
theorem h112 : tested v112 = true := (Bool.and_eq_true _ _).mpr ⟨p112, h113⟩
def v111 : List Pt := (84,112) :: v112
theorem p111 : pairs (84,112) v112 = true := by decide +kernel
theorem h111 : tested v111 = true := (Bool.and_eq_true _ _).mpr ⟨p111, h112⟩
def v110 : List Pt := (83,129) :: v111
theorem p110 : pairs (83,129) v111 = true := by decide +kernel
theorem h110 : tested v110 = true := (Bool.and_eq_true _ _).mpr ⟨p110, h111⟩
def v109 : List Pt := (82,108) :: v110
theorem p109 : pairs (82,108) v110 = true := by decide +kernel
theorem h109 : tested v109 = true := (Bool.and_eq_true _ _).mpr ⟨p109, h110⟩
def v108 : List Pt := (82,105) :: v109
theorem p108 : pairs (82,105) v109 = true := by decide +kernel
theorem h108 : tested v108 = true := (Bool.and_eq_true _ _).mpr ⟨p108, h109⟩
def v107 : List Pt := (81,122) :: v108
theorem p107 : pairs (81,122) v108 = true := by decide +kernel
theorem h107 : tested v107 = true := (Bool.and_eq_true _ _).mpr ⟨p107, h108⟩
def v106 : List Pt := (81,42) :: v107
theorem p106 : pairs (81,42) v107 = true := by decide +kernel
theorem h106 : tested v106 = true := (Bool.and_eq_true _ _).mpr ⟨p106, h107⟩
def v105 : List Pt := (80,100) :: v106
theorem p105 : pairs (80,100) v106 = true := by decide +kernel
theorem h105 : tested v105 = true := (Bool.and_eq_true _ _).mpr ⟨p105, h106⟩
def v104 : List Pt := (80,99) :: v105
theorem p104 : pairs (80,99) v105 = true := by decide +kernel
theorem h104 : tested v104 = true := (Bool.and_eq_true _ _).mpr ⟨p104, h105⟩
def v103 : List Pt := (79,60) :: v104
theorem p103 : pairs (79,60) v104 = true := by decide +kernel
theorem h103 : tested v103 = true := (Bool.and_eq_true _ _).mpr ⟨p103, h104⟩
def v102 : List Pt := (79,59) :: v103
theorem p102 : pairs (79,59) v103 = true := by decide +kernel
theorem h102 : tested v102 = true := (Bool.and_eq_true _ _).mpr ⟨p102, h103⟩
def v101 : List Pt := (78,117) :: v102
theorem p101 : pairs (78,117) v102 = true := by decide +kernel
theorem h101 : tested v101 = true := (Bool.and_eq_true _ _).mpr ⟨p101, h102⟩
def v100 : List Pt := (78,37) :: v101
theorem p100 : pairs (78,37) v101 = true := by decide +kernel
theorem h100 : tested v100 = true := (Bool.and_eq_true _ _).mpr ⟨p100, h101⟩
def v99 : List Pt := (77,54) :: v100
theorem p99 : pairs (77,54) v100 = true := by decide +kernel
theorem h99 : tested v99 = true := (Bool.and_eq_true _ _).mpr ⟨p99, h100⟩
def v98 : List Pt := (77,51) :: v99
theorem p98 : pairs (77,51) v99 = true := by decide +kernel
theorem h98 : tested v98 = true := (Bool.and_eq_true _ _).mpr ⟨p98, h99⟩
def v97 : List Pt := (76,30) :: v98
theorem p97 : pairs (76,30) v98 = true := by decide +kernel
theorem h97 : tested v97 = true := (Bool.and_eq_true _ _).mpr ⟨p97, h98⟩
def v96 : List Pt := (75,47) :: v97
theorem p96 : pairs (75,47) v97 = true := by decide +kernel
theorem h96 : tested v96 = true := (Bool.and_eq_true _ _).mpr ⟨p96, h97⟩
def v95 : List Pt := (75,40) :: v96
theorem p95 : pairs (75,40) v96 = true := by decide +kernel
theorem h95 : tested v95 = true := (Bool.and_eq_true _ _).mpr ⟨p95, h96⟩
def v94 : List Pt := (74,71) :: v95
theorem p94 : pairs (74,71) v95 = true := by decide +kernel
theorem h94 : tested v94 = true := (Bool.and_eq_true _ _).mpr ⟨p94, h95⟩
def v93 : List Pt := (74,36) :: v94
theorem p93 : pairs (74,36) v94 = true := by decide +kernel
theorem h93 : tested v93 = true := (Bool.and_eq_true _ _).mpr ⟨p93, h94⟩
def v92 : List Pt := (73,62) :: v93
theorem p92 : pairs (73,62) v93 = true := by decide +kernel
theorem h92 : tested v92 = true := (Bool.and_eq_true _ _).mpr ⟨p92, h93⟩
def v91 : List Pt := (72,94) :: v92
theorem p91 : pairs (72,94) v92 = true := by decide +kernel
theorem h91 : tested v91 = true := (Bool.and_eq_true _ _).mpr ⟨p91, h92⟩
def v90 : List Pt := (72,34) :: v91
theorem p90 : pairs (72,34) v91 = true := by decide +kernel
theorem h90 : tested v90 = true := (Bool.and_eq_true _ _).mpr ⟨p90, h91⟩
def v89 : List Pt := (71,103) :: v90
theorem p89 : pairs (71,103) v90 = true := by decide +kernel
theorem h89 : tested v89 = true := (Bool.and_eq_true _ _).mpr ⟨p89, h90⟩
def v88 : List Pt := (71,85) :: v89
theorem p88 : pairs (71,85) v89 = true := by decide +kernel
theorem h88 : tested v88 = true := (Bool.and_eq_true _ _).mpr ⟨p88, h89⟩
def v87 : List Pt := (70,122) :: v88
theorem p87 : pairs (70,122) v88 = true := by decide +kernel
theorem h87 : tested v87 = true := (Bool.and_eq_true _ _).mpr ⟨p87, h88⟩
def v86 : List Pt := (70,118) :: v87
theorem p86 : pairs (70,118) v87 = true := by decide +kernel
theorem h86 : tested v86 = true := (Bool.and_eq_true _ _).mpr ⟨p86, h87⟩
def v85 : List Pt := (69,68) :: v86
theorem p85 : pairs (69,68) v86 = true := by decide +kernel
theorem h85 : tested v85 = true := (Bool.and_eq_true _ _).mpr ⟨p85, h86⟩
def v84 : List Pt := (69,48) :: v85
theorem p84 : pairs (69,48) v85 = true := by decide +kernel
theorem h84 : tested v84 = true := (Bool.and_eq_true _ _).mpr ⟨p84, h85⟩
def v83 : List Pt := (68,128) :: v84
theorem p83 : pairs (68,128) v84 = true := by decide +kernel
theorem h83 : tested v83 = true := (Bool.and_eq_true _ _).mpr ⟨p83, h84⟩
def v82 : List Pt := (68,90) :: v83
theorem p82 : pairs (68,90) v83 = true := by decide +kernel
theorem h82 : tested v82 = true := (Bool.and_eq_true _ _).mpr ⟨p82, h83⟩
def v81 : List Pt := (67,102) :: v82
theorem p81 : pairs (67,102) v82 = true := by decide +kernel
theorem h81 : tested v81 = true := (Bool.and_eq_true _ _).mpr ⟨p81, h82⟩
def v80 : List Pt := (67,38) :: v81
theorem p80 : pairs (67,38) v81 = true := by decide +kernel
theorem h80 : tested v80 = true := (Bool.and_eq_true _ _).mpr ⟨p80, h81⟩
def v79 : List Pt := (66,30) :: v80
theorem p79 : pairs (66,30) v80 = true := by decide +kernel
theorem h79 : tested v79 = true := (Bool.and_eq_true _ _).mpr ⟨p79, h80⟩
def v78 : List Pt := (65,120) :: v79
theorem p78 : pairs (65,120) v79 = true := by decide +kernel
theorem h78 : tested v78 = true := (Bool.and_eq_true _ _).mpr ⟨p78, h79⟩
def v77 : List Pt := (65,72) :: v78
theorem p77 : pairs (65,72) v78 = true := by decide +kernel
theorem h77 : tested v77 = true := (Bool.and_eq_true _ _).mpr ⟨p77, h78⟩
def v76 : List Pt := (64,55) :: v77
theorem p76 : pairs (64,55) v77 = true := by decide +kernel
theorem h76 : tested v76 = true := (Bool.and_eq_true _ _).mpr ⟨p76, h77⟩
def v75 : List Pt := (64,45) :: v76
theorem p75 : pairs (64,45) v76 = true := by decide +kernel
theorem h75 : tested v75 = true := (Bool.and_eq_true _ _).mpr ⟨p75, h76⟩
def v74 : List Pt := (63,128) :: v75
theorem p74 : pairs (63,128) v75 = true := by decide +kernel
theorem h74 : tested v74 = true := (Bool.and_eq_true _ _).mpr ⟨p74, h75⟩
def v73 : List Pt := (63,126) :: v74
theorem p73 : pairs (63,126) v74 = true := by decide +kernel
theorem h73 : tested v73 = true := (Bool.and_eq_true _ _).mpr ⟨p73, h74⟩
def v72 : List Pt := (62,86) :: v73
theorem p72 : pairs (62,86) v73 = true := by decide +kernel
theorem h72 : tested v72 = true := (Bool.and_eq_true _ _).mpr ⟨p72, h73⟩
def v71 : List Pt := (62,57) :: v72
theorem p71 : pairs (62,57) v72 = true := by decide +kernel
theorem h71 : tested v71 = true := (Bool.and_eq_true _ _).mpr ⟨p71, h72⟩
def v70 : List Pt := (61,111) :: v71
theorem p70 : pairs (61,111) v71 = true := by decide +kernel
theorem h70 : tested v70 = true := (Bool.and_eq_true _ _).mpr ⟨p70, h71⟩
def v69 : List Pt := (61,108) :: v70
theorem p69 : pairs (61,108) v70 = true := by decide +kernel
theorem h69 : tested v69 = true := (Bool.and_eq_true _ _).mpr ⟨p69, h70⟩
def v68 : List Pt := (60,80) :: v69
theorem p68 : pairs (60,80) v69 = true := by decide +kernel
theorem h68 : tested v68 = true := (Bool.and_eq_true _ _).mpr ⟨p68, h69⟩
def v67 : List Pt := (60,33) :: v68
theorem p67 : pairs (60,33) v68 = true := by decide +kernel
theorem h67 : tested v67 = true := (Bool.and_eq_true _ _).mpr ⟨p67, h68⟩
def v66 : List Pt := (59,80) :: v67
theorem p66 : pairs (59,80) v67 = true := by decide +kernel
theorem h66 : tested v66 = true := (Bool.and_eq_true _ _).mpr ⟨p66, h67⟩
def v65 : List Pt := (58,113) :: v66
theorem p65 : pairs (58,113) v66 = true := by decide +kernel
theorem h65 : tested v65 = true := (Bool.and_eq_true _ _).mpr ⟨p65, h66⟩
def v64 : List Pt := (58,105) :: v65
theorem p64 : pairs (58,105) v65 = true := by decide +kernel
theorem h64 : tested v64 = true := (Bool.and_eq_true _ _).mpr ⟨p64, h65⟩
def v63 : List Pt := (57,97) :: v64
theorem p63 : pairs (57,97) v64 = true := by decide +kernel
theorem h63 : tested v63 = true := (Bool.and_eq_true _ _).mpr ⟨p63, h64⟩
def v62 : List Pt := (57,67) :: v63
theorem p62 : pairs (57,67) v63 = true := by decide +kernel
theorem h62 : tested v62 = true := (Bool.and_eq_true _ _).mpr ⟨p62, h63⟩
def v61 : List Pt := (56,127) :: v62
theorem p61 : pairs (56,127) v62 = true := by decide +kernel
theorem h61 : tested v61 = true := (Bool.and_eq_true _ _).mpr ⟨p61, h62⟩
def v60 : List Pt := (56,71) :: v61
theorem p60 : pairs (56,71) v61 = true := by decide +kernel
theorem h60 : tested v60 = true := (Bool.and_eq_true _ _).mpr ⟨p60, h61⟩
def v59 : List Pt := (55,95) :: v60
theorem p59 : pairs (55,95) v60 = true := by decide +kernel
theorem h59 : tested v59 = true := (Bool.and_eq_true _ _).mpr ⟨p59, h60⟩
def v58 : List Pt := (55,44) :: v59
theorem p58 : pairs (55,44) v59 = true := by decide +kernel
theorem h58 : tested v58 = true := (Bool.and_eq_true _ _).mpr ⟨p58, h59⟩
def v57 : List Pt := (54,82) :: v58
theorem p57 : pairs (54,82) v58 = true := by decide +kernel
theorem h57 : tested v57 = true := (Bool.and_eq_true _ _).mpr ⟨p57, h58⟩
def v56 : List Pt := (54,58) :: v57
theorem p56 : pairs (54,58) v57 = true := by decide +kernel
theorem h56 : tested v56 = true := (Bool.and_eq_true _ _).mpr ⟨p56, h57⟩
def v55 : List Pt := (53,52) :: v56
theorem p55 : pairs (53,52) v56 = true := by decide +kernel
theorem h55 : tested v55 = true := (Bool.and_eq_true _ _).mpr ⟨p55, h56⟩
def v54 : List Pt := (53,35) :: v55
theorem p54 : pairs (53,35) v55 = true := by decide +kernel
theorem h54 : tested v54 = true := (Bool.and_eq_true _ _).mpr ⟨p54, h55⟩
def v53 : List Pt := (52,106) :: v54
theorem p53 : pairs (52,106) v54 = true := by decide +kernel
theorem h53 : tested v53 = true := (Bool.and_eq_true _ _).mpr ⟨p53, h54⟩
def v52 : List Pt := (52,34) :: v53
theorem p52 : pairs (52,34) v53 = true := by decide +kernel
theorem h52 : tested v52 = true := (Bool.and_eq_true _ _).mpr ⟨p52, h53⟩
def v51 : List Pt := (51,82) :: v52
theorem p51 : pairs (51,82) v52 = true := by decide +kernel
theorem h51 : tested v51 = true := (Bool.and_eq_true _ _).mpr ⟨p51, h52⟩
def v50 : List Pt := (51,61) :: v51
theorem p50 : pairs (51,61) v51 = true := by decide +kernel
theorem h50 : tested v50 = true := (Bool.and_eq_true _ _).mpr ⟨p50, h51⟩
def v49 : List Pt := (50,124) :: v50
theorem p49 : pairs (50,124) v50 = true := by decide +kernel
theorem h49 : tested v49 = true := (Bool.and_eq_true _ _).mpr ⟨p49, h50⟩
def v48 : List Pt := (50,118) :: v49
theorem p48 : pairs (50,118) v49 = true := by decide +kernel
theorem h48 : tested v48 = true := (Bool.and_eq_true _ _).mpr ⟨p48, h49⟩
def v47 : List Pt := (49,123) :: v48
theorem p47 : pairs (49,123) v48 = true := by decide +kernel
theorem h47 : tested v47 = true := (Bool.and_eq_true _ _).mpr ⟨p47, h48⟩
def v46 : List Pt := (49,32) :: v47
theorem p46 : pairs (49,32) v47 = true := by decide +kernel
theorem h46 : tested v46 = true := (Bool.and_eq_true _ _).mpr ⟨p46, h47⟩
def v45 : List Pt := (48,90) :: v46
theorem p45 : pairs (48,90) v46 = true := by decide +kernel
theorem h45 : tested v45 = true := (Bool.and_eq_true _ _).mpr ⟨p45, h46⟩
def v44 : List Pt := (48,61) :: v45
theorem p44 : pairs (48,61) v45 = true := by decide +kernel
theorem h44 : tested v44 = true := (Bool.and_eq_true _ _).mpr ⟨p44, h45⟩
def v43 : List Pt := (47,84) :: v44
theorem p43 : pairs (47,84) v44 = true := by decide +kernel
theorem h43 : tested v43 = true := (Bool.and_eq_true _ _).mpr ⟨p43, h44⟩
def v42 : List Pt := (47,43) :: v43
theorem p42 : pairs (47,43) v43 = true := by decide +kernel
theorem h42 : tested v42 = true := (Bool.and_eq_true _ _).mpr ⟨p42, h43⟩
def v41 : List Pt := (46,115) :: v42
theorem p41 : pairs (46,115) v42 = true := by decide +kernel
theorem h41 : tested v41 = true := (Bool.and_eq_true _ _).mpr ⟨p41, h42⟩
def v40 : List Pt := (46,58) :: v41
theorem p40 : pairs (46,58) v41 = true := by decide +kernel
theorem h40 : tested v40 = true := (Bool.and_eq_true _ _).mpr ⟨p40, h41⟩
def v39 : List Pt := (45,95) :: v40
theorem p39 : pairs (45,95) v40 = true := by decide +kernel
theorem h39 : tested v39 = true := (Bool.and_eq_true _ _).mpr ⟨p39, h40⟩
def v38 : List Pt := (44,104) :: v39
theorem p38 : pairs (44,104) v39 = true := by decide +kernel
theorem h38 : tested v38 = true := (Bool.and_eq_true _ _).mpr ⟨p38, h39⟩
def v37 : List Pt := (44,46) :: v38
theorem p37 : pairs (44,46) v38 = true := by decide +kernel
theorem h37 : tested v37 = true := (Bool.and_eq_true _ _).mpr ⟨p37, h38⟩
def v36 : List Pt := (43,116) :: v37
theorem p36 : pairs (43,116) v37 = true := by decide +kernel
theorem h36 : tested v36 = true := (Bool.and_eq_true _ _).mpr ⟨p36, h37⟩
def v35 : List Pt := (43,112) :: v36
theorem p35 : pairs (43,112) v36 = true := by decide +kernel
theorem h35 : tested v35 = true := (Bool.and_eq_true _ _).mpr ⟨p35, h36⟩
def v34 : List Pt := (42,78) :: v35
theorem p34 : pairs (42,78) v35 = true := by decide +kernel
theorem h34 : tested v34 = true := (Bool.and_eq_true _ _).mpr ⟨p34, h35⟩
def v33 : List Pt := (42,39) :: v34
theorem p33 : pairs (42,39) v34 = true := by decide +kernel
theorem h33 : tested v33 = true := (Bool.and_eq_true _ _).mpr ⟨p33, h34⟩
def v32 : List Pt := (41,70) :: v33
theorem p32 : pairs (41,70) v33 = true := by decide +kernel
theorem h32 : tested v32 = true := (Bool.and_eq_true _ _).mpr ⟨p32, h33⟩
def v31 : List Pt := (41,50) :: v32
theorem p31 : pairs (41,50) v32 = true := by decide +kernel
theorem h31 : tested v31 = true := (Bool.and_eq_true _ _).mpr ⟨p31, h32⟩
def v30 : List Pt := (40,121) :: v31
theorem p30 : pairs (40,121) v31 = true := by decide +kernel
theorem h30 : tested v30 = true := (Bool.and_eq_true _ _).mpr ⟨p30, h31⟩
def v29 : List Pt := (40,84) :: v30
theorem p29 : pairs (40,84) v30 = true := by decide +kernel
theorem h29 : tested v29 = true := (Bool.and_eq_true _ _).mpr ⟨p29, h30⟩
def v28 : List Pt := (39,117) :: v29
theorem p28 : pairs (39,117) v29 = true := by decide +kernel
theorem h28 : tested v28 = true := (Bool.and_eq_true _ _).mpr ⟨p28, h29⟩
def v27 : List Pt := (39,65) :: v28
theorem p27 : pairs (39,65) v28 = true := by decide +kernel
theorem h27 : tested v27 = true := (Bool.and_eq_true _ _).mpr ⟨p27, h28⟩
def v26 : List Pt := (38,92) :: v27
theorem p26 : pairs (38,92) v27 = true := by decide +kernel
theorem h26 : tested v26 = true := (Bool.and_eq_true _ _).mpr ⟨p26, h27⟩
def v25 : List Pt := (38,40) :: v26
theorem p25 : pairs (38,40) v26 = true := by decide +kernel
theorem h25 : tested v25 = true := (Bool.and_eq_true _ _).mpr ⟨p25, h26⟩
def v24 : List Pt := (37,81) :: v25
theorem p24 : pairs (37,81) v25 = true := by decide +kernel
theorem h24 : tested v24 = true := (Bool.and_eq_true _ _).mpr ⟨p24, h25⟩
def v23 : List Pt := (37,70) :: v24
theorem p23 : pairs (37,70) v24 = true := by decide +kernel
theorem h23 : tested v23 = true := (Bool.and_eq_true _ _).mpr ⟨p23, h24⟩
def v22 : List Pt := (36,85) :: v23
theorem p22 : pairs (36,85) v23 = true := by decide +kernel
theorem h22 : tested v22 = true := (Bool.and_eq_true _ _).mpr ⟨p22, h23⟩
def v21 : List Pt := (36,49) :: v22
theorem p21 : pairs (36,49) v22 = true := by decide +kernel
theorem h21 : tested v21 = true := (Bool.and_eq_true _ _).mpr ⟨p21, h22⟩
def v20 : List Pt := (35,106) :: v21
theorem p20 : pairs (35,106) v21 = true := by decide +kernel
theorem h20 : tested v20 = true := (Bool.and_eq_true _ _).mpr ⟨p20, h21⟩
def v19 : List Pt := (35,50) :: v20
theorem p19 : pairs (35,50) v20 = true := by decide +kernel
theorem h19 : tested v19 = true := (Bool.and_eq_true _ _).mpr ⟨p19, h20⟩
def v18 : List Pt := (34,107) :: v19
theorem p18 : pairs (34,107) v19 = true := by decide +kernel
theorem h18 : tested v18 = true := (Bool.and_eq_true _ _).mpr ⟨p18, h19⟩
def v17 : List Pt := (34,87) :: v18
theorem p17 : pairs (34,87) v18 = true := by decide +kernel
theorem h17 : tested v17 = true := (Bool.and_eq_true _ _).mpr ⟨p17, h18⟩
def v16 : List Pt := (33,99) :: v17
theorem p16 : pairs (33,99) v17 = true := by decide +kernel
theorem h16 : tested v16 = true := (Bool.and_eq_true _ _).mpr ⟨p16, h17⟩
def v15 : List Pt := (33,63) :: v16
theorem p15 : pairs (33,63) v16 = true := by decide +kernel
theorem h15 : tested v15 = true := (Bool.and_eq_true _ _).mpr ⟨p15, h16⟩
def v14 : List Pt := (32,110) :: v15
theorem p14 : pairs (32,110) v15 = true := by decide +kernel
theorem h14 : tested v14 = true := (Bool.and_eq_true _ _).mpr ⟨p14, h15⟩
def v13 : List Pt := (32,56) :: v14
theorem p13 : pairs (32,56) v14 = true := by decide +kernel
theorem h13 : tested v13 = true := (Bool.and_eq_true _ _).mpr ⟨p13, h14⟩
def v12 : List Pt := (31,68) :: v13
theorem p12 : pairs (31,68) v13 = true := by decide +kernel
theorem h12 : tested v12 = true := (Bool.and_eq_true _ _).mpr ⟨p12, h13⟩
def v11 : List Pt := (31,63) :: v12
theorem p11 : pairs (31,63) v12 = true := by decide +kernel
theorem h11 : tested v11 = true := (Bool.and_eq_true _ _).mpr ⟨p11, h12⟩
def v10 : List Pt := (30,93) :: v11
theorem p10 : pairs (30,93) v11 = true := by decide +kernel
theorem h10 : tested v10 = true := (Bool.and_eq_true _ _).mpr ⟨p10, h11⟩
def v9 : List Pt := (30,83) :: v10
theorem p9 : pairs (30,83) v10 = true := by decide +kernel
theorem h9 : tested v9 = true := (Bool.and_eq_true _ _).mpr ⟨p9, h10⟩
def v8 : List Pt := (150,150) :: v9
theorem p8 : pairs (150,150) v9 = true := by decide +kernel
theorem h8 : tested v8 = true := (Bool.and_eq_true _ _).mpr ⟨p8, h9⟩
def v7 : List Pt := (153,146) :: v8
theorem p7 : pairs (153,146) v8 = true := by decide +kernel
theorem h7 : tested v7 = true := (Bool.and_eq_true _ _).mpr ⟨p7, h8⟩
def v6 : List Pt := (45,155) :: v7
theorem p6 : pairs (45,155) v7 = true := by decide +kernel
theorem h6 : tested v6 = true := (Bool.and_eq_true _ _).mpr ⟨p6, h7⟩
def v5 : List Pt := (155,114) :: v6
theorem p5 : pairs (155,114) v6 = true := by decide +kernel
theorem h5 : tested v5 = true := (Bool.and_eq_true _ _).mpr ⟨p5, h6⟩
def v4 : List Pt := (100,156) :: v5
theorem p4 : pairs (100,156) v5 = true := by decide +kernel
theorem h4 : tested v4 = true := (Bool.and_eq_true _ _).mpr ⟨p4, h5⟩
def v3 : List Pt := (156,59) :: v4
theorem p3 : pairs (156,59) v4 = true := by decide +kernel
theorem h3 : tested v3 = true := (Bool.and_eq_true _ _).mpr ⟨p3, h4⟩
def v2 : List Pt := (152,157) :: v3
theorem p2 : pairs (152,157) v3 = true := by decide +kernel
theorem h2 : tested v2 = true := (Bool.and_eq_true _ _).mpr ⟨p2, h3⟩
def v1 : List Pt := (83,159) :: v2
theorem p1 : pairs (83,159) v2 = true := by decide +kernel
theorem h1 : tested v1 = true := (Bool.and_eq_true _ _).mpr ⟨p1, h2⟩
def v0 : List Pt := (159,76) :: v1
theorem p0 : pairs (159,76) v1 = true := by decide +kernel
theorem h0 : tested v0 = true := (Bool.and_eq_true _ _).mpr ⟨p0, h1⟩

def ext100 : List Pt := []
theorem link100 : ext100 ++ core = v9 := by decide +kernel
theorem good100 : Good 100 ext100 := by
  unfold Good
  rw [link100]
  exact ⟨by decide +kernel, tested_sound _ h9, boxFits (a:=30) (b:=30) (by decide +kernel)⟩

def ext121 : List Pt := [(150,150)]
theorem link121 : ext121 ++ core = v8 := by decide +kernel
theorem good121 : Good 121 ext121 := by
  unfold Good
  rw [link121]
  exact ⟨by decide +kernel, tested_sound _ h8, boxFits (a:=30) (b:=30) (by decide +kernel)⟩

def ext124 : List Pt := [(153,146),(150,150)]
theorem link124 : ext124 ++ core = v7 := by decide +kernel
theorem good124 : Good 124 ext124 := by
  unfold Good
  rw [link124]
  exact ⟨by decide +kernel, tested_sound _ h7, boxFits (a:=30) (b:=30) (by decide +kernel)⟩

def ext126 : List Pt := [(155,114),(45,155),(153,146),(150,150)]
theorem link126 : ext126 ++ core = v5 := by decide +kernel
theorem good126 : Good 126 ext126 := by
  unfold Good
  rw [link126]
  exact ⟨by decide +kernel, tested_sound _ h5, boxFits (a:=30) (b:=30) (by decide +kernel)⟩

def ext127 : List Pt := [(156,59),(100,156),(155,114),(45,155),(153,146),(150,150)]
theorem link127 : ext127 ++ core = v3 := by decide +kernel
theorem good127 : Good 127 ext127 := by
  unfold Good
  rw [link127]
  exact ⟨by decide +kernel, tested_sound _ h3, boxFits (a:=30) (b:=30) (by decide +kernel)⟩

def ext128 : List Pt := [(152,157),(156,59),(100,156),(155,114),(45,155),(153,146),(150,150)]
theorem link128 : ext128 ++ core = v2 := by decide +kernel
theorem good128 : Good 128 ext128 := by
  unfold Good
  rw [link128]
  exact ⟨by decide +kernel, tested_sound _ h2, boxFits (a:=30) (b:=30) (by decide +kernel)⟩

def ext130 : List Pt := [(159,76),(83,159),(152,157),(156,59),(100,156),(155,114),(45,155),(153,146),(150,150)]
theorem link130 : ext130 ++ core = v0 := by decide +kernel
theorem good130 : Good 130 ext130 := by
  unfold Good
  rw [link130]
  exact ⟨by decide +kernel, tested_sound _ h0, boxFits (a:=30) (b:=30) (by decide +kernel)⟩
#print axioms good130
end SeedU
