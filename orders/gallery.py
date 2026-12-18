"""Rebuild the order gallery. The generated HTML runs locally without a server."""
import argparse
import csv
import io
import json
from pathlib import Path
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from index import ROOT, rows, source, txt, sha, read_board


def lookup(file):
    return {int(v['n']): v for v in rows(file)}


def summary():
    credits = lookup(HERE/'credits.csv')
    result = []
    highest = 0
    for n, row in lookup(HERE/'index.csv').items():
        if n < 81:
            continue
        k = int(row['k'])
        if k > highest:
            highest, first = k, n
        entry = {key: row[key] for key in ('n','k','baseline','delta','stored_k','method','base_needed')}
        section = 'extra' if not row['survey_k'] else 'main'
        entry.update(section=section, carry=highest, origin=first, credit=credits.get(n,{}).get('credit',''))
        result.append(entry)
    assert len(result) == 1067 and sum(t['section']=='main' for t in result) == 510
    assert sum(int(t['delta']) > 0 for t in result) == 971
    assert sum(t['carry'] > int(t['k']) for t in result) == 217
    assert sum(t['carry'] > int(t['baseline']) for t in result) == 979
    return result


def stored_boards():
    for file in (ROOT/'survey/boards').glob('*.txt'):
        for line in file.read_text().splitlines():
            trial,n,k,*values = map(int,line.split())
            assert len(values) == 2*k
            yield n, list(zip(values[::2],values[1::2]))


def package(folder, records, archived, supplement=False, batch53=False):
    replacements = {}
    if not archived:
        from latest import merge
        data, replacements = merge(folder)
        current = {row['n']: row for row in data}
    if supplement or batch53:
        for n,entry in lookup(HERE/'span/comparison.csv').items():
            assert current[n]['k']==int(entry['batch46'])
            if int(entry['gain'])>0:
                size,pts = read_board(HERE/f'span/{n}.txt')
                assert size==n and len(pts)==int(entry['kept'])
                assert sha((HERE/f'span/{n}.txt').read_text())==entry['sha256']
                replacements[n] = sorted(pts)
                current[n].update(k=len(pts),credit='教师与AI追加空盘搜索',origin='',
                                  previous=int(entry['batch46']))
    if batch53:
        for n,entry in lookup(HERE/'batch53/changes.csv').items():
            now = current[n]
            assert now['k'] == int(entry['previous'])
            file = HERE/'batch53'/entry['file']
            size,pts = read_board(file)
            assert size == n and len(pts) == int(entry['k'])
            assert sha(file.read_text()) == entry['sha256']
            replacements[n] = sorted(pts)
            origin = int(entry['origin'])
            now.update(k=len(pts), credit=entry['credit'], previous=now['k'],
                       origin=origin if origin != n else '', parent_credit='教师与AI后续计算')
    archive = dict(stored_boards())
    changes = {'window':lookup(HERE/'windows.csv'), 'edit':lookup(HERE/'edits.csv')}
    cache, items, bases = {}, [], {}
    for row in records:
        n,k = int(row['n']),int(row['k'])
        method = row['method']
        desc = row['credit'] or {'survey':'历史调查','band':'连续构造'}[method]
        r = dict(n=n,k=k,b=int(row['baseline']),stored=int(row['stored_k'] or 0),
                 source=desc,pad=row['carry'])
        r['from'] = row['origin']
        if row['base_needed']:
            size = int(row['base_needed'])
            if size not in cache:
                cache[size] = sorted(source(folder,size),key=lambda p:p[::-1])
            base = cache[size]
        if method == 'band':
            pts = sorted(read_board(ROOT/f'data/band/{n}.txt')[1])
        elif method == 'survey' and not row['base_needed']:
            pts = archive[n]
        elif method == 'survey':
            edits = json.loads((ROOT/f'survey/edits/{n}.json').read_text())
            pts = sorted((set(base) - set(map(tuple,edits['removed']))) | set(map(tuple,edits['added'])))
        else:
            spec = changes[method][n]
            assert int(spec['src']) == size
            x,y = int(spec['x0']),int(spec['y0'])
            skip = base.index(tuple(map(int,spec['drop'].split()))) if spec.get('drop') else -1
            add = list(map(int, spec.get('add','').split()))
            more = list(zip(add[::2],add[1::2]))
            pts = [(a-x,b-y) for i,(a,b) in enumerate(base)
                   if i!=skip and x<=a<x+n and y<=b<y+n] + [(a-x,b-y) for a,b in more]
            if row['section'] == 'extra':
                if size not in bases:
                    bases[size] = [a*size+b for a,b in base]
                r.update(origin=size,skip=skip,x=x,y=y,more=more)
        if not archived:
            r['source'] = current[n]['credit']
        if n in replacements:
            assert row['section'] == 'main'
            now = current[n]
            pts = replacements[n]
            k = len(pts)
            label = now['credit']
            if now['origin']:
                label += f"（取自 {now['origin']} 阶，{now['parent_credit'] or '归档构造'}）"
            r.update(k=k, source=label, previous=now.get('previous',int(row['k'])))
        if row['section'] == 'main':
            r['xy'] = [a*n+b for a,b in pts]
        assert len(pts) == len(set(pts)) == k and all(0<=a<n and 0<=b<n for a,b in pts)
        r['sha'] = sha(txt(n,pts))
        items.append(r)
    expected = 10587505 if archived else sum(t['k'] for t in data)
    assert len(bases) == 11 and sum(t['k'] for t in items) == expected
    high = 0
    for item in items:
        if item['k'] > high or (batch53 and item['k'] == high):
            high, origin = item['k'], item['n']
        item['pad'], item['from'] = high, origin
    data = json.dumps(dict(items=items,bases=bases), ensure_ascii=False, separators=(',',':'))
    return TEMPLATE.replace('__RESOURCE__',data.replace('<',r'\u003c'))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--out',type=Path,help='new standalone HTML file')
    view = parser.add_mutually_exclusive_group()
    view.add_argument('--current',action='store_true',help='include the full 121–200 study and transfers')
    view.add_argument('--span',action='store_true',help='include the eleven additional empty starts')
    view.add_argument('--archive',action='store_true',help='show the earlier 1,067-board survey')
    group = parser.add_mutually_exclusive_group()
    group.add_argument('--bases',type=Path,help='local folder with the catalogue boards')
    group.add_argument('--fetch',action='store_true',help='fetch required public boards for this run')
    args = parser.parse_args()
    data = summary()
    stream = io.StringIO()
    w = csv.DictWriter(stream,fieldnames=list(data[0]),lineterminator='\n')
    w.writeheader()
    w.writerows(data)
    assert stream.getvalue() == (HERE/'gallery.csv').read_text()
    if not args.out:
        print('1067 orders, 510 main and 557 extra. 217 improve by padding smaller boards.')
        return
    if not args.fetch and args.bases is None:
        parser.error('--out requires --bases or --fetch')
    with TemporaryDirectory() as tmp:
        folder = args.bases
        if args.fetch:
            from urllib.request import urlopen
            folder = Path(tmp)
            required = {int(row['base_needed']) for row in data if row['base_needed']}
            extra = set()
            if not args.archive:
                extra = {int(t['origin']) for t in lookup(HERE/'latest.csv').values()
                         if t['source']=='site' and t['method']=='transfer'}
            for n in sorted(required | extra):
                url = f'https://thomasprellberg.github.io/ntil/boards/{n}.rle'
                with urlopen(url,timeout=45) as resp:
                    (folder/f'{n}.rle').write_bytes(resp.read(2_000_000))
                if n in required:
                    source(folder,n)
        html = package(folder,data,args.archive,args.span,args.current)
        with args.out.open('x',encoding='utf-8') as f:
            f.write(html)


TEMPLATE = r'''
<!doctype html>
<html lang="zh-CN"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><meta name="color-scheme" content="light">
<title>三点不共线 · 各阶成果查阅</title>
<style>
:root{--ink:#112f37;--quiet:#4b6368;--ink2:#194e54;--line:#d4e0dc;--green:#006b59;--accent:#ffd98a;--ice:#e5f5f1}
*{box-sizing:border-box}body{margin:0;background:#f3f6f3;color:var(--ink);font:15px/1.57 -apple-system,BlinkMacSystemFont,"PingFang SC","Microsoft Yahei",sans-serif;font-variant-numeric:tabular-nums}header{background:#10373c;color:white;border-bottom:4px solid #dbb266}main,.head{max-width:1220px;margin:auto;padding:20px 28px}.head small{letter-spacing:1.6px;color:#a7d8d1;font-weight:600}.head h1{margin:5px 0 0;font-size:clamp(23px,3.5vw,37px);line-height:1.4;letter-spacing:.4px}.head p{font-size:14px;margin:5px 0;color:#d5ecea}.head span{color:var(--accent)}.above{font-weight:700;color:var(--green)}.below{color:#954323}.tag{font-size:12px;padding:3px 7px;color:#35525d;background:#eaf0f0;border-radius:4px}.tag.direct{color:#115055;background:#dcefeb}
h2,p{margin:0}p.v{color:var(--quiet);font-size:14px}button,input,select{font:inherit;line-height:1.35;color:inherit}button,select{cursor:pointer}input,select,button{border:1px solid #c4d3ce;background:#fff;padding:9px 12px;border-radius:7px}button:hover{background:#edf6f4}button.action{color:white;background:#125754;border-color:#125754}button.action:hover{background:var(--ink2)}button:focus-visible,input:focus-visible,select:focus-visible,tr:focus-visible{outline:3px solid #bd7a13;outline-offset:-3px}input[type=checkbox]{accent-color:var(--green);width:17px;height:17px;margin:0}
.controls{display:flex;flex-wrap:wrap;gap:10px;align-items:center;margin:0 0 12px}#num{width:154px}.controls label{display:flex;align-items:center;gap:6px;font-size:14px}.stats{display:flex;align-items:center;gap:10px;justify-content:space-between;margin-bottom:12px}#stats{font-size:14px}.stats button{font-size:13px;white-space:nowrap}
.grid{display:grid;grid-template-columns:minmax(0,1.43fr) minmax(310px,1fr);gap:18px;align-items:start}.list,aside{background:white;border:1px solid var(--line);border-radius:11px;overflow:hidden}.scroll{max-height:667px;overflow:auto;scrollbar-gutter:stable}table{border-collapse:separate;border-spacing:0;width:100%;text-align:right;line-height:1.42;font-size:15px}th{position:sticky;top:0;background:#e7efec;color:#375853;font-weight:600;z-index:1;font-size:13px}td,th{border-bottom:1px solid #e2eae7;padding:11px 10px;white-space:nowrap}td:first-child,th:first-child{text-align:left;padding-left:18px}tr{cursor:pointer}td:nth-child(2){font-weight:700}tr:hover td{background:#f7f9f6}tr[aria-selected=true] td{background:var(--ice)}tr[aria-selected=true] td:first-child{box-shadow:inset 4px 0 var(--green);font-weight:700}td:last-child,th:last-child{padding-right:16px}.hint{padding:12px 15px;font-size:13px;color:var(--quiet);background:white;border-top:1px solid var(--line)}#empty{padding:25px 15px}
aside{padding:18px}aside h2{font-size:23px;line-height:1.36}#detail{margin:6px 0 12px;color:#466066;font-size:14px}canvas{display:block;aspect-ratio:1;width:100%;max-width:412px;margin:0 auto;background:#f7faf7;border:1px solid #dce7e4;border-radius:6px}.ratio{display:grid;grid-template-columns:repeat(3,1fr);gap:8px;margin:12px 0} .ratio span{font-size:12px;color:var(--quiet)}.ratio b{display:block;color:var(--ink);font-size:18px}.tools{display:flex;align-items:center;gap:8px;margin-top:12px;font-size:14px}#note{font-size:14px;line-height:1.65}footer{margin:18px auto 0;max-width:1150px;color:#496267;font-size:13px}footer p{margin:6px 0}footer strong{color:var(--ink2)}
@media(max-width:880px){main,.head{padding:16px} .grid{gap:12px;grid-template-columns:minmax(0,1.25fr) minmax(260px,1fr)}td,th{padding:10px 6px;font-size:13px}td:first-child,th:first-child{padding-left:9px}td:last-child,th:last-child{padding-right:7px}aside{padding:13px}.tag{padding:3px 4px}.ratcol{display:none}}
@media(max-width:725px){.grid{grid-template-columns:minmax(0,1fr)}.scroll{max-height:342px}.controls{gap:8px}#num{flex:1;min-width:105px;width:120px}select,input,button{padding:9px 8px;font-size:14px}#scope{max-width:100%}aside h2{font-size:21px}#stats{font-size:13px}.stats button{padding:8px 7px}.tools{flex-wrap:wrap}canvas{max-width:340px}.head p{font-size:13px}}
@media(max-width:370px){main,.head{padding:11px}.tag{font-size:11px}td,th{font-size:12px;padding:10px 3px}.stats{flex-wrap:wrap}}
</style>
<header><div class="head"><small>NTIL-CQBS　/　公开构造　·　2026.12.17</small>
<h1>三点不共线 <span>各阶构造</span></h1><p>输入边长或点选表格查看坐标。基准为存档的目录有效下界。所有点图在本机绘制。</p></div></header>
<main>
<div class="controls">
<select id="scope" aria-label="范围"><option value="direct">超过目录单列条目</option><option value="first">81 至 120 阶</option><option value="next">121 至 200 阶</option><option value="middle">201 至 500 阶</option><option value="band">81 至 500 阶</option><option value="main">主表全部 510 阶</option><option value="extra">补表 557 阶</option><option value="all">全部 1,067 阶</option></select>
<input id="num" type="search" autocomplete="off" inputmode="numeric" pattern="[0-9]*" placeholder="查边长，如 352" aria-label="查找准确边长">
<select id="order" aria-label="排序"><option value="n">边长从小到大</option><option value="gain">按差值降序</option><option value="ratio">按点数比降序</option></select>
<label><input type="checkbox" id="omit" checked>不含 100 阶</label>
<button type="button" id="reset">重置</button>
</div>
<div class="stats"><div id="stats" aria-live="polite"></div><button id="save">导出所选表格</button></div>
<div class="grid"><div class="list"><div class="scroll" id="scroll"><table><thead><tr><th>边长</th><th>点数</th><th>目录值</th><th>差值</th><th class="ratcol">点数比</th><th>目录</th></tr></thead><tbody id="body"></tbody></table><p id="empty" hidden>该边长没有列入两张表。试试 100、117、352 或 500。</p></div>
<div class="hint">单列指目录中有该阶独立条目。推得指目录查询值来自其他阶数或公式。点击任一行查看点图。</div></div>
<aside id="panel"><h2 id="title"></h2><div id="detail"></div>
<canvas id="board" width="1160" height="1160" role="img" aria-label="当前阶数的点阵图"></canvas>
<div class="ratio"><span>点数比 k/n<b id="ratio"></b></span><span>距上界 2n<b id="gap"></b></span><span>与目录差值<b id="diff"></b></span></div>
<div id="note"></div><div class="tools"><button class="action" id="csv">下载坐标 CSV</button><button id="txt">下载坐标 TXT</button></div></aside></div>
<footer><p><strong>如何解读</strong>　比较使用目录有效下界。755 阶的单列值是 1,055，计算时取更强的 1,116。超过页面数值不代表世界纪录。多张图同分时选一张展示，来源按达到同一点数的程序分类，详见仓库的逐阶贡献表。</p>
<p><strong>主表与补表</strong>　主表覆盖 81 至 500 的全部边长与更大的 90 个边长。补表为此前保存的裁窗和增删方案，含 405 种裁窗和 152 种增删，均沿用公开母图，作者见 survey/catalogue-credits.csv。相同母图可以得到多个边长。</p>
<p><strong>几何约定</strong>　坐标从零起算，横轴向右、纵轴向上。屏幕像素有限，大图会有点重叠。请用坐标文件复核。查找边长会在两张表中检索，清空后返回筛选范围。</p></footer></main>
<script>
"use strict";
const R=__RESOURCE__;
const $=id=>document.getElementById(id),int=n=>n.toLocaleString("zh-CN"),sign=n=>n>0?"+"+int(n):int(n);
let active=0,res=[],pts=[];
function points(r){
 if(r.xy)return r.xy.map(w=>[Math.floor(w/r.n),w%r.n]);
 const n=r.n,src=r.origin,b=R.bases[src],v=[];
 b.forEach((w,i)=>{if(i===r.skip)return;const x=Math.floor(w/src)-r.x,y=w%src-r.y;if(x>=0&&y>=0&&x<n&&y<n)v.push([x,y])});
 r.more.forEach(p=>v.push([p[0]-r.x,p[1]-r.y]));return v;
}
function text(r,p){return r.n+" "+r.k+"\n"+p.map(v=>v.join(" ")).join("\n")+"\n"}
function draw(r){
 const c=$("board"),ctx=c.getContext("2d"),w=c.width,g=26,inc=(w-2*g)/(r.n-1);
 ctx.fillStyle="#f7faf7";ctx.fillRect(0,0,w,w);ctx.strokeStyle="#dce7e3";ctx.lineWidth=1.75;
 const unit=r.n<=220?10:Math.pow(10,Math.ceil(Math.log10(r.n/19)));
 ctx.beginPath();for(let i=0;i<r.n;i+=unit){let a=g+i*inc;ctx.moveTo(a,g);ctx.lineTo(a,w-g);ctx.moveTo(g,a);ctx.lineTo(w-g,a)}ctx.stroke();
 ctx.strokeStyle="#93b4ae";ctx.strokeRect(g,g,w-2*g,w-2*g);
 ctx.fillStyle="#006457";let d=Math.max(1.55,Math.min(11,inc*.88));
 for(let [x,y]of pts){const a=g+x*inc,b=w-g-y*inc;if(r.n>500)ctx.fillRect(a-d/2,b-d/2,d,d);
 else{ctx.beginPath();ctx.arc(a,b,d/2,0,Math.PI*2);ctx.fill()}}
 c.setAttribute("aria-label",r.n+" 阶的 "+r.k+" 个点");
}
function show(r){
 const old=document.querySelector("tbody tr[aria-selected=true]");if(old)old.setAttribute("aria-selected","false");
 $("panel").hidden=!r;if(!r){active=0;return}
 active=r.n;$("n"+r.n).setAttribute("aria-selected","true");pts=points(r);if(pts.length!==r.k)throw Error("bad count");
 $("title").textContent=int(r.n)+" 阶 · "+int(r.k)+" 点";
 $("detail").textContent=(r.xy?"主表":"补表")+"　"+r.source+(r.rot?"　"+r.rot:"");
 $("ratio").textContent=(r.k/r.n).toFixed(5);$("gap").textContent=int(2*r.n-r.k);$("diff").textContent=sign(r.k-r.b);
 let desc="目录有效值为 "+int(r.b)+" 点。";
 if(r.previous)desc+="此前归档为 "+r.previous+" 点。";
 if(r.stored&&r.b!==r.stored)desc+="单列条目是 "+int(r.stored)+" 点。";
 if(r.from&&r.pad>r.k)desc+="沿用 "+r.from+" 阶的点图，这一阶还可达到 "+int(r.pad)+" 点。";
 if(!r.xy)desc+="从 "+int(r.origin)+" 阶公开图得到，导出坐标时保留该图的方位。";
 if(r.n===100)desc+="显示从空盘得到的 S01。另有不同构的 S02。";
 if(r.n===300)desc+="536 点对应较大的 352 阶棋盘。";
 if(r.n===352)desc+="在这一阶，从早期的 536 点提高到了 612 点。";
 if(r.n===256)desc+="原版先达到 452 点，后续程序接力达到 453 点。";
 if(r.n===104)desc+="原版程序曾达到 192 点。";
 $("note").textContent=desc;draw(r);
}
function render(){
 let kind=$("scope").value,q=$("num").value.trim(),o=$("order").value,skip=$("omit").checked;
 res=R.items.filter(r=>{
 if(q)return r.n===Number(q);
 if(skip&&r.n===100)return false;
 switch(kind){case"direct":return r.stored&&r.k>r.b;case"first":return r.n<=120;case"next":return r.n>120&&r.n<=200;case"middle":return r.n>200&&r.n<=500;case"band":return r.n<=500;case"main":return !!r.xy;case"extra":return !r.xy;default:return true}});
 res.sort((a,b)=>(o==="gain"?b.k-b.b-a.k+a.b:o==="ratio"?b.k*a.n-a.k*b.n:0)||a.n-b.n);
 let win=res.filter(x=>x.k>x.b).length,equal=res.filter(x=>x.k===x.b).length;
 $("stats").textContent=(q?"跨表查询 · ":"")+"共 "+int(res.length)+" 阶　高于 "+win+"　持平 "+equal+"　较低 "+(res.length-win-equal);
 $("save").disabled=!res.length;$("empty").hidden=!!res.length;
 $("body").innerHTML=res.map(r=>'<tr tabindex="0" id="n'+r.n+'" aria-selected="false"><td>'+r.n+'</td><td>'+int(r.k)+'</td><td>'+int(r.b)+'</td><td class="'+(r.k>r.b?'above':r.k<r.b?'below':'')+'">'+sign(r.k-r.b)+'</td><td class="ratcol">'+(r.k/r.n).toFixed(4)+'</td><td><span class="tag '+(r.stored?'direct':'')+'">'+(r.stored?'单列':'推得')+'</span></td></tr>').join("");
 $("scroll").scrollTop=0;show(res[0]);
}
function act(e){let row=e.target.closest("tr");if(row)show(res.find(r=>r.n===Number(row.id.slice(1))))}
$("body").onclick=act;$("body").onkeydown=e=>{if(["Enter"," "].includes(e.key)){e.preventDefault();act(e)}};
$("reset").onclick=()=>{$("num").value="";$("scope").value="direct";$("order").value="n";$("omit").checked=true;render()};
$("num").oninput=render;$("scope").onchange=()=>{$("num").value="";render()};$("order").onchange=render;
$("omit").onchange=()=>{$("num").value="";render()};
function download(name,s){const a=document.createElement("a");a.download=name;a.href=URL.createObjectURL(new Blob([s],{type:"text/plain;charset=utf-8"}));a.click();setTimeout(()=>URL.revokeObjectURL(a.href),3000)}
$("txt").onclick=()=>download(active+"_"+pts.length+".txt",text(res.find(t=>t.n===active),pts));
$("csv").onclick=()=>download(active+"_"+pts.length+".csv","\ufeffx,y\r\n"+pts.map(v=>v.join(",")).join("\r\n")+"\r\n");
$("save").onclick=()=>download("各阶成绩.csv","\ufeff边长,点数,目录有效值,差值,目录单列值,来源,坐标SHA256\r\n"+res.map(r=>[r.n,r.k,r.b,r.k-r.b,r.stored||"",r.source,r.sha].join(",")).join("\r\n")+"\r\n");
render();
</script></html>'''


if __name__ == '__main__':
    main()
