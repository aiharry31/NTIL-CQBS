# 构型库 · Configuration archive

[按边长查找](orders.csv) · [按边长和点数查找](counts.csv) · [百阶 192 点逐图索引](100-192.csv) · [逐阶贡献](../orders/batch53/current.csv) · [首页](../README.md)

This snapshot contains **1,222,864 classes on 1,147 grid sizes**. A class identifies point sets up to the eight symmetries of a square of fixed size. It includes intermediate hits, ties, benchmark configurations and derived boards. These counts describe the archive and do not establish optimality or exhaustive enumeration.

## 先看点图

每份 TXT 的首行为边长和点数，随后每行一个从 0 开始的坐标对。下表的“最高”只指本次收录的点图。不同边长分别计算，平移不单独合并。

| 边长 | 最高点数 | 达到该点数的类数 | 各点数合计 |
|---:|---:|---:|---:|
| 100 | [192](100/) | 259 | 80,737 |
| 104 | 196 | 6 | 124,799 |
| 112 | 210 | 45 | 12,260 |
| 172 | 314 | 4 | 24 |
| 200 | 362 | [第一类](200-1.txt) · [第二类](200-2.txt) | 51 |
| 387 | 672 | 1 | 2 |
| 620 | 1,048 | 1 | 1 |
| 755 | 1,275 | 1 | 16 |

**百阶 192 点。** 教师发起、AI 辅助的计算档案 SET4 有 232 类，SET5 补入 3 类，SET6 从 24 个起点进行局部换点，又得到 23 类。另有 [1 类由学生自主运行得到](student-run.txt)，与上述 258 类均不等价。此处只确认运行贡献，程序作者和算法来源待核实。学生图保留原方位，按统一格式从零编号、按坐标排序。交换横纵坐标后即为[规范代表 255](100/255.txt)。

259 类中，25 类在旋转 90° 后不变，14 类仅有 180° 非平凡旋转对称，其余 220 类无非平凡旋转对称。最早展示的 [S01](../data/featured/S01.txt) 和 [S02](../data/featured/S02.txt) 分别对应本版第 55 和第 50 类。表中的编号只适用于本版，跨版对照请用规范坐标的 SHA-256。固定 168 点和固定 184 点的两组试验分别有 745 和 81 种原方位补法，按方阵对称合并后分别有 195 和 24 类。它们已经计入总数。

## 怎样取出坐标

在仓库根目录用 Python 3.10 或更高版本运行，无需联网或安装第三方库。先查逐阶表的 mode 列。atlas 行可按边长、点数和从 1 开始的序号提取。recipe 行用 --selected 提取。第二条命令会输出连续的多张图，每张都有独立首行。

```sh
python3 -I -B atlas/read.py 200 362 2
python3 -I -B atlas/read.py 112 210 --all > all-112-210.txt
python3 -I -B atlas/read.py 100 192 255 --seen
python3 -I -B atlas/read.py 100 192 1 --pose 4
python3 -I -B atlas/read.py --selected 755
python3 -I -B atlas/read.py --selected 31936
```

[逐阶表](orders.csv)给出本库最高点数、达到该点数的类数、各点数合计和此前的选图点数。共有 129 个边长在本库最高点数上有多类构型。最高点数下共 3,957 类，其他类保留作搜索、复现和比较用。

- **直接收录**覆盖 590 个边长，含 1 至 500 的全部整数。1,656,544 条输入记录对应 1,410,646 份不同方位的点集，合并后共 1,222,307 类。输入包括规范化汇总表与重复归档，条数不能解释为独立试验次数。
- **另有 557 个边长**各一份[重建方案](derived.json)，边长与前一组没有交集。以 11 张[公开母图](../orders/bases.csv)为基础，在母图坐标中裁窗、按需跳过一个从零计的点、平移并加入指定点。[原图贡献](../survey/catalogue-credits.csv)和[后续处理](../orders/batch53/current.csv)分别列示。
- [1,067 个边长的选图](selected.csv)均可离线复原。510 份随库保留原坐标次序，557 份由上述方案重建。逐份核对原始 SHA-256。选图与前述两组重叠，不再累加。

## 收录范围与来源

截于 2026-12-18 北京时间 23:17:55，百阶采用 SET6，另列学生自主运行。合并逐阶档案、已成功结束的跨阶和百阶搜索中保留的合法命中与终图、选图、部分固定核心与历史对照数据。包括 [282 次搜索](../orders/batch53/README.md)的全部 13,328 类，逐个边长和点数与[原表](../orders/batch53/classes.csv)相符。未收录尚有冲突的候选、缺少坐标的评分和未完成的运行。未穷尽所有数学构型，也不保证覆盖未存档的中间状态或所有可由参数生成的点集。

[统计表](counts.csv)中 classes 是类数，poses 是输入中实际出现的方位数，rows 含重复记录。C4、C2_only、other 依次按 90° 对称、仅 180° 旋转对称、无非平凡旋转对称划分。其后为可重叠的来源计数。school 表示原版程序输出，expanded 表示扩容版，student_run 表示学生本人运行。程序命中某图本身不能确定首创者，也不能据此判断由谁执行。最终选图的贡献请查[逐阶表](../orders/batch53/current.csv)。

## 完整复核

```sh
python3 -I -B atlas/read.py --check
c++ -O3 -std=c++17 atlas/validate.cpp -o /tmp/ntil-validate
python3 -I -B atlas/read.py --stream | /tmp/ntil-validate
python3 -I -B atlas/read.py --derived | /tmp/ntil-validate --derived
```

第一条检查解码摘要、分组计数、百阶和 200 阶单图、原搜索统计及选图。后两条管道分别核查直接收录的全部代表和母图及派生图。检查坐标范围、重复点、规范次序及旋转类型后，按过定点的方向分桶，在桶内用整数行列式确认共线性。若与上一张同阶合法图相比只加入少量点，任何新共线三元组都必含新点，只需以每个新增点为定点检查。裁窗和平移保持合法性，派生部分由读取程序核对母图和输出摘要，再检验新增点。

### 数据格式

[分块索引](blocks.csv)按编号列出边长范围、类数、分片数及解压后 SHA-256。将 data 下同块分片按编号拼接，依次解 Base64 和 XZ。每条记录用无符号 LEB128 编码，依次为 n、k、来源掩码、方位掩码、旋转群阶 r、输入次数，随后为向上取整的 k/r 个轨道最小格号的增量，初值为零。格号为 x·n+y。恢复旋转轨道再排序即可得到规范代表。seeds 和 selected 文本分片用相同的外层编码，解压后是连续坐标文件。

--stream 每行输出六个头字段及完整的 k 个格号。方位编号 0 至 7 的第 2 位为 1 时先互换两列，再按低两位的值重复变换 (x,y) → (n−1−y,x)。同一方位用最小编号。--seen 仅还原输入出现过的方位。来源按位取并集，最低位起依次为

```text
0 reference, 1 interval, 2 frozen201, 3 batch282, 4 family,
5 PX1, 6 SET4, 7 school, 8 expanded, 9 survey, 10 search,
11 sprint, 12 gpu, 13 additional runs and merged sets, 14 cycles,
15 public examples, 16 core184, 17 core168, 18 selected,
19 archived boards, 20 student_run
```

frozen201 是 1 至 201 阶的 45,888 类固定对照集。SET4 是其中百阶 192 点的 232 类。SET6 编号见[逐图索引](100-192.csv)。来源标记反映文件中可核实的收录关系，多个标记可能来自同一条计算路径。
