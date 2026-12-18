# 362 points on a 200 × 200 grid

[Coordinates](points/200_362.txt) · [CSV](points/200_362.csv) · [RLE](points/200_362.rle) · [All 71 witnesses](cover.csv) · [Search and replay](../cycles/README.md) · [Project](../../README.md)

**For every integer $2 \le n \le 201$, there is a subset of the $n \times n$ integer grid with more than $1.8n$ points and no three collinear.**

Let $D(n)$ denote the maximum size of such a set. If a configuration of $k$ points fits an $m \times m$ grid, its unchanged coordinates also fit every larger square. For a row $[a,b]$ of the certificate we check $m\le a$ and $5k-9b>0$. Then $5D(n)\ge 5k>9n$ throughout that row. The rows partition the integers from 2 through 201.

The last row uses 362 points on a 200 × 200 grid. In zero-based coordinates, 360 points form 90 complete quarter-turn orbits. The remaining two are $(52,52)$ and $(147,147)$. The configuration is invariant under a half-turn. It also works for $n=201$, where $5\cdot362-9\cdot201=1$. This is a finite construction result. It leaves the optimum at 200 and the unbounded problem open.

## Offline check

Run from the repository root with Python 3.10+.

~~~sh
python3 -I -B orders/range201/check.py
python3 -I -B orders/range201/formats.py
~~~

The first check validates hashes, cardinality, coordinates, distinctness, directions and all interval endpoints. The second compares TXT, CSV, RLE and the output of Ray200 with seed 517200. The full repository test also runs [a separate determinant check](triples.cpp) on all 205,825,024 triples, including 7,840,920 in the last witness.

## 区间证书与来源

27 张直接来自 [Prellberg 目录](https://thomasprellberg.github.io/ntil/)，逐图保留原署名和出处。其中 172 阶 312 点与 kiro_conic 的公开图逐点相同，校内原版从目录图开始运行并保留了它。其余 44 张选自项目档案，含校内原版程序、教师与 AI 的后续搜索和已有构造的再利用。200 阶这张图来自教师发起、AI 编写并运行的独立空盘搜索。各阶的其他构造见[逐阶表](../batch53/current.csv)。区间证书保留第一次完成覆盖时选用的坐标，后来同阶点数的提高不改变原证书。

下表用 $5k-9b$ 检查每段最右端的余量。坐标文件首行为边长与点数，后面每行一个从零起算的整数点。若同一行右端大于构造边长，直接把原坐标放入更大的网格即可。

| 适用边长 | 构造边长 | 点数 | 余量 | 来源 |
|---:|---:|---:|---:|---|
| 2 | [2](points/2_4.txt) | 4 | 2 | [Flammenkamp collection](https://wwwhomes.uni-bielefeld.de/achim/no3in/readme.html) |
| 3 | [3](points/3_6.txt) | 6 | 3 | [Flammenkamp collection](https://wwwhomes.uni-bielefeld.de/achim/no3in/readme.html) |
| 4 | [4](points/4_8.txt) | 8 | 4 | [Flammenkamp collection](https://wwwhomes.uni-bielefeld.de/achim/no3in/readme.html) |
| 5 | [5](points/5_10.txt) | 10 | 5 | [Flammenkamp collection](https://wwwhomes.uni-bielefeld.de/achim/no3in/readme.html) |
| 6 | [6](points/6_12.txt) | 12 | 6 | [Flammenkamp collection](https://wwwhomes.uni-bielefeld.de/achim/no3in/readme.html) |
| 7 | [7](points/7_14.txt) | 14 | 7 | [Flammenkamp collection](https://wwwhomes.uni-bielefeld.de/achim/no3in/readme.html) |
| 8 | [8](points/8_16.txt) | 16 | 8 | [Flammenkamp collection](https://wwwhomes.uni-bielefeld.de/achim/no3in/readme.html) |
| 9 | [9](points/9_18.txt) | 18 | 9 | [Flammenkamp collection](https://wwwhomes.uni-bielefeld.de/achim/no3in/readme.html) |
| 10–11 | [10](points/10_20.txt) | 20 | 1 | [Flammenkamp collection](https://wwwhomes.uni-bielefeld.de/achim/no3in/readme.html) |
| 12–13 | [12](points/12_24.txt) | 24 | 3 | [Flammenkamp collection](https://wwwhomes.uni-bielefeld.de/achim/no3in/readme.html) |
| 14–15 | [14](points/14_28.txt) | 28 | 5 | [Flammenkamp collection](https://wwwhomes.uni-bielefeld.de/achim/no3in/readme.html) |
| 16–17 | [16](points/16_32.txt) | 32 | 7 | [Flammenkamp collection](https://wwwhomes.uni-bielefeld.de/achim/no3in/readme.html) |
| 18–19 | [18](points/18_36.txt) | 36 | 9 | [Flammenkamp collection](https://wwwhomes.uni-bielefeld.de/achim/no3in/readme.html) |
| 20–22 | [20](points/20_40.txt) | 40 | 2 | [Flammenkamp collection](https://wwwhomes.uni-bielefeld.de/achim/no3in/readme.html) |
| 23–25 | [23](points/23_46.txt) | 46 | 5 | [Flammenkamp collection](https://wwwhomes.uni-bielefeld.de/achim/no3in/readme.html) |
| 26–28 | [26](points/26_52.txt) | 52 | 8 | [Flammenkamp collection](https://wwwhomes.uni-bielefeld.de/achim/no3in/readme.html) |
| 29–32 | [29](points/29_58.txt) | 58 | 2 | [Flammenkamp collection](https://wwwhomes.uni-bielefeld.de/achim/no3in/readme.html) |
| 33–36 | [33](points/33_66.txt) | 66 | 6 | [Flammenkamp collection](https://wwwhomes.uni-bielefeld.de/achim/no3in/readme.html) |
| 37–41 | [37](points/37_74.txt) | 74 | 1 | [Flammenkamp collection](https://wwwhomes.uni-bielefeld.de/achim/no3in/readme.html) |
| 42–46 | [42](points/42_84.txt) | 84 | 6 | [Flammenkamp collection](https://wwwhomes.uni-bielefeld.de/achim/no3in/readme.html) |
| 47–52 | [47](points/47_94.txt) | 94 | 2 | [Thomas Prellberg](https://oeis.org/A272651/a272651_15.txt) |
| 53–58 | [53](points/53_106.txt) | 106 | 8 | [Thomas Prellberg](https://oeis.org/A272651/a272651_15.txt) |
| 59–65 | [59](points/59_118.txt) | 118 | 5 | [Thomas Prellberg](https://oeis.org/A272651/a272651_15.txt) |
| 66–73 | [66](points/66_132.txt) | 132 | 3 | [Thomas Prellberg & Mitchell Riley](https://wwwhomes.uni-bielefeld.de/achim/no3in/readme.html#f) |
| 74–82 | [74](points/74_148.txt) | 148 | 2 | [Thomas Prellberg](https://wwwhomes.uni-bielefeld.de/achim/no3in/readme.html#C) |
| 83–88 | [80](points/80_160.txt) | 160 | 8 | [Harrison Green](https://thomasprellberg.github.io/ntil/) |
| 89–93 | [89](points/89_169.txt) | 169 | 8 | 项目存档 · 项目留存构造 |
| 94–98 | [94](points/94_178.txt) | 178 | 8 | 项目存档 · 项目留存构造 |
| 99–104 | [99](points/99_188.txt) | 188 | 4 | 项目存档 · 大棋盘裁窗 |
| 105–111 | [105](points/105_200.txt) | 200 | 1 | 项目存档 · 空盘搜索 |
| 112–116 | [112](points/112_210.txt) | 210 | 6 | 项目存档 · 项目留存构造 |
| 117–122 | [117](points/117_220.txt) | 220 | 2 | 项目存档 · 空盘搜索 |
| 123–126 | [123](points/123_228.txt) | 228 | 6 | 项目存档 · 从空盘搜索 |
| 127–128 | [127](points/127_232.txt) | 232 | 8 | 项目存档 · 校内原版 C++ |
| 129–131 | [129](points/129_236.txt) | 236 | 1 | 项目存档 · 从空盘搜索 |
| 132–135 | [132](points/132_244.txt) | 244 | 5 | 项目存档 · 从空盘搜索 |
| 136–139 | [136](points/136_252.txt) | 252 | 9 | 项目存档 · 从空盘搜索 |
| 140–142 | [140](points/140_256.txt) | 256 | 2 | 项目存档 · 从空盘搜索 |
| 143–144 | [143](points/143_260.txt) | 260 | 4 | 项目存档 · 从空盘搜索 |
| 145–147 | [145](points/145_266.txt) | 266 | 7 | 项目存档 · 从空盘搜索 |
| 148–151 | [148](points/148_272.txt) | 272 | 1 | 项目存档 · 从空盘搜索 |
| 152–153 | [152](points/152_276.txt) | 276 | 3 | 项目存档 · 从空盘搜索 |
| 154–155 | [154](points/154_280.txt) | 280 | 5 | 项目存档 · 从空盘搜索 |
| 156–157 | [156](points/156_284.txt) | 284 | 7 | 项目存档 · 从空盘搜索 |
| 158–159 | [158](points/158_288.txt) | 288 | 9 | 项目存档 · 从空盘搜索 |
| 160–162 | [160](points/160_292.txt) | 292 | 2 | 项目存档 · 从空盘搜索 |
| 163–164 | [163](points/163_296.txt) | 296 | 4 | 项目存档 · 校内原版 C++ |
| 165–166 | [165](points/165_300.txt) | 300 | 6 | 从空盘搜索 · Span200A |
| 167–168 | [167](points/167_304.txt) | 304 | 8 | 从空盘搜索 · Span200A |
| 169–171 | [168](points/168_308.txt) | 308 | 1 | 从空盘搜索 · Span200B |
| 172–173 | [172](points/172_312.txt) | 312 | 3 | [kiro_conic (rStation)](https://rstation.ai/problems/no_three_in_line/papers/22) |
| 174 | [174](points/174_314.txt) | 314 | 4 | 从空盘搜索 · Span200A |
| 175 | [175](points/175_316.txt) | 316 | 5 | 从空盘搜索 · Span200A |
| 176–177 | [176](points/176_320.txt) | 320 | 7 | 从空盘搜索 · Span200B |
| 178–179 | [178](points/178_324.txt) | 324 | 9 | 从空盘搜索 · Paired49 |
| 180–181 | [180](points/180_326.txt) | 326 | 1 | 从空盘搜索 · Ray200A |
| 182–183 | [182](points/182_330.txt) | 330 | 3 | 从空盘搜索 · Ray200A |
| 184 | [184](points/184_332.txt) | 332 | 4 | 从空盘搜索 · Span200A |
| 185–186 | [185](points/185_336.txt) | 336 | 6 | 从空盘搜索 · Span200A |
| 187 | [187](points/187_338.txt) | 338 | 7 | 从空盘搜索 · Ray200A |
| 188 | [188](points/188_340.txt) | 340 | 8 | 从空盘搜索 · Span200A |
| 189 | [189](points/189_341.txt) | 341 | 4 | 局部换点 · Gain51B |
| 190–191 | [190](points/190_344.txt) | 344 | 1 | 从空盘搜索 · Chase51A |
| 192–193 | [192](points/192_348.txt) | 348 | 3 | 从空盘搜索 · Span200A |
| 194 | [194](points/194_350.txt) | 350 | 4 | 局部换点 · Bulk50C |
| 195 | [195](points/195_352.txt) | 352 | 5 | 从空盘搜索 · Span200A |
| 196 | [196](points/196_354.txt) | 354 | 6 | 从空盘搜索 · Paired49 |
| 197 | [197](points/197_356.txt) | 356 | 7 | 从空盘搜索 · Chase51A |
| 198 | [198](points/198_357.txt) | 357 | 3 | 局部换点 · Gain51C |
| 199 | [199](points/199_360.txt) | 360 | 9 | 从空盘搜索 · Ray200A |
| 200–201 | [200](points/200_362.txt) | 362 | 1 | 从空盘搜索 · Chase51A |
