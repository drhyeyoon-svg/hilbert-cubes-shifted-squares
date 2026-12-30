#!/usr/bin/env python3
"""Recompute the finite large-base certificate table with Python 3.9+ integers.

Checks the staged data, Taylor coefficients, leaf identities, every merge,
envelope tests and strict total costs. This reads a fixed generated syntax.
It does not elaborate Lean, prove the analytic implications of the tests,
or check the region reduction, modular argument or small bases.
"""
import ast
import csv
import math
import re
from collections import defaultdict
from pathlib import Path

SRC = Path(__file__).resolve().parent.parent / "lean"
LIMIT = 2**223
LABELS = (0, 1, 2, 3, 4, 7, 8, 9)
# Paper columns: leaves, expansions, root entries, C, J, C+J.
PAPER = {
    0: (1134, 12677, 183, 3721, 398948, 402669),
    1: (1134, 12697, 183, 2626, 445562, 448187),
    2: (1143, 12786, 189, 4042, 436675, 440717),
    3: (1133, 12693, 185, 1849, 312824, 314673),
    4: (1140, 12757, 186, 2077, 468430, 470506),
    7: (1114, 12524, 180, 1951, 564620, 566570),
    8: (1117, 12611, 181,  875, 471052, 471927),
    9: (1124, 12662, 187, 1147, 334348, 335494),
}


def check(ok, message):
    if not ok:
        raise ValueError(message)


def read(name):
    return (SRC / (name + ".lean")).read_text(encoding="utf-8")


def taylor():
    c = [1] + [(-1)**(i-1) * 2 * math.comb(2*i-2, i-1) // i for i in range(1, 25)]
    block = read("CubeTaylor").split("def coeff", 1)[1].split("def P", 1)[0]
    data = re.findall(r"^  \| (\d+) => (-?\d+)$", block, re.M)
    check([(int(i), int(a)) for i, a in data] == list(enumerate(c)), "Taylor data")
    # Descending coefficients of Q_j and (-1)^j ((X+1)(4X)^(2j) - X Q_j^2).
    for j in range(25):
        q = [c[b] * 4**(j-b) for b in range(j+1)]
        gap = [16**j, 16**j] + [0]*(2*j)
        for a, u in enumerate(q):
            for b, v in enumerate(q):
                gap[a+b] -= u*v
        for poly in (q, [(-1)**j * x for x in gap]):
            check(min(sum(poly[:i]) for i in range(1, len(poly)+1)) >= 0
                  and sum(poly) > 0 and abs(c[j]) <= 4**j, "Taylor bracket")
    return c


def polynomials():
    # Translate the printable table to base 16 in the actual certificate order.
    table = {}
    with (SRC / "Polynomials.tsv").open(encoding="utf-8") as f:
        rows = csv.DictReader(f, delimiter="\t")
        check(rows.fieldnames == ["term", *"mpqrabcdefgh"] + [f"D{i}" for i in LABELS], "TSV header")
        for row in rows:
            powers = [int(row[x]) for x in "mpqradcgbfeh"]
            z = sum(u * 16**i for i, u in enumerate(powers))
            check(z not in table and 0 <= min(powers) and max(powers) < 16, "TSV code")
            table[z] = [int(row[f"D{i}"]) for i in LABELS]
    check(len(table) == 1144 and sum(z % 16 == 0 for z in table) == 62, "TSV size")
    forms = read("CubeForms")
    parts = re.findall(r"def part(\d+) .*? := (\[[^]]*\])", forms)
    used = re.findall(r"^  part(\d+)", forms, re.M)
    check(used == [i for i, _ in parts] and len(set(used)) == len(used), "tail parts")
    tail = [pair for _, rows in parts for pair in ast.literal_eval(rows)]
    check(len(tail) == len(set(z for z, _ in tail)) == 1082, "tail size")
    for z, word in tail:
        check(z % 16 < 15 and 0 <= word < 2**192, "tail field")
        values = [(word >> (24*i)) % 2**24 - 2**23 for i in range(len(LABELS))]
        check(table[z+1] == values, f"tail at {z}")
    return table


def unpack(expr):
    # Parse each .pair from left to right. The low word of each chunk comes first.
    tokens = iter(expr.replace("(", " ( ").replace(")", " ) ").split())

    def descend():
        check(next(tokens) == "(", "opening parenthesis")
        kind = next(tokens)
        if kind == ".pair":
            yield from descend()
            yield from descend()
        else:
            check(kind == "readChunk", "chunk constructor")
            w, d = int(next(tokens), 16), int(next(tokens))
            check(0 <= d <= 5, "chunk size")
            for _ in range(2**d):
                yield (w % 2**24, (w >> 32) % 2**48 - 2**47,
                       (w >> 24) % 256, (w >> 80) % 2**112)
                w >>= 192
            check(w == 0, "unused chunk bits")
        check(next(tokens) == ")", "closing parenthesis")

    rows = list(descend())
    check(next(tokens, None) is None, "trailing tree data")
    return rows


def digits(j):
    return tuple((j >> s) & 63 for s in (0, 6, 12, 18))


def fee(j, H, ell):
    a, b, c, d = digits(j)
    n, k, e = 2*b+2*c+4*d-18, max(0, 9-2*c-2*d), abs(4-2*d)
    check(n >= 0, f"negative n at {j}")
    cases = [(56, 4, 100, 1)] if d <= 2 else [(56, 4, 1024, 0), (400, 6, 17, 4)]
    for A, t, U, f in cases:
        delta = 2*a+t*n-20-2*k-f*e
        check(delta >= 0 and 2**190 * 17**k * U**e <= H*H * A**n * 100**delta,
              f"monomial envelope at {j}")
    return H * 4**(64-a) * 2**ell


def leaf(mask, rows, original):
    vertices = [i for i in range(8) if mask >> i & 1]
    frame = [20-len(vertices)] + [base-sum((i >> b) & 1 for i in vertices)
                                  for b, base in [(2, 5), (1, 5), (0, 4)]]
    check(all(u % 2 == 0 for u in frame), "odd leaf frame")
    for j, v, _, _ in rows:
        powers = [s//2-u for s, u in zip(frame, digits(j))]
        check(0 <= min(powers) and max(powers) < 16, "leaf powers")
        z = sum(16**(4+i) for i in vertices) + sum(u*16**i for i, u in enumerate(powers))
        y, rem = divmod(v, 4**(j % 64))
        check(rem == 0 and y != 0 and z not in original, "leaf coefficient")
        original[z] = y


def column(i, table, coeff):
    text = read(f"SCol{i}")
    slot = LABELS.index(i)
    check(re.findall(r"^theorem match_terms : matched h0_0 headRows (\d+) = true", text, re.M)
          == [str(slot)], f"packed slot for D{i}")
    head = ast.literal_eval(re.search(r"^def headRows : L := (.*)$", text, re.M)[1])
    common = re.search(rf"^def headRows{i} : L := (.*)$", read("CubeHeads"), re.M)[1]
    expected = {z: row[slot] for z, row in table.items() if row[slot]}
    check(head == ast.literal_eval(common) and len(head) == len(dict(head))
          and dict(head) == {z: v for z, v in expected.items() if z % 16 == 0}, "head rows")

    trees, original, seen = {}, {}, set()
    C = expanded = 0
    for line in text.splitlines():
        if not line.startswith("def h") or line.startswith("def headRows"):
            continue
        name, n, mask, kind, expr = re.fullmatch(
            r"def (h(\d+)_(\d+)) : Hist := \.(node|leaf) (.*)", line).groups()
        n, mask = int(n), int(mask)
        check(name not in seen and mask < 2**n and n <= 8, name)
        seen.add(name)
        if kind == "leaf":
            check(n == 8, name)
            trees[name] = unpack(expr)
            leaf(mask, trees[name], original)
            continue
        expr, left, right = expr.rsplit(" ", 2)
        check(n < 8 and left in (".skip", f"h{n+1}_{mask}")
              and right in (".skip", f"h{n+1}_{mask+2**n}"), f"children of {name}")
        out = defaultdict(int)
        for j, v, _, _ in ([] if left == ".skip" else trees.pop(left)):
            out[j] += v
        step = 1 + 64*(n >> 2) + 4096*((n >> 1) & 1) + 262144*(n & 1)
        for j, v, k, H in ([] if right == ".skip" else trees.pop(right)):
            expanded += 1
            check(1 <= k <= 24 and all(a+k*b < 64 for a, b in zip(digits(j), digits(step))),
                  f"cutoff or carry at {name}")
            for b in range(k):
                out[j+b*step] += v * coeff[b]
            C += abs(v * coeff[k]) * fee(j+k*step, H, bin(mask).count("1"))
        trees[name] = unpack(expr)
        check(sorted((j, v) for j, v in out.items() if v)
              == [(j, v) for j, v, _, _ in trees[name]], f"merge at {name}")

    check(set(trees) == {"h0_0"} and original == expected, f"source of D{i}")
    root = trees["h0_0"]
    J = sum(abs(v) * fee(j, H, 0) for j, v, _, H in root)
    check(C+J < LIMIT, f"cost of D{i}")
    return (len(original), expanded, len(root)) + tuple(
        1 + 10**6 * x // LIMIT for x in (C, J, C+J))


if __name__ == "__main__":
    coefficients, data = taylor(), polynomials()
    print("Costs shown as 1 + floor(10^6 cost / 2^223).")
    print(" i  leaves  expansions  root      C       J     C+J")
    check(set(SRC.glob("SCol*.lean")) == {SRC/f"SCol{i}.lean" for i in LABELS}, "column files")
    check(tuple(PAPER) == LABELS, "table labels")
    for index, reference in PAPER.items():
        result = column(index, data, coefficients)
        check(result == reference, f"paper row {index} differs: {result}")
        print("%2d  %6d  %10d  %4d  %5d  %6d  %6d" % ((index,) + result))
    print("PASS: 8 packed trees, exact cost inequalities and paper rows.")
