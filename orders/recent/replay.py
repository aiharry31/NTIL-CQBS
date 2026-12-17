"""Replay empty-grid runs to the first recorded best, in a temporary directory."""
import argparse
import csv
from hashlib import sha256
from pathlib import Path
import subprocess
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
SOURCE = HERE.parent/'eight'
CAPACITY = {'Reach136': 4624, 'Reach160': 6400}


def replay(folder, selected):
    with (HERE/'runs.csv').open() as f:
        data = list(csv.DictReader(f))
    assert selected <= {int(row['seed']) for row in data}
    built = {}
    for row in data:
        seed = int(row['seed'])
        if selected and seed not in selected:
            continue
        engine = row['engine']
        cap = CAPACITY[engine]
        if engine not in built:
            src = folder/engine
            src.mkdir()
            for name in ('bandboth.cpp','oddunit.hpp','orbitlift2.hpp','bothdense.hpp'):
                body = (SOURCE/name).read_text()
                if name == 'bothdense.hpp':
                    assert body.count('M<=3600') == 1
                    body = body.replace('M<=3600',f'M<={cap}')
                (src/name).write_text(body)
            exe = src/'run'
            subprocess.run(['c++','-std=c++20','-O3','-ftrapv',src/'bandboth.cpp','-o',exe],check=True)
            built[engine] = exe
        work = folder/str(seed)
        work.mkdir()
        args = row['args'].split()
        assert len(args) == 15 and all(x.isdecimal() or x=='empty' for x in args)
        assert (args[0],args[2],args[7],args[8]) == (row['n'],str(seed),'empty',row['steps'])
        assert 0 < int(row['first']) <= int(args[8])
        args[8] = row['first']
        subprocess.run([built[engine],*args],cwd=work,stdout=subprocess.DEVNULL,check=True)
        assert sha256((work/'out.txt').read_bytes()).hexdigest() == row['sha256']
        print('MATCH',row['n'],row['k'],seed,flush=True)


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Run with assertions enabled.')
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('seeds',nargs='*',type=int,help='default all seeds')
    with TemporaryDirectory() as tmp:
        replay(Path(tmp),set(parser.parse_args().seeds))
