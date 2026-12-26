# 百阶十二元仿射对称的 162 点极值

On a \(100\times100\) integer grid, the maximum size of a no-three-in-line set invariant under a real invertible affine group of order 12 is **162**. The unrestricted problem has the known bounds \(192\le D(100)\le200\). This project-side result used teacher-led, AI-assisted proof development, implementation and checking.

![百阶方格上的 162 点取等构型](witness.svg)

[取等坐标 · Witness coordinates](points.txt) 中每行一个零基坐标对。图含 13 个十二点轨道和一个 I 型六点轨道。已有两条核验路线确认 695,520 组三点均无共线，且点集在群的全部变换下封闭。

## 归约 · Reduction

设候选至少有 162 点。对任一在这 \(t\) 个点上取整值的非常数仿射函数，把取值排序后按次序奇偶拆成两列。每个值最多出现两次，每列相邻值至少差 1，所以离差平方和至少为 \(L=t(t^2-4)/48\)。方格内的横、纵坐标以及像点的横、纵坐标，离差平方和至多 \(U=166650\)。这里 \(L>U/2\)。

对像坐标 \(f=ax+by+c\)，独立把 \(a,b\) 随机舍入到相邻整数并保持期望。若有非整数系数，\(f\) 减去舍入后的线性形式对每个舍入结果都是非常数整值形式，其期望离差平方和却至多 \(U/2\)。因此线性系数为整数，代入一个格点也给出整数平移量。若两个系数的绝对值为 \(a\ge b\ge0\)，展开 \(W(ax\pm by)=abW(x\pm y)+a(a-b)W(x)-b(a-b)W(y)\)，其中 \(W\) 为离差平方和。此式给出 \(W(ax\pm by)\ge a^2(L-U/4)\)，故 \(a\le1\)。

群的矩阵行向量及其反号构成一个在右乘群元素下不变的集合，且含两轴。仅两轴至多给出八元群。若两斜向都出现，该集合的外积和为 \(6I\)，矩阵都须正交，同样至多八元。因此十二元群恰含一种斜向。反射一轴并移到公共不动点后，作用就是对 \(X,Y,Z=-X-Y\) 做排列及同时变号。六阶元素 \((X,Y)\mapsto(-Y,X+Y)\) 的矩阵 \(A\) 满足 \(\det(I-A)=1\)，所以群心是格点。正负像都在方格内，故 \(|X|,|Y|,|Z|\le49\)。

The reduction uses integer values and a variance bound to force integral affine maps, then uses the twelve group elements to identify the action with permutations and simultaneous sign reversal of \(X,Y,Z=-X-Y\). Every occupied orbit lies in the integer hexagon \(|X|,|Y|,|Z|\le49\). The centre is excluded since it is collinear with any point and its opposite.

| 轨道 · Orbit | 代表 · Representative | 点数 · Size |
|---|---|---:|
| 普通 · Ordinary | \((u,v,-u-v)\), \(0<u<v,\ u+v\le49\) | 12 |
| I 型 · Type I | \((0,t,-t)\), \(1\le t\le49\) | 6 |
| II 型 · Type II | \((s,s,-2s)\), \(1\le s\le24\) | 6 |

I 型每组在 \(X=0\) 上占两点，II 型每组在 \(X=Y\) 上占两点，因此每类至多取一个。Each special type can occur at most once because its orbits share a line with two points per orbit.

## 两条有限核验路线 · Two computational checks

**先排除 14 个普通轨道。** 两套实现独立搜索一个必要条件模型，限制标号 \(u,v,u+v\)、差值标号 \(v-u,2u+v,u+2v\)、中心射线以及三个不同轨道各出一点的共线。完整合法组合必通过这些条件。主线分 176 个分片，独立路线分 48 个分片，均无解。[主线分片](main-no14.csv) · [独立分片](independent-no14.csv)

**主线先放普通组。** 完整几何模型也检查两点来自同一轨道的共线。枚举 22,974 个分片得到 [255 个不同的十三轨道核心](cores.txt)。逐核心尝试加两类六点轨道。核心 211 可分别加 \(I_{28}\) 或 \(II_4\)，一起加入则会产生共线。所有核心均无法同加。 [完成分片](main-cores13.csv) · [主线源码](main/)

**独立路线先固定 II 型。** 1,176 对特殊轨道中，76 对在自身已含共线，剩下 1,100 对按 24 个 II 型标号分片。程序维护仍能与当前普通组共存的 I 型标号，并检验实际共线。每片均无法容纳 13 个普通组。这条路线独立于上述 255 核心表。 [24 份分片摘要](independent-no168.csv) · [独立源码](independent/)

Both searches rule out fourteen ordinary orbits even under relaxed necessary conditions. The main implementation enumerates all legal sets of thirteen ordinary orbits and checks both special orbits on each core. The independent implementation fixes a special pair first and searches for thirteen compatible ordinary orbits. With at most twelve ordinary orbits, even two specials give at most 156 points. With thirteen ordinary orbits, at most one special can be added, giving \(13\cdot12+6=162\).

## 构型计数 · Counting the extremizers

| 口径 · Counting convention | 数量 · Count |
|---|---:|
| 中心和斜向统一的标准形 · Normal forms with centre and diagonal fixed | 53 |
| 放回原方格的不同坐标集 · Distinct point sets on the fixed grid | 448 |
| 方格旋转和镜像归并 · Classes under square rotations and reflections | 110 |

[标准形表](extremizers.txt) 每行是零基核心编号、特殊类型、特殊标号和半径 \(R\)。52 份的 \(R=49\)，每轴有两个可放置中心。另一份 \(R=48\)，每轴有四个中心。两种斜向合计 \(2(52\cdot2^2+4^2)=448\)。将这些坐标集按方格的八种旋转和反射归并得 110 类。The normal forms can be rebuilt from the orbit parameters; shifting and reflecting them into the fixed square gives the 448 sets.

## 复核 · Reproduction

从仓库根运行 `python3 -I -B docs/affine-162/check.py`，验证坐标、示意图、分类及精简分片账目。分片摘要记录已完成的枚举，完整无解证明可通过源码重算。

- 用 C++20 编译 `main/hexsplit.cpp`。参数为 `49 0 14 开始编号 结束编号 秒数 停止文件`。结束编号是开区间端点，按主线 14 组表的分片边界运行。
- 用 C++20 编译 `main/enum13.cpp`。参数为 `13 1 3 2 开始编号 结束编号 秒数 停止文件`。秒数为 0 时只列分片。搜索时只纳入正常返回 `DONE` 的分片，收集其中的 `PACK` 行并按普通轨道表去重。编译 `main/extend13.cpp`，在暂存目录用核心表的绝对路径作为参数，最后三列是可加 I、可加 II、可同加的数量。
- 用 C++20 编译 `independent/hex_independent.cpp`。原 14 组搜索按标号 48 切分，含 48 的分支用 `target-clique 49 14 秒数 分片号`，不含 48 的分支按下一标号切分，对应 `target-skip-clique 49 14 秒数 分片号 48`。应以每片的完整结束标记和零解摘要为准。
- 用 C++20 编译 `independent/hex_special_extension.cpp`。参数为 `49 13 s s+1 秒数 fixed-II`，依次代入 \(s=1,\ldots,24\)。各片以 `fixed_end` 和 `NO` 为完成凭据。计时中止的分片须补齐；各实现访问的节点数可以不同。
