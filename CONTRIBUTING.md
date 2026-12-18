# 参与三点不共线研究

[构型库](atlas/README.md) · [贡献记录](submissions/README.md) · [复核方法](docs/verification.md) · [提问或报告错误](https://github.com/aiharry31/NTIL-CQBS/issues)

欢迎独立搜索、改进构型、复查证明和纠正归属。同一边长、同一点数也可以提交新图。若只是复现已有构型，请在 Issue 中标出原图链接、复现方法和差异，保留独立运行的贡献。

## 第一次提交

第一次使用 GitHub 的同学可以先看[学生参与指南](docs/students/README.md)。两份教程都用下方的四点图做本机练习，练习完成后请换成自己的成果再投稿。

1. 在 GitHub 点击 **Fork**，把自己的副本克隆到电脑。在副本里新建分支，例如 `search/grid-100`。协作者也请使用独立分支。
2. 在 `submissions/` 新建一对同名的 TXT 和 JSON。文件名用小写英文、数字、短横线或下划线，以字母或数字开头，最长 80 个字符。每张图一对，不改别人的记录。
3. 从仓库根目录运行下方命令，检查结果并查看即将公开的差异。把改动提交到自己的分支，再向原仓库的 `main` 提出 Pull Request（PR）。
4. 查看 **Checks**。检查通过后，由项目负责人复核来源、署名和数学结论。合并到仓库与提交外部目录分别决定。

**公开前先检查隐私。** Fork、提交历史和 PR 可能在合并前已公开。使用获准公开的昵称或“匿名”，检查 Git 的作者名和邮箱，可用 GitHub 的 noreply 邮箱。不要上传学生原程序、通信、带身份信息的截图、私有路径、内部稿件或未获授权的资料。需要完全匿名时，请先线下联系老师代交。

## 一份最小示例

示例只演示格式，不要将它作为研究成果提交。将文件名和内容换成自己的结果。

`submissions/grid5-demo.txt` 首行是边长和点数，此后每行两个从 0 开始的整数。只接受互异的格点，横纵坐标均须小于边长。

```text
5 4
0 0
1 2
2 1
4 3
```

`submissions/grid5-demo.json` 以 UTF-8 保存。七个字段都要填写，未知填“待核”，未使用填“无”。引用母图要写出公开链接、文件名或构型编号。

```json
{
  "idea": "匿名甲提出选点顺序",
  "implementation": "无",
  "execution": "匿名乙手工摆点",
  "ai": "无",
  "review": "待独立复核",
  "source": "从空盘开始",
  "method": "逐点加入，每次检查新点与已有点对"
}
```

安装 Python 3.10 或更高版本即可。示例中的文件名要相应替换。

```sh
git add submissions/grid5-demo.txt submissions/grid5-demo.json
python3 -I -B check_submissions.py --update-manifest
git add SHA256SUMS
python3 -I -B check_submissions.py
git diff --cached --stat
git diff --cached
```

更新命令会按 Git 追踪的文件重新计算清单。请在干净副本里操作，确认差异仅包括本次贡献及相应的校验值。单个文件须小于 550,000 字节。超大构型或特殊编码请先用 Issue 说明格式。

## 如何读检查结果

- `collinear` 给出一组三个共线点。检查使用约去最大公因数后的整数方向。
- `duplicate point` 或 `bounds` 表示图内重复或越界。先核对是否误用了从 1 开始的坐标。
- `duplicates atlas`、`duplicates selected board` 或 `D4 duplicate` 表示同阶已有等价构型。忽略点的次序并比较方阵的八种旋转和镜像。平移和跨阶嵌入分开记录。
- 自动检查覆盖 `submissions/`、[归档代表](atlas/counts.csv)和[按方案重建的选图](atlas/selected.csv)。对程序、证明、贡献声明和未收录的历史图，还需要人工复核。通过检查只说明给出了可行构造，不能据此宣称最优或首创。

## For contributors

Fork the project and open a PR to `main`. Add one zero-based board and its credit record under `submissions/`. Run the commands above with your own filenames. Cite the starting board and separate the idea, implementation, run, AI assistance and review. Check public author details before pushing. Please report replications through Issues. Do not submit private code or personal details.
