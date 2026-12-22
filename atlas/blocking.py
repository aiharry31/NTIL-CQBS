"""Recompute the blocking-line table for the December 21, 2026 archive.

Run from anywhere with Python 3.10+ (standard library only).
Without arguments, check the committed CSV. Use --emit to print a fresh CSV.
"""
import argparse
import csv
import hashlib
import io
import re
from collections import Counter
from itertools import combinations
from math import gcd
from pathlib import Path

ATLAS = Path(__file__).resolve().parent
N = 100
K = 192
SIZE = 394
SNAPSHOT_SHA256 = "573b9a5dfaaa29f39bbc3753285534b733d469494503e44154e2d98511ee0011"
TABLE = ATLAS / "100-192-blocking.csv"


def read_board(path, digest=None):
    data = path.read_bytes()
    if digest is not None:
        assert hashlib.sha256(data).hexdigest() == digest, path
    lines = data.decode("ascii").splitlines()
    assert lines[0] == f"{N} {K}", path
    points = [tuple(map(int, line.split())) for line in lines[1:]]
    assert len(points) == len(set(points)) == K, path
    assert all(0 <= x < N and 0 <= y < N for x, y in points), path
    return set(points)


def canonical(points):
    images = []
    for _ in range(4):
        images.append(tuple(sorted(points)))
        images.append(tuple(sorted((y, x) for x, y in points)))
        points = {(N - 1 - y, x) for x, y in points}
    return min(images)


def blocking_counts(points):
    """Count distinct secant lines at every site using exact integer steps."""
    counts = [0] * (N * N)
    for (x, y), (u, v) in combinations(sorted(points), 2):
        dx, dy = u - x, v - y
        divisor = gcd(dx, dy)
        dx //= divisor
        dy //= divisor
        for a, b, step_x, step_y in (
            (x, y, dx, dy),
            (x - dx, y - dy, -dx, -dy),
        ):
            while 0 <= a < N and 0 <= b < N:
                counts[N * a + b] += 1
                a += step_x
                b += step_y

    # Every occupied site must lie on precisely K-1 pair lines, from
    # pairs containing that point. Any additional pair proves collinearity.
    for x, y in points:
        assert counts[N * x + y] == K - 1, (x, y)
        counts[N * x + y] = -1
    assert counts.count(-1) == K
    return counts


def independent_counts(points):
    """For each empty site, count repeated unoriented primitive directions."""
    counts = []
    for x in range(N):
        for y in range(N):
            if (x, y) in points:
                counts.append(-1)
                continue
            directions = Counter()
            for u, v in points:
                dx, dy = u - x, v - y
                divisor = gcd(dx, dy)
                if dx < 0 or (dx == 0 and dy < 0):
                    divisor = -divisor
                directions[dx // divisor, dy // divisor] += 1
            assert max(directions.values()) <= 2
            counts.append(sum(value == 2 for value in directions.values()))
    return counts


def decode_rle(path):
    header, *lines = path.read_text().splitlines()
    assert header == f"x = {N}, y = {N}", header
    encoded = "".join(lines)
    assert re.fullmatch(r"(?:[0-9]*[ob$])+!", encoded)
    x = y = 0
    points = set()
    for number, symbol in re.findall(r"([0-9]*)([ob$])", encoded):
        count = int(number or "1")
        assert count > 0
        if symbol == "$":
            x = 0
            y += count
        else:
            assert x + count <= N and y < N
            if symbol == "o":
                points.update((u, y) for u in range(x, x + count))
            x += count
    assert len(points) == K
    return points


def build_table():
    # The study uses the frozen first 394 rows. Later additions can be
    # appended to the index without silently expanding this experiment.
    lines = (ATLAS / "100-192.csv").read_bytes().splitlines(keepends=True)
    assert len(lines) >= SIZE + 1
    snapshot = b"".join(lines[: SIZE + 1])
    assert hashlib.sha256(snapshot).hexdigest() == SNAPSHOT_SHA256
    rows = list(csv.DictReader(io.StringIO(snapshot.decode("ascii"))))
    assert len(rows) == SIZE
    seen = set()
    profiles = []
    expected_examples = {55: "S01", 255: "student_run", 260: "student_run_2"}
    for number, row in enumerate(rows, 1):
        assert int(row["index"]) == number
        path = ATLAS / "100" / f"{number:03d}.txt"
        assert row["path"] == f"100/{number:03d}.txt"
        board = read_board(path, row["sha256"])
        key = canonical(board)
        assert tuple(sorted(board)) == key and key not in seen, number
        seen.add(key)
        counts = blocking_counts(board)
        histogram = Counter(c for c in counts if c >= 0)
        assert sum(histogram.values()) == N * N - K
        if number in expected_examples:
            assert row["example"] == expected_examples[number]
            assert counts == independent_counts(board)
            if number == 55:
                featured = ATLAS.parent / "data" / "featured"
                assert board == read_board(featured / "S01.txt")
                assert board == decode_rle(featured / "S01.rle")
            else:
                filename = "student-run.txt" if number == 255 else "student-run-2.txt"
                original = read_board(ATLAS / filename)
                assert board == {(y, x) for x, y in original}
        profiles.append((number, row["sha256"], histogram))

    assert Counter(min(h) for _, _, h in profiles) == {1: 347, 2: 41, 3: 6}
    assert [(i, h[3]) for i, _, h in profiles if min(h) == 3] == [
        (1, 40), (54, 48), (55, 68), (255, 76), (392, 72), (393, 40)
    ]
    assert [(min(h), h[min(h)]) for i, _, h in profiles if i == 260] == [(2, 4)]

    maximum = max(max(h) for _, _, h in profiles)
    output = io.StringIO(newline="")
    writer = csv.writer(output, lineterminator="\n")
    writer.writerow(
        ["index", "sha256", "empty_sites", "min_lines", "sites_at_min", "max_lines"]
        + [f"sites_{i}" for i in range(maximum + 1)]
    )
    for number, digest, h in profiles:
        writer.writerow(
            [f"{number:03d}", digest, sum(h.values()), min(h), h[min(h)], max(h)]
            + [h[i] for i in range(maximum + 1)]
        )
    return output.getvalue()


def main():
    if not __debug__:
        raise SystemExit("Run without -O to enable all checks.")
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--emit", action="store_true", help="print the recomputed CSV")
    arguments = parser.parse_args()
    result = build_table()
    if arguments.emit:
        print(result, end="")
    else:
        assert TABLE.read_bytes() == result.encode("ascii"), "blocking table differs"
        print("PASS: 394 distinct D4 classes; 9,808 empty sites each; minima 1:347, 2:41, 3:6")


if __name__ == "__main__":
    main()
