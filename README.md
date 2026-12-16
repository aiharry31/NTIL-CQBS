# NTIL-CQBS · 三点不共线

**How many points can we place on a 100 × 100 integer grid if no line may contain three?**

We exhibit two disjoint sets of 192 points. Each is invariant under a quarter-turn. An exact check of either set gives a lower bound. The upper bound of 200 follows by counting at most two points per row.

$$192 \leq D(100) \leq 200.$$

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
| 188 点核心还能怎样移动 | 以 3,174 个核心为起点，每步最多换六个四点组，在所附图上可达 3,237 类，其中 102 类可直接添点 | [交换图](walk/reach.csv) |
| 同样四组共线，删点代价是否相同 | 441 类含四个共线三元组的并集中，6 类只须删两点，435 类须删四点 | [789 类并集的完整核验](walk/README.md) |
| 连续边长上的保证 | 对每个整数 $81\le n\le120$，都有 $D(n)/n\ge214/115$。这个范围内最低比值出现在 115 阶 | [逐阶表](data/band/index.csv) · [40 份坐标](data/band/) |
| 固定部分点的代价 | 112 阶一个 200 点核心有 162 种达到 210 点的补法，按方阵对称合并为 45 类 | [计数](completion/expected/counts.csv) · [其他固定核心](fixed/) |
| 允许中途少一个点的作用 | 11 阶同一起点，保持至少 20 点时最短要 84 步，放宽到至少 19 点只需 10 步 | [两条路径](paths/example11.json) · [独立验证](paths/check.py) |
| 多个规模的尝试 | 2,024 次完整试验，516 个不同边长。另附边长 984,453 和 1,000,000 的显式构造程序 | [试验汇总](survey/best.csv) · [大规模例子](large/check.py) |

## 关于项目 · Credits

两名学生先完成 186 点构造。教师随后组织核验和扩展研究。学生对旋转对称与局部搜索的探索、其他校内参与者提供的程序、公开文献和构造目录分别作出了贡献。S01、S02 是教师发起、AI 辅助编程及运行的后续空盘搜索结果。它们没有以学生的坐标为初态。

This is a research snapshot. No claim of global priority, optimality, peer review or acceptance into an external catalogue is made. The repository contains anonymous coordinates, project-side code and research summaries. Student source code and full manuscripts are excluded. See [sources and attribution](docs/provenance.md) before citing or reusing results.
