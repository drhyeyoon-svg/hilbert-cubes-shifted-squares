#!/usr/bin/env python3
"""Recheck the short-interval computation of Section 2 by looping over p, not b."""
from math import isqrt
P=100000
a=2
total=b_squares=inside=hits=0
while (4*(a*a-1))**4<P**3:
    m=a*a-1
    for p in range(5*m+1,P+1):
        total+=1
        if isqrt(m*p+1)**2!=m*p+1:continue
        b_squares+=1
        # S*y^2 in the open integer interval (lo,hi).
        lo=((p-1)*((4*m+1)*p-1))**2
        hi=((p-1)*((4*m+1)*p+1))**2
        S=16*m*p*p
        first=isqrt(lo//S)+1
        last=isqrt((hi-1)//S)
        if last>first:raise ArithmeticError('interval contains two integers')
        for y in range(first,last+1):
            inside+=1
            E2=p*y*y-(p-1)**3
            if E2<0:raise ArithmeticError('unexpected negative norm')
            if isqrt(E2)**2==E2:
                print('UNEXCLUDED',m,p,y)
                hits+=1
    a+=1
if a!=38 or hits:raise ArithmeticError((a,hits))
print('a = 2..37, p = 5m+1..100000')
print('pairs',total,'mp+1 square',b_squares,'inside interval',inside,'survivors',hits)
print('PASS: short-interval calculation only. The proof of the interval is in StageOne.')

