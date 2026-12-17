"""Combine the archived survey, rectangle transfers, local moves and new runs."""
import argparse
from collections import Counter, defaultdict
import csv
from hashlib import sha256
import io
import re
from math import comb
from pathlib import Path
import sys
import subprocess
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
RECENT = HERE/'recent'
sys.path.insert(0,str(HERE))
from gallery import lookup, stored_boards
from credits import route, classify
from index import ROOT, rows, txt, sha, read_board, read_rle, validate, rotate


def load_new():
    runs = defaultdict(list)
    proofs = set(RECENT.glob('Grid*.lean'))
    for r in rows(RECENT/'runs.csv'):
        n, k = int(r['n']), int(r['k'])
        file = f"{n}_{k}_{r['seed']}.txt"
        assert sha256((RECENT/file).read_bytes()).hexdigest() == r['sha256']
        size, pts = read_board(RECENT/file)
        assert n == size and len(pts) == k
        validate(n,pts)
        proof = RECENT/f'Grid{n}_{k}.lean'
        if proof in proofs and r['sha256'] in proof.read_text():
            body = proof.read_text()
            listed = re.findall(r'^def pts\d+ : List Pt := \[?\((\d+),(\d+)\)',body,re.M)
            assert len(listed)==k and {(int(x),int(y)) for x,y in listed}==pts
            assert not re.search(r'\b(sorry|admit|native_decide|unsafe|axiom)\b',body)
            proofs.remove(proof)
        turned = rotate(n,pts)
        assert r['rotation'] == ('rot4' if turned == pts else 'rot2' if rotate(n,turned)==pts else 'none')
        args = r['args'].split()
        assert (args[0],args[2],args[7],args[8]) == (str(n),r['seed'],'empty',r['steps'])
        assert 0 < int(r['first']) <= int(r['steps'])
        assert len(args) == 15 and all(a.isdecimal() or a == 'empty' for a in args)
        runs[n].append((k,file))
    assert not proofs
    return runs


def apply_steps(transfer, archive):
    records = defaultdict(list)
    for row in rows(RECENT/'steps.csv'):
        records[int(row['n'])].append(row)
    assert len(records) == 22
    counts = Counter()
    total = 0
    files = {}
    for n,history in records.items():
        name = f'edit-{n}.txt'
        size,pts = read_board(RECENT/name)
        assert size == n
        files[n] = (len(pts),name)
        for step in history[::-1]:
            drop,add = ({divmod(int(z),n) for z in step[key].split()} for key in ('drop','add'))
            assert len(pts) == int(step['k']) and len(add) == len(drop)+1
            assert not drop & pts and add <= pts
            assert sha(txt(n,sorted(pts))) == step['sha256']
            validate(n,pts,exhaustive=False)
            total += comb(len(pts),3)
            counts[len(drop)] += 1
            pts = (pts-add) | drop
        t = transfer[n]
        assert len(pts) == int(t['k']) and sha(txt(n,sorted(pts))) == t['sha256']
        if t['base'] == 'main':
            assert pts == project(t,archive)
        else:
            validate(n,pts,exhaustive=False)
    assert counts == {0:18,1:9,2:10} and total == 1909637658
    return files


def project(t,archive):
    n,m,x,y = (int(t[c]) for c in ('n','origin','x','y'))
    pts = {(i-x,j-y) for i,j in archive[m] if x<=i<x+n and y<=j<y+n}
    assert sha(txt(n,sorted(pts))) == t['sha256']
    return pts


def expand_recent(edits,runs):
    """Revisit all square windows of the new same-size boards, including padding."""
    pool = [(n,'local',fname) for n,(_,fname) in sorted(edits.items())]
    for n in sorted(runs):
        pool.extend((n,'search',fname) for _,fname in runs[n] if not fname.endswith(f'_460{n}.txt'))
    text = ''.join(f'{i} '+(RECENT/fname).read_text() for i,(_,_,fname) in enumerate(pool))
    with TemporaryDirectory() as tmp:
        exe = Path(tmp)/'scan'
        subprocess.run(['c++','-std=c++20','-O3',HERE/'ladder.cpp','-o',exe],check=True)
        values = iter(subprocess.check_output([exe],input=text,text=True).splitlines())
    best = {}
    for i,(m,src,fname) in enumerate(pool):
        k0 = len(read_board(RECENT/fname)[1])
        for n in range(75,501):
            x = y = 0
            k = k0
            if n<m:
                j,size,k,x,y = map(int,next(values).split())
                assert (j,size)==(i,n)
            if n==m or n<81:
                continue
            key = (k,src=='search',m<n,-abs(m-n),-i)
            if n not in best or key>best[n][0]:
                best[n] = (key,src,m,fname,x,y)
    assert not list(values)
    return best


def catalogue(folder,m):
    spec = lookup(HERE/'transfer-bases.csv')[m]
    path = folder/f'{m}.txt'
    size,q = read_board(path) if path.exists() else read_rle(folder/f'{m}.rle')
    assert size == m and sha(txt(m,sorted(q,key=lambda p:p[::-1]))) == spec['sha256']
    return q


def merge(folder=None):
    original = lookup(HERE/'gallery.csv')
    transfer = lookup(HERE/'transfer.csv')
    index = lookup(HERE/'index.csv')
    trials = {r['trial']:r for r in rows(ROOT/'survey/trials.csv')}
    types = {'school':'校内原版', 'followup':'教师与AI后续计算',
             'relay':'原版与后续程序接力', 'expanded':'校内程序扩容版接力'}
    recorded = defaultdict(set)
    for tr in trials.values():
        n = int(tr['n'])
        if n in original and tr['k'] == original[n]['k']:
            recorded[n].add(route(tr,trials))

    def representative(n):
        trial = index[n]['trial']
        if trial:
            return types[route(trials[trial],trials)]
        return original[n]['credit'] or '连续构造'

    school = lookup(HERE/'school.csv')
    archive = dict(stored_boards())
    for n in range(81,121):
        archive[n] = read_board(ROOT/f'data/band/{n}.txt')[1]
    runs = load_new()
    edits = apply_steps(transfer,archive)
    extra = expand_recent(edits,runs)
    result = []
    boards = {}
    for n,r in original.items():
        k0,b = int(r['k']),int(r['baseline'])
        t = transfer.get(n,{})
        crop = int(t.get('k',0))
        local,edit_file = edits.get(n,(0,''))
        best,run_file = max(runs.get(n,[(0,'')]))
        candidates = {'archive':k0, 'search':best, 'local':local}
        if crop and (t['base']=='site' or t['method']!='as_is'):
            candidates['transfer'] = crop
        if n in extra:
            candidates['reuse'] = extra[n][0][0]
        method = max(candidates,key=candidates.get)
        k = candidates[method]
        matches = ' '.join(s for s,v in candidates.items() if v==k)
        origin,source,file = n,'archive',''
        x = y = 0
        parent_file = ''
        if method == 'search':
            attribution = '教师与AI空盘搜索'
            file = run_file
            source = 'empty'
            origin = ''
        elif method == 'reuse':
            _,source,origin,parent_file,x,y = extra[n]
            attribution = '教师与AI裁窗' if n<origin else '沿用较小点图'
            pts = read_board(RECENT/parent_file)[1]
            boards[n] = sorted((i-x,j-y) for i,j in pts if x<=i<x+n and y<=j<y+n)
        elif method in ('local','transfer'):
            x,y = int(t['x']),int(t['y'])
            origin = int(t['origin'])
            source = t['base']
            if method == 'local':
                attribution = '教师与AI局部补点'
                file = edit_file
            else:
                assert source in ('main','site')
                attribution = '教师与AI裁窗' if n<origin else '沿用较小点图'
                if source == 'site':
                    assert k == b
                    attribution = '公开图达到目录值'
                    if folder:
                        boards[n] = sorted(project(t,{origin:catalogue(folder,origin)}))
                else:
                    boards[n] = sorted(project(t,archive))
        else:
            attribution = r['credit'] or (classify(recorded[n]) if recorded[n] else '连续构造')
            if best == k and 'school' in recorded[n]:
                attribution = '双方分别达到'
        if file:
            boards[n] = sorted(read_board(RECENT/file)[1])
        if method != 'archive' and not (method=='transfer' and source=='site' and not folder):
            assert len(boards[n]) == k
        parent_credit = '公开目录' if source=='site' else representative(origin) if origin else ''
        if method in ('local','transfer') and source=='main':
            assert int(t['origin']) in archive
        if method=='reuse':
            parent_credit = '教师与AI空盘搜索' if source=='search' else '教师与AI局部补点'
        result.append(dict(n=n,k=k,baseline=b,delta=k-b,stored_k=r['stored_k'],
                           credit=attribution,school_k=school.get(n,{}).get('school_only',''),
                           archive=k0,transfer=crop or '',local=local or '',search=best or '',
                           method=method,source=source,origin=origin,parent_credit=parent_credit,
                           x=x,y=y,matches=matches,file=file,parent_file=parent_file,
                           parent_trial=index[origin]['trial'] if source in ('main','archive') else ''))
    band = {t['n']: t['k'] for t in result if t['n'] <= 500}
    assert set(band) == set(range(81,501))
    assert min((10*k-17*n,n) for n,k in band.items()) == (11,477)
    assert all(477*k >= 812*n for n,k in band.items()) and band[477]==812
    assert all(4*band[n] > 7*n for n in range(81,206))
    assert all(5*band[n] > 9*n for n in range(81,165))
    assert all(band[n]<=band[n+1] for n in range(81,500))
    return result,boards


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--print-csv',action='store_true')
    parser.add_argument('--board',type=int,help='export a new or transferred witness')
    parser.add_argument('--out',type=Path)
    parser.add_argument('--bases',type=Path,help='restore catalogue-only ties from local originals')
    args=parser.parse_args()
    items,boards=merge(args.bases)
    out=io.StringIO()
    w=csv.DictWriter(out,fieldnames=items[0],lineterminator='\n')
    w.writeheader()
    w.writerows(items)
    if args.print_csv:
        print(out.getvalue(),end='')
        return
    assert out.getvalue()==(HERE/'latest.csv').read_text()
    assert len(items)==1067 and all(r['k']>=r['archive'] for r in items)
    if args.board or args.out:
        if args.board in lookup(HERE/'latest.csv') and args.board not in boards:
            if lookup(HERE/'latest.csv')[args.board]['source']=='site':
                parser.error('supply --bases for this catalogue witness')
        if args.board not in boards or not args.out:
            parser.error('use --board N --out FILE for a change, or index.py for archived boards')
        with args.out.open('x') as f:
            f.write(txt(args.board,boards[args.board]))
    print('1067 sizes,',sum(r['delta']>0 for r in items),'above baseline,',
          sum(r['k']>r['archive'] for r in items),'higher than the archived selection.')


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Run with assertions enabled.')
    main()
