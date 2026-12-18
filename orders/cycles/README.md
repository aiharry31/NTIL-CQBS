# 172 和 200 阶，十二个空位能补出几种图？

[首页](../../README.md) · [362 点构造](../range201/README.md) · [搜索参数](search/sessions.json) · [各环坐标和冲突见证](enumeration.json)

**Two reproducible searches from empty grids.** The teacher initiated the experiments and AI tools implemented and ran the searches. Student work and discussions of symmetry motivated these experiments. The searches use neither student software nor student coordinates.

| Grid | Search | Seed | First hit | Best in run | Four hits share | Completions at that score | Classes under square symmetries |
|---|---|---:|---:|---:|---:|---:|---:|
| 172 | [Free200](search/Free200/) | 551172 | 1,227,985 | [314](172/b100.txt) | [308](172/common.txt) | 8 | 4 |
| 200 | [Ray200](search/Ray200/) | 517200 | 1,596,974 | [362](200/b10.txt) | [356](200/common.txt) | 4 | 2 |

The counts are exact **with the indicated common points fixed**. The number of all configurations of either size is unknown here. Both searches returned four hits in two classes. The other two classes at 172 were obtained by completing the common set.

## 从空位到补法

划掉所有穿过两个公共点的直线上的位置。两张底图都剩下 12 个空位。若两个空位的连线穿过一个公共点，就把它们连成一条边。12 个空位本身没有三点共线，因此全部限制都能在这张图上读出。每个偶数环至多取一半顶点，取满一半只能隔点选，有两种选法。

- 172 阶有三个四边形，故有八张图。原命中为 [100](172/b100.txt)、[101](172/b101.txt)、[010](172/b010.txt)、[011](172/b011.txt)。另补出 [000](172/b000.txt)、[001](172/b001.txt)、[110](172/b110.txt)、[111](172/b111.txt)。每次改选一个四边形就是删二补二，八张图的邻接关系构成立方体。
- 200 阶有一个八边形和一个四边形，得到 [00](200/b00.txt)、[01](200/b01.txt)、[10](200/b10.txt)、[11](200/b11.txt) 四张图。任选其中的 10 与 00，交集有 358 点，只有八边形上的八个位置能单独加入。其两种交替选法正好给出原来的两张图。

允许改动公共点后，[独立枚举](twelve57.cpp)对各图检查了全部删除不超过四个旧点的方案。每次换点后若点数不降，仍只能在各自的八张或四张图内移动。对这批起点，想增点就得先降分或某一步至少删五点。尚未证明删五点足够。[逐图计数](local.txt)

对比 38 阶的 [U](U.txt) 与 [V](V.txt)，它们同为 76 点，相差四点。分两步各删二补二有 [X](X.txt)、[Y](Y.txt) 两种中间图。两步恰好耗尽可换的四个位置，只需从两端各自独有的四点中各取两点，检查 36 种搭配。200 阶的 10 和 00 用同一算法得到零种。

## Reproduce

From the repository root, check the two-step exchanges, enumerate both sets of 4,096 subsets and compare the results with all twelve coordinate files.

~~~sh
python3 -I -B orders/cycles/switch.py
python3 -B orders/cycles/cycles57.py
~~~

Run `sh check.sh --full` to include the C++ local move audit. For an optional replay of both searches with a C++20 compiler, choose a new output directory.

~~~sh
python3 -B orders/cycles/paths57.py orders/cycles/search replay
~~~

The replay compares each final coordinate file byte for byte. It checks the hit and progress logs after omitting CPU time. Different compilers or platforms may yield different search paths. The integer checks stand independently of the search.
