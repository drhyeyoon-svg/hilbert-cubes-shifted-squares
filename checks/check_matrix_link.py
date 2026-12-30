#!/usr/bin/env python3
"""Compare Lean's 128 explicit rows with the TSV, recheck every minor and cofactor identity.

The two determinant calculations use Bareiss elimination and Laplace expansion.
Use --table to export all 576 signed integers. The main Lean files do not read this table.
"""
from pathlib import Path
from itertools import combinations, product
from math import gcd
from collections import Counter
from functools import lru_cache
import sys, re
from check_minors import matrix, read_heads, COLS
from check_forms import determinant as bareiss

BASE = Path(__file__).resolve().parent

def check(ok, why):
    if not ok:
        raise ValueError(why)

def main():
    lean = (BASE.parent/'lean'/'EightMinors.lean').read_text(encoding='utf8')
    printed = re.findall(r'^def b(\d+)_(\d+) : Row := ⟨([0-9,\-]+)⟩$',lean,re.M)
    rows = {(int(k),int(i)):list(map(int,row.split(','))) for k,i,row in printed}
    check(len(printed)==len(rows)==128, 'Lean row count')
    calls = re.findall(r'^theorem checked(\d+) : Certified (\d+) ([\w ]+) := by$',lean,re.M)
    check(len(calls)==16,'certificate count')
    heads = read_heads()
    counts = Counter()
    export=['signs\tk\trow_labels\tfirst_column\tvalue']
    for k,sign in enumerate(product((1,-1),repeat=4)):
        B=matrix(heads,sign)
        check(B==[rows[k,j] for j in range(8)], ('Lean row mismatch',k))
        @lru_cache(None)
        def laplace(subset):
            if not subset: return 1
            c=7-len(subset)
            return sum((-1)**j*B[t][c]*laplace(subset[:j]+subset[j+1:])
                       for j,t in enumerate(subset))
        delta={}
        for n in (7,6):
            values=[]
            for ix in combinations(range(8),n):
                b=bareiss([B[i][7-n:] for i in ix])
                check(b==laplace(ix),('minor mismatch',k,n,ix))
                values.append(b)
                export.append('\t'.join([''.join('+' if x>0 else '-' for x in sign),
                    str(n),','.join(str(COLS[i]) for i in ix),('1' if n==7 else 'p'),str(b)]))
            delta[n]=gcd(*values)
        d=delta[6]
        check(0<d==delta[7]==5**((sign[0]!=sign[1])+(sign[0]!=sign[2])), ('gcd',k))
        check(calls[k]==(str(k),str(d),' '.join(f'b{k}_{i}' for i in range(8))), ('certificate',k))
        counts[d]+=1
        for ix in combinations(range(8),7):
            v=[0]*7
            for t,i in enumerate(ix):
                c=(-1)**t*laplace(ix[:t]+ix[t+1:])
                q,rem=divmod(c,d)
                check(rem==0, ('cofactor division',k,ix,i))
                for j in range(7):v[j]+=q*B[i][j]
            check([d*x for x in v]==[laplace(ix)]+[0]*6,('normalized identity',k,ix))
    text='\n'.join(export)+'\n'
    if sys.argv[1:]==['--table']:
        sys.stdout.write(text)
        return
    check(not sys.argv[1:],'use no options or --table')
    check(text==(BASE/'Minors.tsv').read_text(encoding='utf8'),'minor table mismatch')
    print('PASS: 128 literal rows, 896 coefficients, 576 signed minors, 128 normalized identities.')
    print('Number of sign cases at each common gcd:',dict(sorted(counts.items())))
if __name__=='__main__':
    main()
