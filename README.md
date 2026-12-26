# NTIL-CQBS · 三点不共线

**[学生参与](docs/students/README.md)** · [注册 GitHub，提交第一个 PR（PDF）](docs/students/github-pr.pdf) · [PR 原理与 DeepSeek 实例（PDF）](docs/students/deepseek-pr.pdf) · [逐段复制提示词](docs/students/README.md#提示词-1)

[参与研究 · Contributing](CONTRIBUTING.md) · [贡献记录与分工](submissions/README.md) · [报告问题](https://github.com/aiharry31/NTIL-CQBS/issues)

**[浏览百阶 192 点图册](atlas/gallery/README.md)** · [从第 001 张开始](atlas/gallery/view/001.md) · [按组看缩略图](atlas/gallery/001.md) · 学生自主运行 [255](atlas/gallery/view/255.md) · [260](atlas/gallery/view/260.md)

**[构型库](atlas/README.md) · [按边长查询](atlas/orders.csv) · [按点数查询](atlas/counts.csv) · [百阶 192 点的 394 类坐标](atlas/100-192.csv) · [国际引用与扩展](#pattern-357-extensions) · [国际公开目录收录](#international-catalogue)**

**2026-12-26 更新**　[十二元仿射对称的百阶极值恰为 162 点](docs/affine-162/README.md)，附坐标、示例图和两套复核材料。[百阶 190 点图库](atlas/100-190-additions-20261226.csv)净增 20 类，累计 **17,049 类**。一般百阶的构造下界仍为 192。

**百阶局部结构与国际交流**　[394 类的阻挡直线统计](docs/blocking.md)给出可复算的逐图表。按每张图中阻挡线最少的空位计，最小值为 1、2、3 的分别有 347、41、6 类。学生自主运行的第 255 类与 S01 同属最小值为 3 的六类，第 260 类的最小值为 2。

Ed Pegg 在 [Wolfram Community 编辑精选文章](https://community.wolfram.com/t/perfect-mondrian-partitions-equal-area-rectangle-dissections-and-new-bounds-for-the-mondrian-art-problem/28906)中署名引用并计算分析了 [S01（第 055 类）](atlas/gallery/view/055.md)。入选 Staff Picks 的是 Ed Pegg 的文章，作者获列 Featured Authors 并获得 Staff-Pick 徽章。详见[原文与统计](docs/blocking.md)。

**2026-12-21 更新**　100 × 100 方格上的 192 点构型从 355 类增至 **394 类**。其中 392 类来自教师发起、AI 辅助的研究，另两类来自学生自主运行（[第 255 类](atlas/student-run.txt)、[第 260 类](atlas/student-run-2.txt)）。[新增的 39 类](atlas/100-192.csv)编号为 356–394。原有编号和坐标不变。

该次百阶[净增 18,299 类](atlas/changes-20261221.csv)，其中 188 点增加 13,506 类，190 点增加 2,719 类，192 点增加 39 类，其他点数增加 2,035 类。该次更新后，按正方形的旋转和镜像去重，百阶共 **113,672 类**，已收录的最高点数仍为 192。当时全库覆盖 **1,147 个边长、1,256,249 类构型**。

The [archive](atlas/README.md) now contains 394 distinct classes of 192 points on the 100 × 100 grid up to rotations and reflections. Teacher-led, AI-assisted work accounts for 392 classes. Students obtained the other two in their own runs. The archive includes intermediate configurations and ties. Optimality remains open.

[200 阶 362 点](orders/range201/points/200_362.txt) · [2 至 201 阶证明](orders/range201/README.md) · [1,067 阶点数与贡献](orders/batch53/current.csv) · [逐阶改进与点图下载](orders/batch53/README.md) · [研究摘要](docs/research.md) · [复核方法](docs/verification.md)

<a id="pattern-357-extensions"></a>

## Extensions of Pattern 357 · 第 357 号构型的国际引用与扩展

2026 年 12 月 25 日，Jed Burgess-Collins 借助 AI 将本项目的[第 357 号构型](atlas/gallery/view/357.md)扩展到 101 阶和 102 阶。两张新图都保留了原图的 **全部 192 个点**。这张百阶底图由教师发起、AI 辅助的后续搜索从空盘得到，对应[构型索引](atlas/100-192.csv)中的 `teacher_id = 355`。

Jed Burgess-Collins extended our [100 × 100 pattern 357](atlas/100/357.txt) to **194 points on 101 × 101** and **196 points on 102 × 102**. Our teacher-led, AI-assisted search found the original 192 points from an empty grid. Both extensions are credited to Burgess-Collins in Thomas Prellberg’s catalogue.

| 目录构型 · Grid | 点数 · Points | 底图平移量 · Shift (x, y) | 新增坐标 · Added points | 提交原文 · Source |
|---|---:|---|---|---|
| [101 × 101](https://thomasprellberg.github.io/ntil/#n=101) | 192 + 2 = **194** | (0, 0) | (20, 100), (100, 79) | [#325](https://github.com/ThomasPrellberg/ntil/issues/325) |
| [102 × 102](https://thomasprellberg.github.io/ntil/#n=102) | 192 + 4 = **196** | (1, 1) | (0, 21), (21, 101), (80, 0), (101, 80) | [#326](https://github.com/ThomasPrellberg/ntil/issues/326) |

从[原始坐标](atlas/100/357.txt)出发，先按表平移，再加入新点。左上角为 (0, 0)，x 向右，y 向下。两项扩展单独列示，不计入下方本团队直接提交的边长数。

两份提交的署名栏均写明 “extending a 100x100 pattern by the NTIL-CQBS school team”。以下摘自两份提交对底图编号和归属的说明。

> “Built from order-100 pattern 357 (192 points) in the NTIL-CQBS archive …” — [#325](https://github.com/ThomasPrellberg/ntil/issues/325)
>
> “The original pattern is the NTIL-CQBS team's work.” — [#326](https://github.com/ThomasPrellberg/ntil/issues/326)

<a id="international-catalogue"></a>

## International Catalogue · 国际公开目录收录

截至 2026-12-23，Thomas Prellberg 教授维护的 [No three in line 目录](https://thomasprellberg.github.io/ntil/)累计收录了本项目 **23 个边长**的构型，其中 **21 项**列在当前榜单，**2 项**保存在历史档案。最新收录的是 16,000 阶 26,727 点和 32,000 阶 52,971 点。

The catalogue has accepted our configurations for **23 grid sizes**. As of 23 December 2026, 21 are current entries and two are archived. The two latest additions are the 16,000 and 32,000 grids.

### 当前收录 · Current entries

| 方格 · Grid | 点数 · Points | 原始提交 · Issue |
|---:|---:|---:|
| [100 × 100](https://thomasprellberg.github.io/ntil/#n=100) | 192 | [#6](https://github.com/ThomasPrellberg/ntil/issues/6) |
| [112 × 112](https://thomasprellberg.github.io/ntil/#n=112) | 210 | [#26](https://github.com/ThomasPrellberg/ntil/issues/26) |
| [117 × 117](https://thomasprellberg.github.io/ntil/#n=117) | 220 | [#24](https://github.com/ThomasPrellberg/ntil/issues/24) |
| [126 × 126](https://thomasprellberg.github.io/ntil/#n=126) | 232 | [#25](https://github.com/ThomasPrellberg/ntil/issues/25) |
| [200 × 200](https://thomasprellberg.github.io/ntil/#n=200) | 362 | [#7](https://github.com/ThomasPrellberg/ntil/issues/7) |
| [387 × 387](https://thomasprellberg.github.io/ntil/#n=387) | 672 | [#9](https://github.com/ThomasPrellberg/ntil/issues/9) |
| [453 × 453](https://thomasprellberg.github.io/ntil/#n=453) | 784 | [#22](https://github.com/ThomasPrellberg/ntil/issues/22) |
| [500 × 500](https://thomasprellberg.github.io/ntil/#n=500) | 872 | [#16](https://github.com/ThomasPrellberg/ntil/issues/16) |
| [512 × 512](https://thomasprellberg.github.io/ntil/#n=512) | 886 | [#17](https://github.com/ThomasPrellberg/ntil/issues/17) |
| [604 × 604](https://thomasprellberg.github.io/ntil/#n=604) | 1,024 | [#14](https://github.com/ThomasPrellberg/ntil/issues/14) |
| [620 × 620](https://thomasprellberg.github.io/ntil/#n=620) | 1,048 | [#10](https://github.com/ThomasPrellberg/ntil/issues/10) |
| [755 × 755](https://thomasprellberg.github.io/ntil/#n=755) | 1,275 | [#11](https://github.com/ThomasPrellberg/ntil/issues/11) |
| [844 × 844](https://thomasprellberg.github.io/ntil/#n=844) | 1,422 | [#13](https://github.com/ThomasPrellberg/ntil/issues/13) |
| [1000 × 1000](https://thomasprellberg.github.io/ntil/#n=1000) | 1,732 | [#27](https://github.com/ThomasPrellberg/ntil/issues/27) |
| [1228 × 1228](https://thomasprellberg.github.io/ntil/#n=1228) | 2,040 | [#12](https://github.com/ThomasPrellberg/ntil/issues/12) |
| [1440 × 1440](https://thomasprellberg.github.io/ntil/#n=1440) | 2,368 | [#18](https://github.com/ThomasPrellberg/ntil/issues/18) |
| [1648 × 1648](https://thomasprellberg.github.io/ntil/#n=1648) | 2,696 | [#19](https://github.com/ThomasPrellberg/ntil/issues/19) |
| [2375 × 2375](https://thomasprellberg.github.io/ntil/#n=2375) | 3,860 | [#20](https://github.com/ThomasPrellberg/ntil/issues/20) |
| [2400 × 2400](https://thomasprellberg.github.io/ntil/#n=2400) | 3,868 | [#21](https://github.com/ThomasPrellberg/ntil/issues/21) |
| [16,000 × 16,000](https://thomasprellberg.github.io/ntil/#n=16000) | 26,727 | [#28](https://github.com/ThomasPrellberg/ntil/issues/28) |
| [32,000 × 32,000](https://thomasprellberg.github.io/ntil/#n=32000) | 52,971 | [#29](https://github.com/ThomasPrellberg/ntil/issues/29) |

### 历史收录 · Archived entries

| 方格 · Grid | 本项目构型 · Archived RLE | 原始提交 · Issue | 当前目录 · Current |
|---:|---:|---:|---:|
| 256 × 256 | [453](https://thomasprellberg.github.io/ntil/boards/256-453.rle) | [#23](https://github.com/ThomasPrellberg/ntil/issues/23) | [456](https://thomasprellberg.github.io/ntil/#n=256) |
| 404 × 404 | [700](https://thomasprellberg.github.io/ntil/boards/404-700.rle) | [#15](https://github.com/ThomasPrellberg/ntil/issues/15) | [704](https://thomasprellberg.github.io/ntil/#n=404) |

**方法与贡献 · Methods and contributions**

[453 阶 784 点](https://github.com/ThomasPrellberg/ntil/issues/22)由学生原版 C++ 程序从空盘得到。[256 阶](https://github.com/ThomasPrellberg/ntil/issues/23)由原版先到 452 点，教师与 AI 的后续搜索提高至 453 点，原版再从该结果生成提交图。[1000 阶](https://github.com/ThomasPrellberg/ntil/issues/27)从 Prellberg 的 1,730 点图出发，教师与 AI 提高至 1,731 点，校内程序扩容版再到 1,732 点。详见[试验记录](survey/trials.csv)。

The students’ original C++ program found 784 points from an empty 453 × 453 grid. The submissions for grids 256 and 1000 document how the original or extended program and teacher-led, AI-assisted searches contributed at different steps.

## New results · 2026-12-18

**We found [362 points on a 200 × 200 grid](orders/range201/README.md) with no three collinear.** The construction has half-turn symmetry. It consists of 90 complete quarter-turn orbits and one pair of opposite points. [TXT](orders/range201/points/200_362.txt) · [CSV](orders/range201/points/200_362.csv) · [RLE](orders/range201/points/200_362.rle) · [Replay the search](orders/cycles/README.md)

Combining 27 configurations from the public catalogue with 44 from our project archive, we verified that

$$D(n)>1.8n \qquad (2\le n\le 201,\ n\in\mathbb Z).$$

Here $D(n)$ is the maximum number of points on an $n \times n$ integer grid with no three collinear. Each [row of the certificate](orders/range201/cover.csv) gives a configuration that works throughout an interval. The last one still fits at $n=201$, where $5\cdot362-9\cdot201=1$. The result covers this finite range only.

Run `python3 -I -B orders/range201/check.py` from the repository root to verify all 71 configurations offline with Python 3.10+.

## 100 × 100 · 百阶起点

**How many points can we place on a 100 × 100 integer grid if no line may contain three?**

Two early examples, S01 and S02, are disjoint sets of 192 points. Each is invariant under a quarter-turn. An exact check of either set gives a lower bound. The upper bound of 200 follows by counting at most two points per row.

$$192 \leq D(100) \leq 200.$$

## 其他阶数 · Beyond the 100 × 100 grid

**200 阶从 360 点提高到 362 点。** 教师发起、AI 编写并运行的 Ray200 程序从空盘出发，在第 1,596,974 步首次命中。逐一检验 7,840,920 组三点，均不共线。该图允许 180° 旋转，若保留完整的 90° 旋转组则为 360 点。[16 阶对照](orders/rotation/README.md)

**每个整数边长 2 ≤ n ≤ 201 都可以严格超过 1.8n 点。** [71 张图及来源](orders/range201/README.md)覆盖 200 个边长，其中 27 张直接采用公开目录的构造，44 张选自项目档案。200 阶的 362 点放到 201 阶仍然够用。

相对[上次发布](orders/span/README.md)，[38 个边长的选图点数提高](orders/batch53/README.md)，另有 161、162 阶的同分空盘图。1,067 个边长中，1,045 个高于存档目录的有效下界。除去百阶后，有同阶目录条目且高于有效下界的共 [40 个边长](orders/batch53/direct.csv)。这些数字基于固定的历史比较值，未主张当前排名或最优性。

| 边长 | 校内原版 | 上版选图 | 当前坐标 | 取得方式 |
|---:|---:|---:|---:|---|
| 172 | 312 | 312 | [314](orders/batch53/boards/172.txt) | Free200 从空盘搜索 |
| 176 | 318 | 318 | [320](orders/batch53/boards/176.txt) | Span200 从空盘搜索 |
| 180 | 324 | 324 | [326](orders/batch53/boards/180.txt) | Ray200 从空盘搜索 |
| 184 | 330 | 332 | [334](orders/batch53/boards/184.txt) | 从 185 阶裁窗 |
| 196 | 352 | 352 | [355](orders/batch53/boards/196.txt) | 局部换点后从 197 阶裁窗 |
| 200 | 360 | 360 | [362](orders/batch53/boards/200.txt) | Ray200 从空盘搜索 |

**百阶的局部试验**　[四批共 197 类 188 点图](walk/pilot/README.md)均无法靠一次删去至多五点再补点来提高点数。此结论只对这组输入成立。百阶下界仍为 192。

[282 次空盘搜索及终图](orders/batch53/README.md) · [172 与 200 阶的全部固定核心补法](orders/cycles/README.md) · [百阶补点与失败样本](walk/pilot/README.md) · [百万阶公式](large/README.md)

<details>
<summary>历史快照 · 12 月 17 日首批 11 个边长与 46C</summary>

**12 月 17 日追加结果**　[11 个边长的空盘对照](orders/span/README.md)中，164、165 阶各达 300 点，184 阶达 332 点，188 阶达 340 点，192 阶达 348 点。这五项均来自教师与 AI 的独立搜索。176 阶本轮得到 316 点，仍采用校内原版的 318 点。连续严格超过 $1.8n$ 的范围延伸至 **81 至 166 阶**。

把这 11 项与 46C 按同阶取高，1,067 个边长中有 **1,019 个超过存档基准**。其中目录有同阶原图的为 36 个。原版在 302 个边长上超过历史基准，其中 152 个仍达到合并点数，含 30 个双方分别达到的边长。和下方 46C 分类相比，184 阶由仅原版达到转为教师侧后续提高，另有四个边长首次超过基准。

### 46C 阶段结果

**121 至 160 阶，40 个边长全部超过存档的目录有效下界。** 136 阶达到 252 点，160 阶达到 292 点。两张图都由教师与 AI 的后续程序从空盘得到。对 81 至 164 阶的每个整数边长，已有构造严格超过 $1.8n$ 点。把范围扩大到 81 至 500 阶，仍能保证 $D(n) / n \ge 812/477 > 1.70$。[只用 58 张图就能核查后一个严格不等式](orders/cover.csv)。

| 阶数 | 历史有效下界 | 本项目构造 | 比基准多 | 达到该点数的路线 | 证据 |
|---:|---:|---:|---:|---|---|
| 103 | 188 | 196 | 8 | 教师与 AI 空盘搜索，原连续表为 194 点 | [坐标](data/band/103.txt) |
| 105 | 188 | 200 | 12 | 教师与 AI 空盘搜索 | [坐标](data/band/105.txt) |
| 107 | 188 | 202 | 14 | 教师与 AI 空盘搜索，原连续表为 200 点 | [坐标](data/band/107.txt) |
| 112 | 204 | 210 | 6 | 教师与 AI 搜索、补点 | [坐标](data/band/112.txt) |
| 115 | 204 | 216 | 12 | 教师与 AI 空盘搜索 | [坐标](data/band/115.txt) |
| 117 | 210 | 220 | 10 | 教师与 AI 空盘搜索 | [坐标](data/band/117.txt) |
| 124 | 224 | 228 | 4 | 教师与 AI 空盘搜索 | [坐标](orders/recent/124_228_461124.txt) |
| 126 | 225 | 232 | 7 | 校内原版先得 [228 点](orders/boards/126.txt)，后续另从空盘得 232 点 | [坐标](orders/recent/126_232_461126.txt) |
| 127 | 228 | 232 | 4 | 校内原版与教师侧程序分别达到 | [后续坐标](orders/recent/127_232_461127.txt) |
| 128 | 232 | 236 | 4 | 教师与 AI 空盘搜索 | [坐标](orders/recent/128_236_461128.txt) |
| 136 | 248 | 252 | 4 | 教师与 AI 空盘搜索 | [坐标](orders/recent/136_252_463136.txt) |
| 159 | 284 | 290 | 6 | 教师与 AI 空盘搜索 | [坐标](orders/recent/159_290_462159.txt) |
| 160 | 288 | 292 | 4 | 先沿用 159 阶的 290 点，后从空盘得 292 点 | [坐标](orders/recent/160_292_463160.txt) |
| 174 | 312 | 313 | 1 | 教师与 AI 将公开图扩边后撤一补二 | [坐标](orders/recent/edit-174.txt) |
| 404 | 633 | 700 | 67 | 教师与 AI 空盘搜索 | [坐标](orders/boards/404.txt) |
| 500 | 856 | 872 | 16 | 校内原版从公开图起步 | [坐标](orders/boards/500.txt) |
| 604 | 896 | 1,024 | 128 | 教师与 AI 空盘搜索 | [坐标](orders/boards/604.txt) |
| 755 | 1,116 | 1,275 | 159 | 教师侧程序与校内扩容版接力 | [坐标](orders/boards/755.txt) |
| 1,228 | 1,893 | 2,040 | 147 | 教师与 AI 空盘搜索 | [坐标](orders/boards/1228.txt) |
| 16,000 | 26,700 | 26,727 | 27 | 教师与 AI 处理公开图 | [增删表](survey/edits/16000.json) |
| 32,000 | 52,907 | 52,971 | 64 | 教师与 AI 处理公开图 | [增删表](survey/edits/32000.json) |
| 1,000,000 | 1,499,934 | 1,499,958 | 24 | 教师与 AI 按公开构造裁剪 | [公式与程序](large/README.md) |

[46C 表](orders/latest.csv)覆盖 81 至 32,000 阶中的 1,067 个不同边长，1,015 个超过存档的 [Prellberg 目录](https://thomasprellberg.github.io/ntil/)有效下界，含 33 个有同阶目录原图的边长。若单独看 81 至 500 阶，374 个超过，46 个持平。比较包含目录按规则推得的数值。同一张图可以用于多个边长。所有点数都是构造下界，未主张当前排名或全局最优。百万阶公式另计。

</details>

## 项目简介与各方贡献 · Who did what

这项研究从两名学生带来的 **186 点图** 开始。研究随后围绕两个问题展开。怎样独立核实每张图？如果一张图已经加不进一个点，换掉一部分旧点，能否走得更远？

| 参与者 | 具体贡献 |
|---|---|
| 两名学生 | 在教师介入前合作得到 [186 点图 C](data/featured/C.txt)，探索旋转对称、随机搜索和局部换点。从公开的 184 点图 P 出发，一次保留的运行能在第 436,246 步重现 C。 |
| 学生自主运行 | 百阶 192 点的[第 255 类](atlas/100/255.txt)与[第 260 类](atlas/100/260.txt)彼此不等价，也与教师侧 392 类均不等价。此处确认的是学生亲自运行，程序作者与算法来源待核实。 |
| 学生提出的搜索与评分方案 | 教师发起对照实验，AI 按学生方案编程并运行。得到的 13 个不同坐标集归为 [7 类 190 点图](atlas/100-190-student-method.csv)，其中 5 类也能从已存的 188 点图补点得到。两条来源均保留，每类只计一次。 |
| 其他同学 | 运用 AI 工具参与计算探索。校内还提供了跨阶实验所用的原版 C++ 程序和构造材料。[校内 188 点图 A](data/featured/A.txt) 单独留证，个人分工仍待确认。 |
| 教师 | 转交 [190 点图 E](data/featured/E.txt)，其发现者待核。组织坐标复核与对外学术交流，发起后续空盘搜索、方法对照和局部替换实验。 |
| AI 工具 | 编写和运行后续搜索与验证程序，协助分析和整理研究结果。教师侧早期得到 T01–T05 五类 190 点图，S01、S02 两次 192 点搜索均从空盘开始。后续搜索与固定核心补点使教师侧的 192 点构型合计达到 392 类，含由已知构型局部换点得到的变体。 |
| 外部研究者 | kiro_conic 提供公开起点 [P](data/featured/P.txt)。Thomas Prellberg 公开了对照图 [B](data/featured/B.txt) 和构造目录。更多贡献见[来源与引用](docs/provenance.md)。 |

Two students obtained C before the teacher joined. Other students also used AI tools to explore computational approaches. The teacher initiated follow-up studies. AI tools implemented and ran the original S01 and S02 searches from empty grids. The students’ exploration informed the work. Neither run used student code or started from student coordinates.

### 当前逐阶贡献

[逐阶表](orders/batch53/current.csv)的 `school_k` 记录校内原版单独达到的点数，`credit` 说明本版选图来源。原版在 302 个边长超过历史基准，其中 151 个仍达到本版选图点数，包括 30 个由双方分别达到的边长。另 151 个后来得到更高分。本轮 38 项提高中，23 项由教师侧后续程序在同阶从空盘得到，9 项扩边、4 项局部换点、2 项裁窗。每次扩边沿用母图贡献。

<details>
<summary>历史贡献统计 · 46C</summary>

### 46C 的其他阶数分别是谁做的？

**校内原版程序在 302 个边长上超过历史基准，其中 153 个仍达到 46C 表的点数，另 149 个后来有了更高的构造。** 教师发起跨阶计算，AI 编排并运行试验，包括原样编译运行校内提供的 C++ 程序。结果按程序和输入来源归类。学生提供的程序成果与教师侧另写程序的成果分别记录。校内成员个人编程分工仍待确认。

从 1,015 个超过基准的边长中单列百阶，下表将其余 **1,014** 个边长各计一次。并列表示点数相同，坐标可以不同。

| 达到 46C 点数的路线 | 边长数 | 例子与归属 |
|---|---:|---|
| 现有记录中仅校内原版达到 | 123 | 163 阶 296 点，500 阶 872 点 |
| 校内原版、教师侧程序分别达到 | 30 | 127 阶两边各得 232 点 |
| 校内原版与教师侧接力 | 1 | 256 阶从 452 点增至 453 点 |
| 校内程序扩容版接力 | 4 | 512、755、844、1,000 阶。保留原程序和接续工作的贡献 |
| 教师与 AI 后续搜索和构造 | 164 | 原归档选用 128 项，本轮新空盘搜索选用 36 项 |
| 沿用小图、裁窗和局部补点 | 131 | 分别为 73、37、21 项。477 阶的 812 点直接沿用校内原版的 475 阶图。412 阶在原版 712 点上补至 714 点 |
| 教师与 AI 批量处理公开母图 | 561 | 原归档的 154 项增删和 407 项裁窗，保留[原图署名](survey/catalogue-credits.csv) |

[46C 贡献表](orders/latest.csv)的 school_k 列出原版在该阶单独达到的点数，parent_credit 和 parent_trial 追溯所用母图。原版参与跨阶构造的贡献也保留在这些列中。旧归档的 [971 项来源](orders/credits.csv)、[原版逐阶成绩](orders/school.csv)及[历次试验](survey/trials.csv)可供前后对照。

Across the 1,014 above-baseline sizes other than 100, the unmodified school program attained the selected 46C score at 153 sizes, including 30 ties. The table separates direct results from handoffs and reused boards. For instance, the bound at size 477 uses the school program’s 812-point board at size 475 unchanged.

[百万阶公式表](large/README.md)由教师发起、AI 基于公开数学构造编程计算，未调用校内原版。超过历史基准的 970,840 个边长与上表有重叠，分开统计。

</details>

## 百阶图的共线检查

C、A、B、E、T01–T05、S01 和 S02 每张图的共线三元组数均为 **0**。下文有冲突的图是为研究删点而临时合并的点集。

![Two 192-point configurations on the same grid, shown separately](docs/witnesses.svg)

每张图有 48 组四点旋转轨道。把两图叠在一起，没有一个点重合。两张图分别满足条件，不能把它们合并成一张解。**192 是本仓库给出的构造下界，最优性未证。**

| 100 × 100 | 坐标 | 游程编码 | 独立形式核验 | 空盘搜索 |
|---|---|---|---|---|
| S01 · 192 | [CSV](data/featured/S01.csv) · [TXT](data/featured/S01.txt) | [RLE](data/featured/S01.rle) | [Lean](lean/S01.lean) | [sweep2](search/sweep2.cpp) · 1790002 |
| S02 · 192 | [CSV](data/featured/S02.csv) · [TXT](data/featured/S02.txt) | [RLE](data/featured/S02.rle) | [Lean](lean/S02.lean) | [rescue2](search/rescue2.cpp) · 2042003 |

## 先验算一遍 · Quick start

Download this repository and run the following command from its root with Python 3.10 or newer. No installation, network or solver is needed.

~~~sh
python3 -I -B verify.py
~~~

程序对 S01、S02 **各穷举 1,161,280 个三元组**，再核对各自 18,336 条不同割线、点数、边界、旋转对称及三种坐标文件。它还逐步重放九条构造路径，检查 81 至 120 阶的全部 40 张图。最后一行应为 `PASS`。

[完整复算指南 · Reproduction](docs/verification.md) · [研究摘要](docs/research.md) · [数据与贡献说明 · Provenance](docs/provenance.md) · [本次范围](CHANGELOG.md) · [文件校验值](SHA256SUMS)

## 研究结果

| 问题 | 这批数据能回答什么 | 入口 |
|---|---|---|
| 百阶探索从哪里开始 | 学生的 186 点、另一份校内 188 点和收到的 190 点分别留证。后续独立计算得到 T01–T05 和 S01、S02 | [原始方位的匿名坐标](data/featured/) |
| 百阶能构造多少种图 | 归档有 17,049 类 190 点、116 类 191 点和 394 类 192 点。含其他点数共 113,692 类 | [全表](atlas/counts.csv) · [早期 14,334 类](family/) |
| 188 点核心还能怎样移动 | 从 3,174 个起点出发，每步最多换六组，恰好可达 3,237 类。E 对应的 H 和 J 在[至多换十一整组](docs/local.md)时只能互换 | [邻域复核](walk/neighbours.md) |
| 换一种对称要求能否多补点 | 27 种不同删法中，半转对称比四分之一转对称多补 4 点的有 1 种，多补 2 点的有 9 种，另 17 种相同 | [逐项补法](walk/refill.csv) |
| 怎样选择要删的组 | 从相同的 27 个起点调整删法。优先看能同时补几组，比优先看有几组可选，22 次补得更多、5 次相同 | [方法与实例](walk/neighbours.md) · [配对数据](walk/moves.csv) |
| 改动百阶图能否再多放一点 | 要提高 E、S01、S02，分别至少要失去 15、14、13 个原点。另有 1,152 次配对试验比较选点方法 | [条件与验证范围](docs/local.md) |
| 24 次抽样找到了多少张 188 点图 | 4 次成功，得到 5 类，全部在已有图集中。每个空位至少被两条直线阻挡 | [抽样记录与核验](sampling/README.md) |
| 同样四组共线，删点代价是否相同 | 441 类含四个共线三元组的并集中，6 类只须删两点，435 类须删四点 | [789 类并集的完整核验](walk/README.md) |
| 连续边长上的保证 | 对每个整数 $81\le n\le120$，都有 $D(n)/n\ge54/29$。这个范围内最低构造比例出现在 116 阶 | [逐阶表](data/band/index.csv) · [40 份坐标](data/band/) |
| 固定部分点的代价 | 112 阶一个 200 点核心有 162 种达到 210 点的补法，按方阵对称合并为 45 类 | [计数](completion/expected/counts.csv) · [其他固定核心](fixed/) |
| 允许中途少一个点的作用 | 11 阶同一起点，保持至少 20 点时最短要 84 步，放宽到至少 19 点只需 10 步 | [两条路径](paths/example11.json) · [独立验证](paths/check.py) |
| 多个规模的尝试 | 早期调查共 2,024 次完整试验，516 个不同边长。另附 10 至 1,000,000 阶的公式参数和坐标生成器 | [历史试验](survey/best.csv) · [公式复算](large/README.md) |

## 公开范围 · Scope

This is a research snapshot. See the [international catalogue section](#international-catalogue) for individual entries. Global priority, optimality and peer review are separate questions. The repository contains anonymous coordinates, project-side code and research summaries. Student source code and full manuscripts are excluded. See [sources and attribution](docs/provenance.md) before citing or reusing results.
