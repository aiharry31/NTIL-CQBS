# NTIL-CQBS · 三点不共线

[逐阶总表 · 1,108 sizes](orders/index.csv) · [超过存档基准的 971 项](orders/improved.csv) · [24 项同阶对照与坐标](orders/README.md) · [百万阶公式与导出](large/README.md)

**How many points can we place on a 100 × 100 integer grid if no line may contain three?**

We exhibit two disjoint sets of 192 points. Each is invariant under a quarter-turn. An exact check of either set gives a lower bound. The upper bound of 200 follows by counting at most two points per row.

$$192 \leq D(100) \leq 200.$$

## 其他阶数 · Beyond the 100 × 100 grid

**105 阶从 196 点更新到 200 点，115 阶从 214 点更新到 216 点。** 对每个整数 $81\le n\le120$，现在都有 $D(n)/n\ge54/29$。最低构造比例出现在 116 阶。

| 阶数 | 历史有效下界 | 本项目构造 | 比基准多 | 证据 |
|---:|---:|---:|---:|---|
| 105 | 188 | 200 | 12 | [坐标](data/band/105.txt) |
| 112 | 204 | 210 | 6 | [坐标](data/band/112.txt) |
| 115 | 204 | 216 | 12 | [坐标](data/band/115.txt) |
| 126 | 225 | 228 | 3 | [坐标](orders/boards/126.txt) |
| 404 | 633 | 700 | 67 | [坐标](orders/boards/404.txt) |
| 500 | 856 | 872 | 16 | [坐标](orders/boards/500.txt) |
| 604 | 896 | 1,024 | 128 | [坐标](orders/boards/604.txt) |
| 755 | 1,116 | 1,275 | 159 | [坐标](orders/boards/755.txt) |
| 1,228 | 1,893 | 2,040 | 147 | [坐标](orders/boards/1228.txt) |
| 16,000 | 26,700 | 26,727 | 27 | [增删表](survey/edits/16000.json) |
| 32,000 | 52,907 | 52,971 | 64 | [增删表](survey/edits/32000.json) |
| 1,000,000 | 1,499,934 | 1,499,958 | 24 | [公式与程序](large/README.md) |

对照采用 2026 年 12 月 15 日留存的 [Prellberg 目录](https://thomasprellberg.github.io/ntil/)，含目录推算值。以上均为构造下界。[逐阶合并表](orders/README.md)覆盖的 1,108 个边长中，971 个超过当时基准。同一母图可用于多个边长，百万阶公式另列。

## 项目简介与各方贡献 · Who did what

这项研究从两名学生带来的 **186 点图** 开始。研究随后围绕两个问题展开。怎样独立核实每张图？如果一张图已经加不进一个点，换掉一部分旧点，能否走得更远？

| 参与者 | 具体贡献 |
|---|---|
| 两名学生 | 在教师介入前合作得到 [186 点图 C](data/featured/C.txt)，探索旋转对称、随机搜索和局部换点。从公开的 184 点图 P 出发，一次保留的运行能在第 436,246 步重现 C。 |
| 其他校内参与者 | 提供搜索程序与构造材料。在早期 81–500 阶调查中，校内原版程序从空盘出发有 [295 个边长](orders/school.csv)超过当时的有效下界。[校内 188 点图 A](data/featured/A.txt) 单独留证，个人分工仍待确认。 |
| 教师 | 转交 [190 点图 E](data/featured/E.txt)，其发现者待核。组织坐标复核与对外学术交流，发起后续空盘搜索、方法对照和局部替换实验。 |
| AI 工具 | 编写和运行后续搜索与验证程序，协助分析和整理研究结果。教师侧得到 T01–T05 五类 190 点图和 S01、S02 两类 192 点图。两次 192 点搜索均从空盘开始。 |
| 外部研究者 | kiro_conic 提供公开起点 [P](data/featured/P.txt)。Thomas Prellberg 公开了对照图 [B](data/featured/B.txt) 和构造目录。更多贡献见[来源与引用](docs/provenance.md)。 |

Two students obtained C before the teacher joined. The teacher initiated follow-up studies. AI tools implemented and ran the two 192-point searches from empty grids. The students’ exploration informed the work. Neither run used student code or started from student coordinates.

**各图的共线检查**　C、A、B、E、T01–T05、S01 和 S02 每张图的共线三元组数均为 **0**。下文有冲突的图是为研究删点而临时合并的点集。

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
| 百阶能构造多少种图 | 按方阵八种对称去重，已给出 14,216 类 190 点、116 类 191 点、2 类 192 点。共 14,334 类 | [重建整组数据](family/) |
| 188 点核心还能怎样移动 | 从 3,174 个起点出发，每步最多换六组，恰好可达 3,237 类。E 对应的 H 和 J 即使每步允许换十组，也只能互换 | [邻域复核](walk/neighbours.md) |
| 换一种对称要求能否多补点 | 27 种不同删法中，半转对称比四分之一转对称多补 4 点的有 1 种，多补 2 点的有 9 种，另 17 种相同 | [逐项补法](walk/refill.csv) |
| 怎样选择要删的组 | 从相同的 27 个起点调整删法。优先看能同时补几组，比优先看有几组可选，22 次补得更多、5 次相同 | [方法与实例](walk/neighbours.md) · [配对数据](walk/moves.csv) |
| 24 次抽样找到了多少张 188 点图 | 4 次成功，得到 5 类，全部在已有图集中。每个空位至少被两条直线阻挡 | [抽样记录与核验](sampling/README.md) |
| 同样四组共线，删点代价是否相同 | 441 类含四个共线三元组的并集中，6 类只须删两点，435 类须删四点 | [789 类并集的完整核验](walk/README.md) |
| 连续边长上的保证 | 对每个整数 $81\le n\le120$，都有 $D(n)/n\ge54/29$。这个范围内最低构造比例出现在 116 阶 | [逐阶表](data/band/index.csv) · [40 份坐标](data/band/) |
| 固定部分点的代价 | 112 阶一个 200 点核心有 162 种达到 210 点的补法，按方阵对称合并为 45 类 | [计数](completion/expected/counts.csv) · [其他固定核心](fixed/) |
| 允许中途少一个点的作用 | 11 阶同一起点，保持至少 20 点时最短要 84 步，放宽到至少 19 点只需 10 步 | [两条路径](paths/example11.json) · [独立验证](paths/check.py) |
| 多个规模的尝试 | 早期调查共 2,024 次完整试验，516 个不同边长。另附 10 至 1,000,000 阶的公式参数和坐标生成器 | [历史试验](survey/best.csv) · [公式复算](large/README.md) |

## 公开范围 · Scope

This is a research snapshot. No claim of global priority, optimality, peer review or acceptance into an external catalogue is made. The repository contains anonymous coordinates, project-side code and research summaries. Student source code and full manuscripts are excluded. See [sources and attribution](docs/provenance.md) before citing or reusing results.
