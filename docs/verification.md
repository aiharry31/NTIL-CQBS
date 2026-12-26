# 复算指南 · Reproduction

[构型库的提取与整数复核](../atlas/README.md)涵盖同分图、已留存的中途命中与 1,067 份选图。

[首页](../README.md) · [研究问题](research.md) · [数据来源](provenance.md)

[162 点专题](affine-162/README.md)与[新增 20 类 190 点图](../atlas/100-190-additions-20261226.csv)分别可用 `python3 -I -B docs/affine-162/check.py` 和 `python3 -I -B atlas/check_190_additions.py` 检查。

[394 类阻挡直线统计](blocking.md)可运行 `python3 -I -B atlas/blocking.py` 复算逐图表，并独立检查 055、255、260 的全部空位，已接入 `sh check.sh`。

To verify the [finite certificate](../orders/range201/README.md) alone, run `python3 -I -B orders/range201/check.py`. Run `python3 -I -B orders/range201/formats.py` for the 362-point TXT, CSV and RLE. Both are included in `sh check.sh`. To **repeat the searches** for 172 and 200, see [the separate replay instructions](../orders/cycles/README.md).

Run all commands from the repository root. Use Python 3.10+ with assertions enabled. The short check needs only the standard library. The shell scripts target macOS or Linux with a POSIX shell, `cmp`, `mktemp` and `shasum`. For the extended tests install a C++20 compiler. The formal proofs use Lean 4.36.0 with Std. No network access is required during the checks.

~~~sh
python3 -I -B verify.py
sh check.sh
sh check.sh --full
~~~

第一条命令只检查主要点集和路径。第二条增加 SHA-256、反例测试、小棋盘、固定核心、112 阶补法、斜线整数表和插图。第三条再做下表列出的独立计算，使用临时目录，结束时清理本次生成的文件。形式证明、完整邻域重算和启发式搜索重放须单独执行。只运行第二条即可复验主要结论。

| Independent command | What the check establishes |
|---|---|
| `python3 -I -B orders/batch53/check.py` | Validate 282 final point sets, 72 pairs, ten local changes and the current 1,067-size table. |
| `python3 -I -B orders/rotation/check.py` | Compare 16 selected boards and their quarter-turn cores with the archived table. |
| `python3 -I -B orders/rotation/corners.py` | Check 21 configurations and two examples after filling the missing corners. |
| `python3 -B orders/cycles/cycles57.py` | Enumerate both sets of 4,096 possible subsets and check the 12 maximum completions. |
| `python3 -I -B orders/cycles/switch.py` | Compare two-step exchanges on the 38 and 200 grids. |
| `python3 -I -B walk/pilot/check.py` | Check 197 distinct pilot boards, a rejected candidate and the free sites in 102 core tests. |
| `python3 -I -B orders/index.py` | Rebuild the 1,108-size index, 971 improvements and 420 historical program comparisons. Check new hit classes and text downloads. |
| `python3 -I -B orders/credits.py` | Trace 2,024 survey runs, retain ties, check the 500-to-512 input and rebuild all 971 credit rows. This checks archived evidence without rerunning student software. |
| `python3 -I -B orders/eight/check.py` | Check eight final boards against command lines, symmetries and the coordinate lists in the Lean files. |
| `python3 -I -B orders/gallery.py` | Rebuild the archived main and supplementary indexes. |
| `python3 -I -B orders/transfer.py` | Check aggregate window counts and scores. Use the local bases option for full enumeration and local search. |
| `python3 -I -B orders/latest.py` | Check empty starts and all intermediate local edits, scan new windows and rebuild the 46C scores. Catalogue-only ties require local originals for their coordinates. |
| `python3 -I -B orders/span/check.py` | Check 11 additional boards and count the saved symmetry classes. |
| `python3 -I -B orders/cover.py` | Rebuild the intervals covered by each selected witness with strict integer inequalities. |
| `python3 -I -B walk/paired/check.py` | Reconstruct the small examples and the paired starts. Audit both sets of outcomes. |
| `python3 -I -B fixed/groups/check.py` | Check zero-break cases and aggregate identities for 30 archived layers. |
| `python3 -I -B fixed/overlap/check.py --sample` | Check shift profiles and rerun sample cases with C++20. |
| `python3 -I -B large/range_table.py` | Regenerate the 999,991 parameter records and check their canonical digest. |
| `python3 -I -B survey/check.py` | Rebuild 512 boards from the survey and check 257,052,760 pairs. For the four largest sizes, check edit counts only. |
| `python3 -I -B walk/check.py` | Verify all 3,237 cores, extension sites, reachability and connected components of the supplied graph. |
| `python3 -I -B walk/repairs.py` | Reconstruct 789 union classes and check every minimum deletion count. |
| `python3 -I -B sampling/check.py` | Verify 24 trials, 2,256 level records, five hits, their core IDs and all blocking lines. |
| `python3 -I -B walk/exchanges.py` | Check both ten-level tables, replay H and J through six exchanges with two implementations and check both refill optima in 36 trials (27 distinct deletions). |
| `python3 -I -B walk/compare.py` | Replay two rankings from 27 distinct starting deletion sets and verify 54 endpoint optima. |
| `sh family/check.sh` | Rebuild all 14,334 representatives. Test legality and saturation and compare three file hashes. |
| `python3 -I -B large/check.py` | Generate and validate two large constructions by modular arithmetic. |

下列长计算可单独运行。第一条从空盘重跑三个种子。第二条枚举 3,237 个核心各自的六组邻域，并对 H 和 J 完整重跑至十组。可分别使用 `--deep` 和 `--depth 10`。回填程序使用支持 128 位无符号整数的 GCC 或 Clang。运行细节见[抽样](../sampling/README.md)和[换组](../walk/neighbours.md)。

~~~sh
python3 -I -B sampling/check.py --replay 12 18 21
python3 -I -B walk/exchanges.py --deep --depth 10
~~~

新增见证、配对搜索与区间证书的[重算命令](../orders/updates.md)可分别运行。执行 `python3 -I -B fixed/overlap/check.py --full` 可重算完整的逐点交集搜索，耗时较长。整组的 30 层汇总核对不重跑两套穷举程序。

## 直接验算的办法

把每对格点确定的直线写为 $ux+vy=w$。先把点按坐标排序，令 $u$ 为纵坐标差、$v$ 为横坐标差的相反数，再除以它们的最大公因数。这使方向和符号唯一。若有三点共线，至少两个点对会给出相同的三元组 $(u,v,w)$。主验证器还直接枚举三点计算整数行列式。两种做法都避开浮点误差。

- [verify.py](../verify.py) 验证 13 份代表点集、九条路径和连续 40 个边长。40 张图合计 46,829,772 个无序三元组。逐阶表按独立问题计数，百阶等个别图也出现在代表点集中。
- [paths/check.py](../paths/check.py) 另外验证一条 221 步路径，并从头搜索 11 阶例子的最短路。[test_verify.py](../test_verify.py) 包括重复点、越界、共线、错误点数和非法补点测试。
- [check.sh](../check.sh) 复验 [112 阶枚举](../completion/weave112.py)，与保存的五个输出逐字节比较。也可单独运行 `python3 -I -B completion/weave112.py data/featured/N112.txt my-results`，输出目录须尚未存在。
- [大规模例子](../large/check.py) 采用模素数双曲线的分块构造。保留的点满足平移前 $xy\equiv c\pmod p$。若三个点共线，以互素步长参数化直线后模 $p$ 仍是一条直线，与非退化双曲线至多交于两点。因此至少两点模 $p$ 同余。在横、纵跨度均小于 $2p$ 的区域里，同余点的差向量只能沿行、列或两种对角线方向。逐线计数即可排除三点共线。两个例子均不含双曲线外的附加点。
- 百万阶实例取 $p=500009$、$c=250012$，从 $3(p-1)=1500024$ 点出发，裁边删去 $36+34-4=66$ 个点，剩下 1,499,958 个。另一个实例在 984,453 阶取 $p=492227$、$c=1$，剩下 1,476,676 个。

## Lean 与搜索重放

~~~sh
lean --version
lean -j1 lean/S01.lean
lean -j1 lean/S02.lean
sh check-lean.sh
sh fixed/lean.sh
~~~

若默认 Lean 版本不同，可令 `LEAN` 指向已经安装的 Lean 4.36.0 可执行文件的绝对路径。各见证模块独立编译，文件里包含所需点表。首发重新核过 S01、S02。两项存在性命题列出的公理为 `propext`、`Classical.choice`、`Quot.sound`。这些命题没有断言全局最优。组合脚本还包含其他阶数、斜线界和固定核心的模块。按需运行，耗时可能较长。

~~~sh
sh search/replay.sh N112
sh search/replay.sh T05
sh search/replay.sh S01
sh search/replay.sh S02
~~~

重放脚本另接受 T01 至 T04。每个标签对应的程序、种子和截断步数都在 [replay.sh](../search/replay.sh) 中。原运行环境为 Apple clang 16、arm64。跨编译器、标准库或架构时，随机搜索轨迹可能有差异。某些运行一次返回两种对称补法，程序同时检查主输出和补点表。请把重放成功与给定点集的独立数学验证分开记录。

## 更大边长和完整性

[逐阶说明](../orders/README.md)提供坐标导出、母图版本和全部 643 个增删与裁窗结果的重建命令。例行测试不下载外部母图。另行执行 `python3 -I -B large/anchors.py` 可全面检查边界参数，`python3 -I -B large/range_table.py --samples` 会实际生成并核验六个规模，详见[公式说明](../large/README.md)。

[历史表](../survey/best.csv) 的最后四个边长使用 Thomas Prellberg 的存档点集。4000 和 8000 阶原样保留，16000 和 32000 阶分别净增 27 和 64 点。库中只保存相对原图的 [增删表](../survey/edits/)。若已取得同一版本的四张基图，将规范化的零基 TXT 放在同一目录，文件名分别为 4000.txt、8000.txt、16000.txt、32000.txt。

~~~sh
python3 -I -B survey/check.py /path/to/original/boards
shasum -a 256 -c SHA256SUMS
~~~

扩展命令先比对原图 SHA-256，再还原和校验全部 516 张图。首发在具有原图的环境中累计检查 2,131,499,384 个点对。校验表覆盖除其自身以外的版本文件。文件哈希可以发现内容差异，数学正确性需要运行相应检查器。
