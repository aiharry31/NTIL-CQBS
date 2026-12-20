"""Build GitHub-native point diagrams from the published 100 × 100 index."""
import argparse
import csv
from hashlib import sha256
from pathlib import Path

ATLAS = Path(__file__).resolve().parent
OUT = ATLAS / 'gallery'
STYLES = {
    4: ('#006c66', '90°', '绕中心旋转 90° 后重合'),
    2: ('#99501d', '180°', '绕中心旋转 180° 后重合，旋转 90° 后不同'),
    1: ('#344ea3', '360°', '旋转一整圈才重合'),
}
ORIGINAL = {'student_run': 'student-run.txt', 'student_run_2': 'student-run-2.txt'}


def points(row):
    source = ATLAS / row['path']
    data = source.read_bytes()
    lines = data.decode('ascii').splitlines()
    xy = [tuple(map(int, line.split())) for line in lines[1:]]
    if (sha256(data).hexdigest() != row['sha256'] or lines[0] != '100 192'
            or len(xy) != 192 or len(set(xy)) != 192
            or not all(0 <= x < 100 and 0 <= y < 100 for x,y in xy)):
        raise ValueError(source)
    quarter = {(99-y,x) for x,y in xy}
    half = {(99-x,99-y) for x,y in xy}
    rotation = 4 if quarter == set(xy) else 2 if half == set(xy) else 1
    if rotation != int(row['rotation']):
        raise ValueError(f'Unexpected symmetry for {source}')
    return xy


def svg(row):
    num = int(row['index'])
    ink, angle, caption = STYLES[int(row['rotation'])]
    lines = [
        '<svg xmlns="http://www.w3.org/2000/svg" width="1160" height="1220" '
        'viewBox="0 0 1160 1220" font-family="system-ui,sans-serif" role="img">',
        f'<title>#{num:03} · 100 × 100 · 192 点 · {caption}</title>',
        '<rect width="1160" height="1220" rx="24" fill="#f4f7fa"/>',
        f'<rect x="58" y="38" width="10" height="55" rx="5" fill="{ink}"/>',
        f'<text x="88" y="86" font-size="57" font-weight="700" fill="{ink}">#{num:03}</text>',
        '<text x="288" y="82" font-size="39" fill="#30455b">100 × 100   ·   192 points</text>',
        f'<text x="1103" y="83" text-anchor="end" font-size="43" font-weight="600" fill="{ink}">↻ {angle}</text>',
        '<g transform="translate(98 145)">',
        '<rect x="-10" y="-10" width="1010" height="1010" fill="white" stroke="#adbfcf" stroke-width="2"/>',
    ]
    for start, stop, step, color, width in [(0,100,1,'#edf1f5',0.65), (0,100,10,'#c9d6e0',1.4)]:
        grid = ''.join(f'M{v*10} -9v1008M-9 {v*10}h1008' for v in range(start,stop,step))
        lines.append(f'<path d="{grid}" fill="none" stroke="{color}" stroke-width="{width}"/>')
    lines.append('<g fill="#4d6378" font-size="27">')
    for v in [*range(0,100,10),99]:
        lines.append(f'<text x="-24" y="{v*10+9}" text-anchor="end">{v}</text>')
        lines.append(f'<text x="{v*10}" y="1039" text-anchor="middle">{v}</text>')
    lines += ['</g>', f'<g transform="scale(10)" fill="{ink}">']
    lines.extend(f'<circle cx="{x}" cy="{y}" r=".455"/>' for x,y in points(row))
    return '\n'.join(lines + ['</g>', '</g>', '</svg>', ''])


def link(i):
    return f'[{i:03}](view/{i:03}.md)'


def thumb(i, prefix=''):
    return f'[![第 {i:03} 类，点击查看大图]({prefix}img/{i:03}.svg)]({prefix}view/{i:03}.md)'


def pair(left, right):
    return [f'| {left} | {right} |', '|:---:|:---:|']


def pages(rows):
    # Keep the original release boundary, even when the next page is incomplete.
    n = len(rows)
    batches = [range(i, min(i+10,stop+1)) for first,stop in [(1,min(n,355)),(356,n)]
               for i in range(first,stop+1,10)]
    intro = [
        '# 百阶点图册 · 100 × 100',
        '',
        f'共 **{n} 张**。每张图有 192 个格点，任意三点不共线。点击缩略图或编号查看大图，点击编号范围浏览整组。',
        '',
        '坐标从左上角 (0, 0) 开始，向右为 x，向下为 y。深色网格线相隔 10 个单位。图上的角度表示绕中心旋转后第一次重合的角度。',
        '',
        '## 先看两张学生自主运行的图',
        '',
        *pair('255 · 90°', '260 · 180°'),
        f'| {thumb(255)} | {thumb(260)} |',
        '',
        '试一试，选一个点 (x, y)，在图中找 (99 − y, x)。两张图中，哪一张能保证每次都找得到？',
        '',
        '[从第一张开始](view/001.md) · [S01](view/055.md) · [S02](view/050.md) · '
        '[第 355 张](view/355.md) · [逐图数据](../100-192.csv) · [构型库](../README.md) · [项目首页](../../README.md)',
    ]
    for page,batch in enumerate(batches):
        first,last = batch[0],batch[-1]
        span = f'{first:03}–{last:03}'
        if first in (1,356):
            intro += ['', '## 001–355' if first == 1 else f'## 后续新增 · 356–{n:03}', '',
                      '| 缩略图 | 单张大图 |', '|:---|:---|']
        intro.append(f'| [{span}]({first:03}.md) | ' + ' · '.join(map(link,batch)) + ' |')
        nav = ' · '.join(x for x in [
            f'[← 上一组]({batches[page-1][0]:03}.md)' if page else '',
            '[全部编号](README.md)',
            f'[下一组 →]({batches[page+1][0]:03}.md)' if page+1 < len(batches) else ''
        ] if x)
        sheet = [f'# 百阶 192 点 · {span}', '', nav, '', '点击点图或编号查看大图与坐标。', '']
        for i in batch[::2]:
            right = i+1 <= last
            sheet += [*pair(link(i),link(i+1) if right else ''),
                      f'| {thumb(i)} | {thumb(i+1) if right else ""} |','']
        yield f'{first:03}.md', '\n'.join(sheet+[nav,''])
        for i in batch:
            row = rows[i-1]
            if int(row['index']) != i or row['path'] != f'100/{i:03}.txt':
                raise ValueError(f'Unexpected index or path at {i}')
            yield f'img/{i:03}.svg', svg(row)
            original = ORIGINAL.get(row['example'])
            source = '学生自主运行' if original else '教师发起，AI 辅助'
            if bool(original) == bool(row['teacher_id']):
                raise ValueError(f'Check credit for {i}')
            nav = ' · '.join(x for x in [
                f'[← 上一张]({i-1:03}.md)' if i>1 else '',
                f'[本组 {span}](../{first:03}.md)', '[全部编号](../README.md)',
                f'[下一张 →]({i+1:03}.md)' if i<n else ''
            ] if x)
            coords = f'[本图坐标 TXT](../../{row["path"]})'
            if original:
                coords += f' · [学生原方位 TXT](../../{original})'
            yield f'view/{i:03}.md', '\n'.join([
                f'# 第 {i:03} 类 · 百阶 192 点', '', nav, '',
                f'{STYLES[int(row["rotation"])][2]}。{source}。', '',
                f'![第 {i:03} 类的 192 个格点](../img/{i:03}.svg)', '',
                f'[放大查看 SVG](../img/{i:03}.svg) · {coords}', '',
                '左上角为 (0, 0)，x 向右，y 向下。深色网格线间距为 10。', '', nav, ''])
    intro += ['', '## 复核与更新', '',
              '在仓库根目录执行 `python3 -I -B atlas/gallery.py` 可检查每张图的坐标、摘要、旋转对称性和导航。更新坐标索引后，维护者可加 `--write` 重新生成图册。', '']
    yield 'README.md', '\n'.join(intro)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--write', action='store_true')
    args = parser.parse_args()
    with (ATLAS/'100-192.csv').open(encoding='utf-8') as fp:
        rows = list(csv.DictReader(fp))
    expected = set()
    for name, body in pages(rows):
        dest = OUT/name
        expected.add(dest)
        if args.write:
            dest.parent.mkdir(exist_ok=True, parents=True)
            dest.write_bytes(body.encode())
        elif dest.read_bytes() != body.encode():
            raise SystemExit(f'Outdated gallery file: {name}')
    if {p for p in OUT.rglob('*') if p.is_file()} != expected:
        raise SystemExit('Unexpected gallery files')
    print(f'{len(rows)} diagrams, {len(expected)} gallery files')
