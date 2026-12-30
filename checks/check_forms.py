#!/usr/bin/env python3
"""Produce and verify the eight integer multipliers for each sign pattern.

Inputs are the printable coefficient and sign tables. The determinant routine
uses fraction-free elimination. Verification of the final multipliers expands
the polynomials directly and does not invoke determinant identities.
Run with --export to regenerate SignIdentities.tsv on standard output.
"""
from collections import defaultdict
from itertools import product
from math import gcd, prod
from pathlib import Path
import csv
import sys

HERE = Path(__file__).resolve().parent
SOURCE = HERE.parent / 'lean' / 'Polynomials.tsv'
COLS = (0, 1, 2, 3, 4, 7, 8, 9)
VARS = 'mpqrabcdefgh'
MONOMIALS = ((0,0,0), (1,0,0), (0,1,0), (1,1,0), (0,0,1), (1,0,1), (0,1,1))
SIGNS = tuple(product((1, -1), repeat=4))


def check(ok, message):
    if not ok:
        raise ValueError(message)


def read_heads():
    heads, seen = [], set()
    with SOURCE.open(encoding='utf-8') as f:
        it = csv.reader(f, delimiter='\t')
        check(next(it) == ['term', *VARS] + ['D'+str(i) for i in COLS], 'table header')
        for line in it:
            powers = tuple(map(int, line[1:13]))
            weight = tuple(map(int, line[13:]))
            check(len(powers) == 12 and len(weight) == 8 and any(weight), 'row dimensions')
            check(min(powers) >= 0 and powers not in seen, 'negative power or duplicate')
            seen.add(powers)
            check(line[0] == '*'.join(x+('^'+str(y) if y>1 else '')
                                      for x,y in zip(VARS,powers) if y), 'monomial')
            m,p,q,r,a,b,c,d,e,f,g,h = powers
            check(max(powers[4:]) <= 1, 'root powers')
            twice = (20-2*m-sum(powers[4:]),5-2*p-b-e-f-h,5-2*q-c-e-g-h,4-2*r-d-f-g-h)
            check(all(u >= 0 and u%2 == 0 for u in twice), 'weight')
            if m:
                continue
            # Normalize b*c times the root product using a^2=...=h^2=1.
            diff = (a-e-f-g,b+1-e-f-h,c+1-e-g-h,d-f-g-h)
            check(all(k%2 == 0 for k in diff), 'parity')
            check((p,q,r) in MONOMIALS, 'head monomial')
            heads.append(((p,q,r), (e,f,g,h), weight))
    check(len(seen) == 1144 and len(heads) == 62, 'support')
    return heads


def determinant(matrix):
    # Bareiss elimination with row swaps. No rational or floating-point values.
    a = [row[:] for row in matrix]
    n = len(a)
    sign = previous = 1
    for j in range(n-1):
        pivot = next((k for k in range(j,n) if a[k][j]), None)
        if pivot is None:
            return 0
        if pivot != j:
            a[j], a[pivot] = a[pivot], a[j]
            sign *= -1
        for i in range(j+1,n):
            for k in range(j+1,n):
                v = a[i][k]*a[j][j] - a[i][j]*a[j][k]
                a[i][k], rem = divmod(v, previous)
                check(rem == 0, 'nonintegral Bareiss step')
        previous = a[j][j]
    return sign*a[-1][-1]


def bezout(a, b):
    # Euclidean algorithm on absolute values, restoring signs at the end.
    x,y = abs(a),abs(b)
    u,v,s,t = 1,0,0,1
    while y:
        q = x//y
        x,y = y,x-q*y
        u,v,s,t = s,t,u-q*s,v-q*t
    if a < 0:
        u = -u
    if b < 0:
        v = -v
    check(u*a+v*b == x == gcd(a,b), 'Bezout identity')
    return x,u,v


def multipliers(heads, signs):
    matrix = [[0]*7 for _ in COLS]
    for term,mask,weights in heads:
        col = MONOMIALS.index(term)
        sign = prod(t for t,k in zip(signs,mask) if k)
        for row,v in zip(matrix,weights):
            row[col] += sign*v

    # Delete each row in turn. Pad the corresponding cofactor vector with 0.
    dets, cofactors = [], []
    for omit in range(8):
        subset = matrix[:omit]+matrix[omit+1:]
        dets.append(determinant(subset))
        coeff = [(-1)**i * determinant([r[1:] for r in subset[:i]+subset[i+1:]])
                 for i in range(7)]
        coeff.insert(omit,0)
        cofactors.append(coeff)
    delta = gcd(*dets)
    check(delta > 0 and delta == gcd(*(c for row in cofactors for c in row)), 'minor gcd')
    g,w = 0,[0]*8
    for det,row in zip(dets,cofactors):
        g,u,v = bezout(g,det//delta)
        w = [u*x + v*(c//delta) for x,c in zip(w,row)]
    check(g == 1, 'nonunit constant')
    return w


def table(heads):
    lines = ['\t'.join(list('UVWX')+['D'+str(i) for i in COLS])]
    for signs in SIGNS:
        w = multipliers(heads,signs)
        # Re-expand by monomial. No stored reduced matrix enters this check.
        out = defaultdict(int)
        for term,mask,weights in heads:
            sign = prod(s**x for s,x in zip(signs,mask))
            out[term] += sign*sum(a*b for a,b in zip(weights,w))
        check({k:v for k,v in out.items() if v} == {(0,0,0):1}, 'bad identity '+str(signs))
        lines.append('\t'.join(map(str,(*signs,*w))))
    return '\n'.join(lines)+'\n'


if __name__ == '__main__':
    data = table(read_heads())
    if sys.argv[1:] == ['--export']:
        sys.stdout.write(data)
    elif sys.argv[1:]:
        raise SystemExit('Use no arguments or --export')
    else:
        check(data == (HERE/'SignIdentities.tsv').read_text(encoding='utf-8'),
              'multiplier table differs from the regenerated table')
        print('Eight columns, 1144 monomials, 62 heads. Weight and parity checks passed.')
        for i, signs in enumerate(SIGNS):
            print('%2d  %s  sum = 1' % (i,''.join('+' if s>0 else '-' for s in signs)))
        print('PASS: 16 integer polynomial identities, each with eight multipliers.')
