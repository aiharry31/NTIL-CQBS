"""Check two shortest paths with different floors, and a quarter-turn witness."""
from pathlib import Path
from itertools import combinations
from collections import deque
import json
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent))
from verify import read_board, validate, insert, rotate


def check_quarter():
    n,original = read_board(HERE.parent/'data/featured/A.txt')
    validate(n,original)
    q = original.copy()
    moves = (HERE/'A-221.txt').read_text().split()
    low = len(q)
    for step in moves:
        v = int(step[1:])
        assert 0<=v<10000 and step[0] in '+-'
        group = {divmod(v,n),divmod(9999-v,n)}
        group |= rotate(n,group)
        assert len(group)==4
        for p in group:
            if step[0]=='-':
                q.remove(p)
            else:
                insert(q,p)
        low = min(low,len(q))
    assert len(moves)==221 and len(q)==low==176 and not q&original
    print('A: 221 quarter-turn moves, floor 176, disjoint endpoint.')


def small():
    data = json.loads((HERE/'example11.json').read_text())
    start = frozenset(data['START'])
    cells = range(121)
    # A bit mask for every secant in the 11 by 11 board.
    blocked = {}
    for p,q in combinations(cells,2):
        a,b = divmod(p,11)
        c,d = divmod(q,11)
        blocked[p,q] = blocked[q,p] = sum(
            1<<r for r in cells for x,y in [divmod(r,11)] if (x-a)*(d-b)==(y-b)*(c-a))

    def additions(s):
        mask = (1<<121)-1
        for p,q in combinations(s,2):
            mask &= ~blocked[p,q]
        while mask:
            bit = mask & -mask
            yield bit.bit_length()-1
            mask -= bit

    def full(s,minimum):
        if len(s)==22:
            return True
        return any(full(s|{v},v+1) for v in additions(s) if v>=minimum and v not in start)

    for key,steps,floor in [('LONG',84,20),('SHORT',10,19)]:
        q = set(start)
        low = len(q)
        moves = data[key].split()
        for t in moves:
            v = int(t[1:])
            assert t[0] in '+-' and (v in q)==(t[0]=='-') and 0<=v<121
            q ^= {v}
            validate(11,{divmod(p,11) for p in q})
            low = min(low,len(q))
        assert (len(q),len(moves),low)==(22,steps,floor)

    # Fewer than ten single moves implies at most three deletions of original cells.
    for k in range(4):
        for removed in combinations(start,k):
            assert not full(start-set(removed),0)
    print('Floor 19: length 10 attained, no full target within three deletions.')

    # Exhaust all single-step paths above floor 20, stopping at first possible insertion to 22.
    queue = deque([(start,0)])
    seen = {start}
    while queue:
        s,steps = queue.popleft()
        choices = list(additions(s))
        if len(s)==21 and choices:
            assert steps+1==84
            print('Floor 20: shortest length 84 by breadth-first search.')
            return
        nxt = (s-{v} for v in s) if len(s)==21 else (s|{v} for v in choices)
        for t in nxt:
            if t not in seen:
                seen.add(t)
                queue.append((t,steps+1))
    raise ValueError('no full target')


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('Assertions required')
    check_quarter()
    small()
