"""Compare the three public encodings and check the exceptional pair."""
from pathlib import Path
import sys
import csv

HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parents[1]))
from verify import read_board, read_rle, rotate

file=HERE/'points/200_362.txt'
n,q=read_board(file)
assert n==200 and len(q)==362 and (n,q)==read_rle(file.with_suffix('.rle'))
with file.with_suffix('.csv').open() as stream:
    assert sorted(q)==[(int(r['x']),int(r['y'])) for r in csv.DictReader(stream)]
assert q-rotate(n,q)=={(52,52),(147,147)} and rotate(n,rotate(n,q))==q
for f in ['cycles/200/b10.txt','cycles/search/outputs/Ray200_517200.txt','rotation/200_362.txt']:
    assert read_board(HERE.parent/f)==(n,q)
print('PASS 200 x 200: 90 complete orbits + one opposite pair. TXT, CSV, RLE and search agree.')
