# 数据、贡献与引用 · Provenance

[首页](../README.md) · [研究摘要](research.md) · [复算指南](verification.md)

## 2 至 201 阶及后续计算

[区间表](../orders/range201/cover.csv)逐张标注来源。27 张直接来自 Flammenkamp 集合、Thomas Prellberg、Mitchell Riley、Harrison Green 和 kiro_conic 等公开来源，另 44 张选自项目档案。172 阶 312 点曾作为校内原版运行的输出归档，但与 [kiro_conic 的公开图](https://rstation.ai/problems/no_three_in_line/papers/22) 逐点相同，因此按原作者标注。后来 172 阶的 [314 点](../orders/cycles/172/b100.txt) 来自独立空盘搜索。教师发起后续空盘搜索，AI 编写并运行程序。学生的百阶探索和对称性讨论提供启发。其他同学亦使用 AI 参与计算探索，不据此推定特定程序或某一阶的发现者。

[当前表](../orders/batch53/current.csv)保留此前选图及校内原版的点数。161、162 阶独立空盘搜索得到同分图，旧表保留原来的跨阶来源。200 阶的原版成绩为 360，后续 Ray200 的 362 点由独立空盘运行取得。201 至 206 阶直接沿用同一图。各类来源和复核范围见[当前试验说明](../orders/batch53/README.md)。

## 贡献与公开范围

Two students obtained the 186-point configuration before the teacher joined the verification effort. Other participants contributed code and examples. The teacher initiated follow-up experiments, with AI assistance in implementation, analysis, writing and verification. The public labels describe evidence and do not determine manuscript authorship.

| 标记 | 来源和含义 |
|---|---|
| P | kiro_conic 的百阶 184 点起点，见 [rStation 论文 22，v4](https://rstation.ai/problems/no_three_in_line/papers/22)，补充材料 sets/n100.txt |
| C | 两名学生完成的 186 点构造，P 为复现起点。原学生程序未公开 |
| A | 另存的校内 188 点构造，首次命中经过和个人分工未定 |
| B | Thomas Prellberg 公开的百阶 188 点对照图，见 [构造目录](https://thomasprellberg.github.io/ntil/#n=100) |
| E | 教师转来的 190 点构造。它与 A、B、C 各自经旋转和反射后最多重合 4 点。原始运行和发现者待核 |
| T01–T05 | 教师侧后续计算的 190 点代表。算法参考了学生的探索、公开研究和 E 的结构 |
| S01、S02 | 教师发起，AI 辅助实现与运行。两个空盘搜索均未直接运行学生程序或用学生坐标初始化 |
| N112 | 112 阶的 210 点见证。完整旋转组与对角点对混合搜索，随后做精确补点 |

[81–120 阶](../data/band/index.csv) 中 81 和 82 阶沿用 Harrison Green 的 80 阶图扩边。101、102 阶使用 E 或其 188 点核心。103、105、107、115 和 117 阶改用后续空盘搜索结果，标记为 search。[命中表](../orders/hits.csv)记录对应种子与步数。其他行按复制、扩大边界、裁窗和扩充标注。同一母图可能给出多个边长的结果。历史调查涉及的公开构造另见 [目录署名表](../survey/catalogue-credits.csv)。

[合并索引](../orders/README.md)将旧调查、连续构造、小规模实验、增删点和裁窗分列来源。[母图清单](../orders/bases.csv)给出外部坐标来源与规范化文本哈希，原作者见[目录署名表](../survey/catalogue-credits.csv)。[素数参数](../large/README.md)来自教师发起的后续计算，采用公开的模双曲线构造配合边界补点和裁剪。此前调查中校内程序的作用见[原版程序对照](../orders/school.csv)。

### 跨阶实验的程序与贡献

[逐阶贡献](../orders/credits.csv)按[完整试验记录](../survey/trials.csv)追溯程序和起始图。原版 student-cpp 指学生一侧提供的 C++ 程序原样编译运行。其个人分工和早期辅助编程情况待核，不能将其直接归为两名学生独立编写。百阶 186 点的网页程序另有记录。教师发起后续跨阶实验，AI 组织运行、编写新程序、处理公开构造和核验结果。school-cpp-expanded 沿用校内程序，经教师侧扩容后运行。

[按阶查询及接力实例](../orders/README.md)区分程序来源、输入来源和代表图。只要两条路线各自达到表中点数，就保留并列证据。同阶接续若点数未增，保留运行记录，不重复计入增量。公开母图的贡献仍归原作者。试验编号用于定位证据，不表示发现顺序。公开材料可以复算分类，不包含学生源码。

## 数据字典

- [主点集](../data/featured/) 的 TXT 首行是边长和点数，后续每行一个 x、y 坐标对。坐标从 0 开始。CSV 表头为 x,y。RLE 用 x 表示列，y 表示行，图示以左上为原点。o 为选中，b 为空，美元符号换行，叹号结束，前置数字指定重复数。
- [路径](../data/paths/) 的每项有正负号，分别表示加入和移除。用 $100x+y$ 编号。PC、CA、CB 每步处理一对中心对称点，PA 和 out 文件每步处理一个完整的四点旋转轨道。high 表示另一条保留点数较高的路径。out 表示到达与起点不交的图，文件本身不承诺最短。[11 阶例子](../paths/example11.json) 用 $11x+y$ 编号，每步只动一个点。
- [D 版种子](../family/seeds/) 按文件名顺序连接。每行是编号、两个零、点数及用 $100x+y$ 编号的点。对应的种子来源在 [sources.csv](../family/sources.csv)。按八种方阵对称的字典序最小像去重，所有比较使用完整坐标。
- [换组图](../walk/) 的 core 文件按编号连接。每行是一个核心的 47 个轨道，前 3,174 行是起点。每个轨道以 $0\le x,y<50$ 的唯一代表编码为 $50x+y$。free 表的第一列是一基行号，第二列是可以单独加入的四个位置所成的轨道。
- [指定删法与回填](../walk/refill.csv) 从 core 所指的点集移除 removed 中的完整组，沿用上述轨道编号。order 为 4 或 2，分别按四分之一转或半转补点。added 列用 $100x+y$ 记录一种最优补法，total 含保留下来的点。各行的删除选择固定。
- [24 次分层抽样](../sampling/README.md) 属于教师发起、AI 实现的后续独立实验。每个种子只计一次完整运行。保留分层整数、目标命中和最终点集。该批次与历史调查、核心表可能重叠。
- [其他输出](../data/other/experiments.txt) 每行先给出运行标签、边长、点数，之后是连续的横纵坐标对。98 个输出包含重复、局部变化和早期结果。同一标签要结合边长、点数阅读。其余四张单图保存了较早的 104、126、352、354 阶构造。
- [历史试验表](../survey/trials.csv) 的 trial 是本批次的行号。k 为本次结果，effective 为当时目录含推算方式的下界，stored 表示是否有同阶直接收录项。delta 为前两者之差。program 标为 student-cpp 的运行直接使用校内程序，school-cpp-expanded 是另行扩展的版本。start 区分空盘、目录图、前一次试验和其他派生输入。并列时 [代表表](../survey/best.csv) 只选一项。[分块坐标](../survey/boards/) 每行是 trial、边长、点数及连续坐标对。sha256 指向还原后的 TXT。
- [目录比较](../data/band/catalogue.json) 用 2026-12-16 11:15 UTC 留存的 [Prellberg 目录](https://thomasprellberg.github.io/ntil/) 数值片段。12 月 15 日调查的目录快照与其原始 SHA-256 相同。结果仅与这些历史数值比较。请勿据此推断当前排名。
- 大规模裁剪的数学背景参见 [Kovács、Nagy、Szabó 的构造 2.7 与定理 2.8](https://arxiv.org/pdf/2508.07632#page=7)。[大规模检查程序](../large/check.py) 独立生成两个实例。

## 后续逐阶归属

[46C 历史表](../orders/latest.csv)记录每阶所选图的取得方式，另列原程序的同阶点数、母图边长、源程序和试验号。并列看 matches，重用早期成果要沿母图追溯。例如 477 阶的 812 点沿用校内原版第 1739 次试验得到的 475 阶图。174 阶的补点从 172 阶公开图开始。公开图来源见[逐图摘要和链接](../orders/transfer-bases.csv)及[原作者表](../survey/catalogue-credits.csv)。

[后续空盘程序](../orders/eight/)由教师发起，AI 辅助编写和运行。121 至 160 阶沿用算法，按棋盘扩大内部表容量。[配对试验](../walk/paired/)比较同一套后续程序的两种评分。上述计算均未使用学生源码。百阶 E 的发现者和校内程序的个人分工仍待核实。

## 引用与复核

Please cite **NTIL-CQBS**, the exact Git commit, the witness or table identifier, and its original source where applicable. To reproduce a discrepancy, include the commit, command, tool versions and the smallest conflicting input. Please keep any report free of personal information.

首发包含匿名坐标和经过筛选的项目研究代码。未包含学生源代码、原始通信、身份资料、未定稿论文和完整工作日志。项目不指定个人作者排序。尚未选定统一的开放许可，外部材料保留原有来源和使用条件。
