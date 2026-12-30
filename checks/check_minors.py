#!/usr/bin/env python3
"""Compute the minor gcds directly from Polynomials.tsv by Laplace expansion.

Uses no sign multipliers, Lean source text, Bareiss elimination or other
project scripts. At each sign pattern the small determinants use the last
six columns, and the large determinants use all seven columns.
"""
from csv import DictReader
from functools import lru_cache
from itertools import combinations, product
from math import gcd, prod
from pathlib import Path

COLS = (0,1,2,3,4,7,8,9)
TSV = Path(__file__).resolve().parent.parent/'lean/Polynomials.tsv'


def read_heads():
    with TSV.open(encoding='utf8') as f:
        data = DictReader(f,delimiter='\t')
        if data.fieldnames != ['term',*'mpqrabcdefgh']+['D'+str(i) for i in COLS]:
            raise ValueError('expected exactly the selected eight labels')
        heads = []
        support = set()
        for row in data:
            if None in row:
                raise ValueError('trailing fields')
            powers = tuple(int(row[j]) for j in 'mpqrabcdefgh')
            if min(powers) < 0 or powers in support:
                raise ValueError('negative exponent or repeated term')
            support.add(powers)
            if not powers[0]:
                heads.append(row)
    if len(heads) != 62 or len(support) != 1144:
        raise ValueError('wrong polynomial support')
    return heads


def matrix(heads,signs):
    # Columns are ordered by p-degree + 2*q-degree + 4*r-degree.
    A = [[0]*7 for _ in COLS]
    for row in heads:
        bits = tuple(int(row[k]) for k in 'pqr')
        k = sum(2**i*t for i,t in enumerate(bits))
        if max(bits)>1 or k>=7:
            raise ValueError('unexpected power of p, q or r')
        a,b,c,d,e,f,g,h = (int(row[j]) for j in 'abcdefgh')
        if max(a,b,c,d,e,f,g,h)>1:
            raise ValueError('invalid root exponent')
        if any(z%2 for z in (a+e+f+g,b+1+e+f+h,c+1+e+g+h,d+f+g+h)):
            raise ValueError('normalization would depend on a,b,c,d')
        s = prod(t**n for t,n in zip(signs,(e,f,g,h)))
        for j,col in enumerate(COLS):
            A[j][k] += s*int(row['D'+str(col)])
    return A


def gcds(A):
    @lru_cache(None)
    def delta(rows):
        if not rows:
            return 1
        c = 7-len(rows)
        return sum((-1)**j*A[i][c]*delta(rows[:j]+rows[j+1:]) for j,i in enumerate(rows))
    return tuple(gcd(*(delta(r) for r in combinations(range(8),n))) for n in (7,6))


if __name__=='__main__':
    heads = read_heads()
    print('Rows',COLS,'over (1,p,q,pq,r,pr,qr)')
    print('signs    gcd7   gcd6')
    for s in product((1,-1),repeat=4):
        g,h = gcds(matrix(heads,s))
        if g!=h or g!=5**(int(s[0]!=s[2])+int(s[0]!=s[1])):
            raise ValueError((s,g,h))
        print('%s %8d %6d'%(''.join('+' if t>0 else '-' for t in s),g,h))
    print('PASS: 16 sign patterns, each with 8 seven-row and 28 six-row minors.')
