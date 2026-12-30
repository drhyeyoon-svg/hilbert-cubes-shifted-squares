#!/usr/bin/env python3
"""Recheck the small-base certificate ranges and continued fractions (Python 3.8+).

Run from any directory with Python 3. The default replays every initial state.
--coverage-only checks the table, declarations and concatenation trees alone.

The text checks recognize the generated certificate syntax in this particular
source release. No Lean code is executed or evaluated here. The arithmetic is
a separate implementation of CFCheck.lean and the terminal test in StageOne.lean.
It assumes the reduction to the conics and the soundness of the tests. This
script cannot establish those implications, verify Lean proof terms, or tell
whether the final Lean statement expresses the intended mathematical theorem.
"""
import argparse
from math import isqrt
from pathlib import Path
import re

LEAN = Path(__file__).resolve().parent.parent / 'lean'
# m: (cap, H_min, number of s indices, number of starting states)
TABLE = {
    3:  (168,     675,       42,      84),
    8:  (1119,    15223,     1119,    1119),
    15: (3779,    26038,     944,     944),
    24: (9503,    108190,    9503,    9503),
    35: (20019,   337958,    5004,    5004),
    48: (37439,   875326,    37439,   37439),
    63: (64259,   1984246,   16064,   16064),
    80: (103359,  4070078,   103359,  103359),
    99: (158003,  7722790,   39500,   39500),
}
ROW = re.compile(r'private theorem (row\d+) : Cert (\d+) (\d+) (\d+) := ⟨by decide \+kernel⟩')
HORIZON = 260


def require(ok, message):
    if not ok:
        raise ValueError(message)


def interval_tree(expression, intervals, source):
    """Parse leaves and (cat left right rfl), returning a half-open interval."""
    tokens = iter(expression.replace('(', ' ( ').replace(')', ' ) ').split())
    available = intervals.copy()

    def visit():
        name = next(tokens, None)
        if name != '(':
            require(name in available, f'{source}: missing or repeated leaf {name}')
            return available.pop(name)
        require(next(tokens, None) == 'cat', f'{source}: expected cat')
        lo, edge = visit()
        start, hi = visit()
        require(edge == start, f'{source}: gap or overlap at {edge}, {start}')
        require(next(tokens, None) == 'rfl' and next(tokens, None) == ')',
                f'{source}: missing join evidence')
        return lo, hi

    result = visit()
    require(not available and next(tokens, None) is None, f'{source}: unused leaves or tokens')
    return result


def certificate(m, count):
    """Check the interval attached to each row, block and checked theorem."""
    main = (LEAN / f'CFM{m}.lean').read_text(encoding='utf-8')
    modules = re.findall(r'^import (\w+)$', main, re.M)
    files = {p.stem for p in LEAN.glob(f'CFM{m}B*.lean')}
    require(files and set(modules) == files and len(modules) == len(files),
            f'm={m}: inconsistent block imports')
    blocks = {}
    rows = 0
    for name in modules:
        lines = (LEAN / (name + '.lean')).read_text(encoding='utf-8').splitlines()
        leaves = {}
        for line in lines:
            if not line.startswith('private theorem'):
                continue
            match = ROW.fullmatch(line)
            require(match, f'{name}: unrecognized row {line}')
            key, base, start, length = match.groups()
            lo, n = int(start), int(length)
            require(int(base) == m and key == f'row{lo}' and key not in leaves
                    and 0 < n <= 32, f'{name}: invalid {key}')
            leaves[key] = lo, lo + n
        rows += len(leaves)
        key = 'block' + name
        header = re.fullmatch(rf'theorem {key} : Cert {m} (\d+) (\d+) :=', lines[-3])
        require(header and lines[-1] == 'end SmallCF', f'{name}: malformed block')
        lo, n = map(int, header.groups())
        blocks[key] = interval_tree(lines[-2], leaves, name)
        require(blocks[key] == (lo, lo + n), f'{name}: wrong block interval')
    header = f'theorem checked{m} : Cert {m} 0 (size {m}) :='
    lines = main.splitlines()
    require(lines.count(header) == 1, f'm={m}: wrong top-level declaration')
    actual = interval_tree(lines[lines.index(header) + 1], blocks, f'checked{m}')
    require(actual == (0, count), f'm={m}: wrong final interval {actual}')
    return len(blocks), rows


def terminal(m, N, s, a1, coeff, stats):
    """Consider the possible zero remainder, including the final square test."""
    if not a1 or s % a1:
        return
    y = isqrt(s // a1)
    if a1 * y * y != s:
        return
    stats['square'] += 1
    b = abs(coeff) * y
    p, rem = divmod(max(0, b*b - 1), m)  # Lean subtraction on naturals
    if rem or p <= 100000 or (p - N) % m:
        return
    stats['audit'] += 1
    # CubeNatural.Audit.test. Find the first integer whose scaled square
    # is strictly above the lower endpoint, then check the upper endpoint.
    center = (4*m + 1) * p
    scale = 16*m*p*p
    low = ((p-1) * (center-1))**2
    high = ((p-1) * (center+1))**2
    f = isqrt(low // scale) + 1
    if scale * f*f >= high:
        return
    stats['inside'] += 1
    z = max(0, p*f*f - (p-1)**3)
    if isqrt(z)**2 == z:
        raise ValueError(f'unexcluded terminal case m={m} s={s} p={p} b={b} f={f}')


def replay(m, N, s, M, R, stats):
    """Use signed division and nearest-integer comparisons in exact integers."""
    a, b = M*M*m, M*m*R
    D = a*N
    root, H = isqrt(D), isqrt(4*D)
    U, c, d = 10**70, 0, 1
    require(4*s <= H and 4*a < 3*H, f'm={m} s={s}: initial bounds')
    depth = 0
    while a and U:
        if depth == HORIZON:
            raise ValueError(f'm={m} s={s} R={R}: budget exhausted')
        depth += 1
        # Start from floor((b + sqrt(D))/a). Round up exactly if the
        # half-step is at or below the irrational or rational target.
        k = (b + root) // a
        threshold = (2*k+1)*a - 2*b
        if threshold <= 0 or threshold*threshold <= 4*D:
            k += 1
        if k < 1 or k != (H + 2*b + a) // (2*a):
            raise ValueError(f'm={m} s={s}: inconsistent quotient at {depth}')
        b = a*k - b
        signed, rem = divmod(b*b - D, a)
        a = abs(signed)
        if rem or b < 0 or 4*a >= 3*H:
            raise ValueError(f'm={m} s={s}: invalid state at {depth}')
        coeff = c*k + d
        terminal(m, N, s, a, coeff, stats)
        c, d = (coeff if signed >= 0 else -coeff), -c
        U = (2*U) // (2*k-1)
    stats['states'] += 1
    stats['steps'] += depth
    stats['max_depth'] = max(stats['max_depth'], depth)
    stats['zero_a' if a == 0 else 'zero_U'] += 1


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--coverage-only', action='store_true', help='skip continued fractions')
    args = parser.parse_args()
    totals = [0, 0, 0, 0]
    stats = dict(states=0, steps=0, max_depth=0, zero_a=0, zero_U=0, square=0, audit=0, inside=0)
    print('m  blocks  rows  indices  starts  H_min', flush=True)
    for m, expected in TABLE.items():
        M = 4*m if m in (3, 8) else m
        A = M*M*m
        cap = 168 if m == 3 else 16*m*m + 12*m - 1
        min_N = 16*m**3 - cap
        H_min = isqrt(4*A*min_N)
        stride = 4 if m % 2 else 1
        count = cap // stride
        starts = count * (2 if m == 3 else 1)
        require((cap, H_min, count, starts) == expected, f'm={m}: table mismatch')
        require(m <= min_N and 16*m**3 <= 10**8 and 4*A < 3*H_min and 4*cap <= H_min,
                f'm={m}: endpoint bounds')
        blocks, rows = certificate(m, count)
        for i, value in enumerate((blocks, rows, count, starts)):
            totals[i] += value
        if not args.coverage_only:
            before = stats['states']
            for s in range(stride, cap+1, stride):
                N = 16*m**3 - s
                if m == 3:
                    choices = (N, N-m)
                elif m == 8:
                    choices = (N - m*(N % 2),)
                else:
                    choices = (N,)
                for R in choices:
                    replay(m, N, s, M, R, stats)
            require(stats['states'] - before == starts, f'm={m}: wrong state count')
        print(f'{m:2} {blocks:6} {rows:5} {count:8} {starts:7} {H_min:7}', flush=True)
    require(totals == [212, 6658, 212974, 213016], f'unexpected totals {totals}')
    print('PASS: 212 blocks, 6658 rows, 212974 indices, 213016 initial states')
    if args.coverage_only:
        print('Arithmetic replay skipped.')
    else:
        print('PASS: no unexcluded terminal cases or exhausted budgets')
        print(' '.join(f'{k}={v}' for k, v in stats.items()))


if __name__ == '__main__':
    main()
