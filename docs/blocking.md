# Blocking lines in 394 configurations · 百阶构型的阻挡直线

[项目首页](../README.md) · [逐图坐标索引](../atlas/100-192.csv) · [点图](../atlas/gallery/README.md) · [统计 CSV](../atlas/100-192-blocking.csv) · [复核程序](../atlas/blocking.py)

## 样本与结论

本研究固定使用 2026-12-21 归档的百阶 192 点构型，按正方形的旋转与反射归并为 394 类。每个代表有 9,808 个空格点。定义 $b_S(q)$ 为经过空位 $q$、同时经过构型 $S$ 中两个旧点的不同直线数。记 $m(S)=\min_{q\notin S} b_S(q)$。

| 每图的最小阻挡直线数 $m(S)$ | 类数 |
|---:|---:|
| 0 | 0 |
| 1 | 347 |
| 2 | 41 |
| 3 | 6 |
| 合计 | 394 |

全部样本都无法保持原有 192 点并直接插入一个新点。下列六类的每个空位至少被三条直线阻挡。

| 构型号 | 恰有三条阻挡线的空位数 |
|---|---:|
| [001](../atlas/gallery/view/001.md) | 40 |
| [054](../atlas/gallery/view/054.md) | 48 |
| [055 · S01](../atlas/gallery/view/055.md) | 68 |
| [255 · 学生自主运行](../atlas/gallery/view/255.md) | 76 |
| [392](../atlas/gallery/view/392.md) | 72 |
| [393](../atlas/gallery/view/393.md) | 40 |

另一张学生自主运行图 [260](../atlas/gallery/view/260.md) 的最小值为 2，恰有 4 个空位达到该值。两张学生图的运行来源仍按[公开索引](../atlas/100-192.csv)和[贡献说明](../README.md)记录，程序作者与算法来源待核实。原始方位见[第一张](../atlas/student-run.txt)和[第二张](../atlas/student-run-2.txt)，交换横纵坐标分别得到 255、260 的规范代表。旋转和反射保持阻挡线计数。

S01 原坐标与编号 055 完全一致。三张图的统计如下。

| 构型 | 最小值 | 达到最小值的空位数 | 最大值 |
|---|---:|---:|---:|
| 055 (S01) | 3 | 68 | 20 |
| 255 | 3 | 76 | 18 |
| 260 | 2 | 4 | 21 |

## 为什么阻挡线数等于指定空位的最少删点数？

对合法构型 $S$ 和原空位 $q$，任何经过 $q$ 的阻挡线恰含两个旧点。不同阻挡线只在 $q$ 相交，因此这些点对互不相交。若要加入 $q$ 并保留其他未删的旧点，必须从每对至少删去一个点。反过来，从每对恰删一个以后，加入 $q$ 不可能形成三点共线；所有完全由旧点组成的三元组原本就合法。因此所需的最少删点数恰好为 $b_S(q)$。

例如 S01 的空位 $(0,78)$ 受到 $x=0$、$y=78$、$x+y=78$ 三条直线阻挡。对应的旧点对为 $(0,32),(0,47)$，$(85,78),(88,78)$，以及 $(68,10),(73,5)$。至少删去三个旧点才可加入此点。删除三点并只加入该点，点数会降到190。

若另一合法构型 $T$ 的点数超过192，取任一 $q\in T\setminus S$，同样有 $|S\setminus T|\ge b_S(q)\ge m(S)$。还须同时满足所有新点间的约束，并且加入的新点数严格大于删去的旧点数。因此 $m(S)$ 只给出必要的旧点损失下界。此次统计仅覆盖上述固定的394类，未确定可净增点数、最短改进距离或全局最优值。仍有 $192\le D(100)\le200$。

## 复核方法

在项目根目录运行以下命令。只需要 Python 3.10+ 标准库。

```sh
python3 -I -B atlas/blocking.py
python3 -I -B atlas/blocking.py --emit > /tmp/100-192-blocking.csv
cmp /tmp/100-192-blocking.csv atlas/100-192-blocking.csv
```

程序校验冻结的索引前394条记录的 SHA-256、各坐标文件的 SHA-256、点数、边界、方阵对称规范形式和类间去重。对每对旧点 $(x,y),(u,v)$，以 $g=\gcd(|u-x|,|v-y|)$ 得到最简整数方向 $((u-x)/g,(v-y)/g)$，沿两向逐个标记整条直线内的棋盘格。每个旧点的标记数必须恰为191，这同时排除共线三元组。对 055、255、260 另以从每个空位出发的无向整数斜率分组法逐格复核。发布前另用整数直线方程 $Ax+By=C$ 逐列独立核对全部394类的3,864,352个空位，直方图完全一致。

CSV 每行对应一个既有编号，`sha256` 连接到规范坐标文件，`empty_sites` 为9808，`min_lines`、`sites_at_min`、`max_lines` 分别是最小阻挡线数、达到最小值的空位数和最大阻挡线数。`sites_j` 表示恰受 $j$ 条线阻挡的空位数。其和恒为9808。

## External discussion · 国际交流

Ed Pegg 在 2026-12-18 发表的计算笔记 [Perfect Mondrian partitions: equal-area rectangle dissections and new bounds for the Mondrian art problem](https://community.wolfram.com/t/perfect-mondrian-partitions-equal-area-rectangle-dissections-and-new-bounds-for-the-mondrian-art-problem/28906) 中，专设 No three in a line 一节，署名介绍项目师生的 AI 辅助192点成果，链接[百阶原提交 #6](https://github.com/ThomasPrellberg/ntil/issues/6)及教授的[构型目录](https://thomasprellberg.github.io/ntil/#n=100)，绘图并通过精确斜率及整数步长检查其合法性和无法直接加点的性质。原提交的 RLE 坐标与项目的 [S01](../data/featured/S01.rle) 及 [第055类](../atlas/100/055.txt) 相同。我们将该观察推广为对现有图库的逐图阻挡线统计。

Wolfram Community 编辑委员会将 Ed Pegg 的整篇文章选入 Staff Picks，并将 Featured Author 及相应徽章授予文章作者。项目成果作为被引用和分析的构型之一。[官方规则](https://community.wolfram.com/guidelines)说明编辑精选的性质和遴选依据，并明确它不等于同行评审。此次团队获得的是文章中的署名引用及数学分析。[编辑委员会通知](https://community.wolfram.com/t/28906/2)

## English summary

For an empty site $q$, let $b_S(q)$ count lines through $q$ and two points of a valid configuration $S$. The pairs of occupied sites on these lines are disjoint. To insert $q$, at least one point from each pair must be removed. Removing one from each pair suffices, so the minimum number of deletions is $b_S(q)$. A larger configuration must also accommodate multiple new sites simultaneously. For these saturated configurations, the minimum of $b_S(q)$ over empty sites is thus a lower bound on the number of original points that must be removed in any strict improvement.

Among the 394 archived symmetry classes at 100 × 100 with 192 points, this minimum is 1, 2 or 3 for 347, 41 and 6 classes respectively. In particular, S01 (055), the example discussed by Ed Pegg, has minimum 3 on 68 sites. Student-run 255 has minimum 3 on 76 sites and student-run 260 has minimum 2 on four sites. The two student-run examples retain their archived attribution. The procedure verifies this finite library, with no assertion about all 192-point configurations or the optimum.
