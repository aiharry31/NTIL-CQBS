"""Check both added sites against the original hyperbola for every prime."""
import csv
import math
from pathlib import Path


def primes(limit):
    sieve = bytearray([1]) * (limit+1)
    for i in range(2, math.isqrt(limit)+1):
        if sieve[i]:
            sieve[i*i::i] = bytes((limit-i*i)//i+1)
    return [p for p in range(2, limit+1) if sieve[p]]


def parameters():
    rows = []
    for file in sorted(Path(__file__).parent.glob('anchors-*.csv')):
        with file.open() as stream:
            rows.extend(tuple(map(int, row.values())) for row in csv.DictReader(stream))
    assert [p for p, *_ in rows] == primes(500000)[2:]
    assert len(rows) == 41536
    for p, c, a, b in rows:
        assert 0 < c < p and 0 < a <= p and 0 < b <= p and a != b and a+b != p
        assert max(a, b) < p or (p, c, a, b) == (7, 1, 1, 7)
    return rows


PL0 = primes(1024)


# Tonelli-Shanks for the quadratic congruences on each ray.
def sq(z, p):
    if not z:
        return 0
    if pow(z, (p - 1) // 2, p) != 1:
        return None
    if p % 4 == 3:
        return pow(z, (p + 1) // 4, p)
    q = p - 1
    s = 0
    while q % 2 == 0:
        s += 1
        q //= 2
    a = 2
    while pow(a, (p - 1) // 2, p) != p - 1:
        a += 1
    c = pow(a, q, p)
    t = pow(z, q, p)
    r = pow(z, (q + 1) // 2, p)
    while t != 1:
        i = 1
        u = t * t % p
        while u != 1:
            i += 1
            u = u * u % p
        b = pow(c, 1 << s - i - 1, p)
        r = r * b % p
        c = b * b % p
        t = t * c % p
        s = i
    return r


def divisors(n):
    A = [1]
    for d in PL0:
        if d * d > n:
            break
        if n % d:
            continue
        v = 1
        before = A[:]
        while n % d == 0:
            n //= d
            v *= d
            A.extend((j * v for j in before))
    if n > 1:
        A.extend((j * n for j in A[:]))
    return A


def check(p, c, a):
    h = p // 2

    def legal(x, y):
        if not -h <= x <= p + h or not 0 < y < 2 * p or x * y % p != c:
            return False
        return x <= 0 or x >= p or y <= h or (y > p + h)

    def roots(z):
        r = sq((a * a + 4 * z) % p, p)
        if r is None:
            return ()
        return ((a + r) * ((p + 1) // 2) % p, (a - r) * ((p + 1) // 2) % p)

    def pair(x, y, X, Y):
        if legal(x, y) and legal(X, Y):
            assert (x - a) * Y == (X - a) * y
            raise ValueError((p, c, a, x, y, X, Y))
    tests = 0
    for sign in (-1, 1):
        for x in roots(sign * c):
            v = (x - a) * sign % p
            pair(a + sign * v, v, a + sign * (v + p), v + p)
        m0 = -sign * a % p
        for M in (m0, m0 + p):
            U = p + h - a if sign > 0 else a + h
            if M >= 2 * U:
                continue
            for s in divisors(M):
                if s < 3:
                    continue
                d = M // s
                first = max(1, s - U // d)
                end = (s - 1) // 2
                if first > end:
                    continue
                emax = (2 * p - 1) // (s - end)
                if end - first + 1 <= 2 * emax:
                    for i in range(first, end + 1):
                        tests += 1
                        x = a + sign * d * i
                        if x % p == 0:
                            continue
                        y = c * pow(x, -1, p) % p
                        for z in (y, y + p):
                            if z % i == 0:
                                pair(x, z, a + sign * d * (s - i), (s - i) * (z // i))
                else:
                    for e in range(1, emax + 1):
                        tests += 1
                        for x in roots(sign * c * d * pow(e, -1, p)):
                            u = (x - a) * sign % p
                            if not 0 < 2 * u < M or u % d:
                                continue
                            i = u // d
                            pair(a + sign * u, i * e, a + sign * (M - u), (s - i) * e)
    return tests


def check_seven():
    from itertools import combinations
    pts = [(x, y) for x in range(-3, 11) for y in range(1, 14)
           if x*y % 7 == 1 and (x <= 0 or x >= 7 or y <= 3 or y > 10)]
    pts += [(1, 0), (7, 0), (6, 14), (0, 14)]
    assert len(pts) == 22
    for (x, y), (a, b), (u, v) in combinations(pts, 3):
        assert (x-a)*(y-v) != (x-u)*(y-b)


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Assertions required')
    check_seven()
    total = 0
    for i, (p, c, a, b) in enumerate(parameters(), 1):
        if p != 7:
            total += check(p, c, a) + check(p, c, b)
        if i % 5000 == 0:
            print(i, 'primes checked', flush=True)
    assert total == 29570911
    print('All 41,536 parameter sets passed.', total, 'ray tests and a direct check at p=7.')
