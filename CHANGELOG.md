# Research snapshots

## 2026-12-26 · Affine symmetry and 190-point archive

- Added a bilingual [162-point affine symmetry result](docs/affine-162/README.md) with its witness, two search implementations and receipt summaries.
- Added [20 symmetry classes of 190 points](atlas/100-190-additions-20261226.csv). Fifteen are distinct legal subsets of the same search position. The archive now holds 17,049 classes at this point count.
- The scope statement now links to the [catalogue figures](README.md#international-catalogue).

## 2026-12-26 · Extensions of pattern 357

- Documented [two extensions of pattern 357](README.md#pattern-357-extensions) by Jed Burgess-Collins, including the original submissions, credit and coordinates added to the 192-point base. Both entries are separate from our team's direct catalogue submissions.

## 2026-12-23 · Two large grids accepted

- The [international catalogue](README.md#international-catalogue) now lists 26,727 points on the 16,000 grid and 52,971 on the 32,000 grid. Our 256 and 404 entries moved to the archive after [subsequent improvements](https://github.com/ThomasPrellberg/ntil/pull/30). The project has contributed 23 grid sizes in total, with 21 current and two archived.

## 2026-12-22 · Blocking lines and external discussion

- [Blocking-line statistics](docs/blocking.md) for the 394 existing 192-point classes give minimum counts 1, 2 and 3 in 347, 41 and 6 classes. The per-board table includes the complete histogram over 9,808 empty sites, integer verification and independent checks for S01 and the two student-run boards.
- Added the link to Ed Pegg's December 18 Wolfram Community Staff Picks article and confirmed the cited example is S01 (055). Student-run boards 255 and 260 keep their existing provenance. The archive coordinates, identifiers and best known point counts are unchanged.

## 2026-12-21 · Ten additional catalogue entries

- The [international catalogue](README.md#international-catalogue) now lists 21 direct entries. The ten additions are at grid sizes 112, 117, 126, 256, 453, 1000, 1440, 1648, 2375 and 2400. The two larger submissions at 16000 and 32000 are listed separately pending manual review.

## 2026-12-21 · 100 × 100 archive and international catalogue

- [18,299 additional classes](atlas/changes-20261221.csv) bring the 100 × 100 archive to 113,672 classes and the full archive to 1,256,249 across 1,147 sizes. The maximum point counts are unchanged.
- [192 points](atlas/100-192.csv) now have 394 classes. Files 001–355 are unchanged. Files 356–394 extend the teacher-led, AI-assisted series to 392. Student runs retain numbers 255 and 260.
- [2,821 paired extensions](atlas/100-190-pairs.csv) reproduce 190-point configurations from 188-point bases. Of these, 104 were already archived. [Seven classes from a student-proposed method](atlas/100-190-student-method.csv) overlap five paired extensions, for 2,719 additions at 190 points. The reader checks every extension and the overlapping credits offline.
- The [international catalogue section](README.md#international-catalogue) links 11 grids and their submission records.

## 2026-12-19 · Configuration archive through SET11

- [15,086 additional classes at 12 grid sizes](atlas/changes-20261219.csv), bringing the archive to 1,237,950 classes. The maximum point count at each size is unchanged.
- [355 classes of 192 points at n = 100](atlas/100-192.csv). Files 001–259 are unchanged. File 260 records the second student run. Files 261–355 cover 95 additional teacher-led, AI-assisted results, including 76 local variants.
- The [archive reader](atlas/read.py) merges the new blocks with the base archive for extraction, verification and duplicate checks.

## 2026-12-18 · Configuration archive through SET6

- [1,222,864 classes over 1,147 sizes](atlas/orders.csv). Includes all 13,328 classes from the 282-run study. All 1,067 selections can now be recovered offline.
- [259 classes at 100 × 100 with 192 points](atlas/100-192.csv), including a separately credited student run, and both 362-point classes at 200 × 200. The lower bounds for these sizes are unchanged.
- [Extraction, source flags and independent geometry checks](atlas/README.md). Earlier counts remain attached to their original experiments.

## 2026-12-18 · 362 points and a finite interval certificate

- [362 points at n = 200](orders/range201/README.md). The same coordinates close the strict 1.8n bound through n = 201. Includes 71 witnesses with source credits, TXT, CSV and RLE for the endpoint, a Python verifier and a separate integer determinant check.
- [Updated table](orders/batch53/current.csv) and [38 gains](orders/batch53/README.md). Retains both previous snapshots and the school program scores. Includes the final configurations of 282 runs, 72 paired comparisons, ten local edit paths and the `--current` gallery option.
- [Replayable searches and fixed-core completions](orders/cycles/README.md), [rotation comparisons](orders/rotation/README.md), [100-grid pilot and core tests](walk/pilot/README.md) and [numerical interval summaries](docs/research.md). The verified 100-grid lower bound remains 192.

## 2026-12-17 · Eleven additional empty starts

- [增补对照](orders/span/README.md)公开首批 11 个边长的所有终图。164、165、184、188、192 阶提高。保留 46C 原表及其贡献统计，点图生成器增加 `--span` 选项。
- 增补 [132 阶 244 点的 Lean 证明](orders/recent/Grid132_244.lean)。

## 2026-12-17 · 420 consecutive sizes and the 46C update

- [新表](orders/latest.csv)覆盖 1,067 个边长，其中 1,015 个超过存档目录有效下界。保留[旧表](orders/README.md)、校内原版成绩和后续程序的输入来源。补充[点图浏览与导出](orders/updates.md)。
- [103 阶 196 点](data/band/103.txt)、[107 阶 202 点](data/band/107.txt)与同批六份结果可按种子重放。121 至 160 阶全部超过目录基准。追加空盘搜索得到 [136 阶 252 点](orders/recent/136_252_463136.txt)与 [160 阶 292 点](orders/recent/160_292_463160.txt)。
- 公开[区间证书](orders/cover.csv)、[逐步补点记录](orders/recent/steps.csv)与[窗口复核程序](orders/transfer.py)。81 至 500 阶全部严格超过 $1.70n$，其中 374 个边长超过存档基准。
- 新增[百阶的局部限制与两组配对试验](docs/local.md)。百阶构造下界仍为 192。

## 2026-12-17 · 220 points on the 117 × 117 grid

- [117 阶新图](data/band/117.txt)由教师发起、AI 运行的空盘搜索得到，保留[原 218 点图](orders/earlier.csv)和[命中记录](orders/hits.csv)。校内原版的 215 点与后续搜索分别记录。共线三元组为 0，共检查 1,750,540 组。
- 更新[逐阶贡献表](orders/credits.csv)与各阶对照。改进的阶数和各方贡献的分类数量不变。复算并更正[连续 40 阶的三元组总数](docs/verification.md)。

## 2026-12-17 · Contributions by grid size

- [首页](README.md)与[同阶对照](orders/README.md)区分校内原版、双方分别达到、程序接力、扩容版和教师与 AI 的后续工作。保留公开母图署名。
- [逐阶贡献表](orders/credits.csv)标出全部 971 项改进的来源。除百阶外，原版在 262 个边长达到表中点数，其中 68 个与教师侧程序并列。新增[按输入链复核的脚本](orders/credits.py)。本次未改动坐标、点数或历史基准。

## 2026-12-17 · Results across grid sizes

- 更新 [105 阶 200 点](data/band/105.txt)与 [115 阶 216 点](data/band/115.txt)，保留[原坐标](orders/earlier.csv)。连续 40 阶的最低构造比由 214/115 变为 54/29，出现在 116 阶。
- [合并表](orders/README.md)覆盖 1,108 个边长。45 个旧调查结果得到提高。对照同一份历史基准，有 971 项超过，其中 24 项有同阶目录原图。新增按阶导出和程序来源核对。
- [公式生成器](large/README.md)支持 10 至 1,000,000 阶。重新生成 999,991 行参数表并核对规范化摘要，复核 41,536 组边界参数和 6 张示例图。两类表的覆盖范围有重合。

## 2026-12-17 · Choosing which orbits to remove

[27 组配对比较](walk/neighbours.md)从上一批固定删法出发，每步调换一个删除选择。以能同时放入的四点组数为首要评分时，22 个起点的终点优于以可选组数为首要评分的结果，5 个持平。两套程序已复核 [54 个终点](walk/moves.csv)。这项试验没有提高百阶下界。

## 2026-12-17 · Sampling and local exchanges

[项目简介](README.md)分列学生、教师、AI 工具与外部研究者的贡献。增加 E 与 A、B、C 在八种方阵对称下的交集检查。每组最大交集为 4 点。百阶构造下界仍为 192。

- [24 次预定抽样](sampling/README.md)给出全部种子、2,256 行分层计数、最佳点集、5 次命中及其原有编号。4 次达到 188 点，5 类图均已收录，新增类别为零。
- [完整邻域复核](walk/neighbours.md)覆盖 3,237 个核心的全部六组邻域。另对 H、J 分别计算到十组，只有彼此可达。附完整重算程序及检查范围。
- [两批回填试验](walk/refill.csv)共 36 次，每次比较两种对称条件。按起点和删组集合去重后有 27 种，17 种持平，9 种多补两点，1 种多补四点。
- 研究端已完成六组邻域全枚举和 H、J 的十层计算。发布检查核对既有计算记录，常规测试重算 H、J 前六层和全部回填值。完整的长期搜索和种子重放另设命令。更深层的搜索及连续模型的数值抽查未据此升级为一般性结论。

## 2026-12-17 · One-orbit unions

从已经公开的 3,237 个核心重建 [789 类并集及最少删点表](walk/README.md)。新增独立验证器和四个几何引理模块。两种零冲突并集仍对应 S01、S02，百阶下界不变。计算限定于所附的核心集合。

## 2026-12-17 · Initial public dataset

[Overview](README.md) · [研究摘要](docs/research.md) · [复算](docs/verification.md) · [来源](docs/provenance.md)

本次记录采用已经落盘且复核完成的计算结果。百阶的两张 192 点图为 S01 和 S02。纳入 D 版百阶图集、连续 40 个边长的第四批坐标、六组交换范围内的 3,237 个核心、历史跨规模调查和两个大规模生成实例。各表范围有交叠。

### 已复查

- 主点集与九条路径，11 阶最短路，百阶 221 步路径，112 阶固定核心，12、16、18、24 阶对称性例子，E 与 T02 的受限扩充。
- 重新生成 14,334 个代表并逐一验算。核对逐阶调查的 516 个代表和第六层图内可达性。重新生成两份大规模实例。
- 两份 192 点存在性命题经 Lean 4.36.0 复查。重新从空盘复现 T05 和 N112。其余运行的参数与已有证据分开保留，未在本次逐一重跑全部搜索。

### 正在研究的问题

- 能否突破 192 点或降低全局上界。局部未找到改动不能排除远处的构造。对 E 保留至少 37 个原有四点组且终点至少有 47 个完整组、对 S02 保留至少 38 组且终点至少有 48 组的局部排除，均有额外条件。
- 满图在旋转、翻折后的差异，以及一次四点交换可否分成两次双点交换。另有指定候选清单上的复杂度研究，其条件不适用于允许使用全部格点的原问题。
- 更大范围的邻域检验、抽样总数、连续角度的渐近估计尚无本次公开的完整证书。只核验部分区间或离散采样，不能声称已证明新的渐近常数。背景见 [Prellberg 的预印本](https://arxiv.org/abs/2612.12629)。
- 部分工作在应用更新期间中断，随后按检查点继续。运行中的轨迹、冲突中间态及未复核的命中未计入本次见证。历史试验与后续进展分别列示。
