#!/usr/bin/env python3
"""Export the D_i = P_i + m T_i coefficients as TSV.

This is a reading aid only. No Lean module imports this file or its output.
The decoder reads the eight rows of P in two ways and compares them.
Run 'python3 export_forms.py' to check the table, or '--stdout' to print it.
"""
import ast
import re
import sys
from pathlib import Path

base = Path(__file__).resolve().parent
# The suffixes are the original polynomial labels. The packed words
# use the dense slots 0,...,7 in this order.
labels = (0,1,2,3,4,7,8,9)
def check(ok,msg):
    if not ok:
        raise ValueError(msg)

names = "mpqrabcdefgh"
packed = "mpqradcgbfeh"
zero = (0,)*12

def read(name):
    return (base/name).read_text(encoding="utf-8")

def add(x,y):
    return tuple(a+b for a,b in zip(x,y))

def unpack(code):
    check(0 <= code < 16**12,"invalid monomial code")
    return tuple((code >> (4*packed.index(x))) % 16 for x in names)

def expand(node):
    if isinstance(node,ast.Constant) and type(node.value) is int:
        return {zero:node.value}
    if isinstance(node,ast.Name) and len(node.id)==1 and node.id in names:
        return {tuple(int(x==node.id) for x in names):1}
    if isinstance(node,ast.UnaryOp) and isinstance(node.op,ast.USub):
        return {x:-v for x,v in expand(node.operand).items()}
    if isinstance(node,ast.BinOp):
        a,b=expand(node.left),expand(node.right)
        if isinstance(node.op,ast.Add):
            for x,v in b.items():
                a[x]=a.get(x,0)+v
            return a
        if isinstance(node.op,ast.Mult):
            out={}
            for x,v in a.items():
                for y,w in b.items():
                    z=add(x,y)
                    out[z]=out.get(z,0)+v*w
            return out
    raise ValueError(ast.dump(node))

def table():
    coeff={}
    columns=read("CubeHeads.lean")
    forms=read("CubeObstruction.lean")
    check(tuple(map(int,re.findall(r"^def headRows(\d+) :",columns,re.M)))==labels,"head label mismatch")
    check(tuple(map(int,re.findall(r"^def P(\d+) \(",forms,re.M)))==labels,"polynomial label mismatch")
    for j,i in enumerate(labels):
        txt=columns.split(f"def headRows{i} : L := ")[1].splitlines()[0]
        parsed=ast.literal_eval(txt)
        from_list={unpack(x):v for x,v in parsed if v}
        check(len(from_list)==len(parsed),f"duplicate or zero entry in D{i}")
        poly=forms.split(f"def P{i} (")[1].split(":=\n",1)[1].split("\n",1)
        expr=poly[0]+"\n"+poly[1]
        expr=re.split(r"\n(?![ \t])",expr,maxsplit=1)[0].strip()
        from_expansion=expand(ast.parse(expr,mode="eval").body)
        check({x:v for x,v in from_expansion.items() if v}==from_list,f"expanded P{i} differs from packed data")
        for x,v in from_list.items():
            check(x[0]==0,"unexpected m in head")
            coeff.setdefault(x,[0]*len(labels))[j]=v
    check(len(coeff)==62,"head support")
    corrections=read("CubeForms.lean")
    check(list(map(int,re.findall(r"part(\d+)",corrections.split("def rows :")[1].split("def T (")[0])))==list(range(34)),"part sequence")
    rows=re.findall(r"^  \((\d+), (\d+)\)",corrections,re.M)
    check(len(rows)==1082,"correction support")
    for x,y in rows:
        key=add(unpack(int(x)),(1,)+(0,)*11)
        check(key[0]<16,"carry in correction")
        check(key not in coeff and 0<=int(y)<2**192,"correction code or word")
        coeff[key]=[((int(y)>>(24*i))%2**24)-2**23 for i in range(len(labels))]
        check(any(coeff[key]),"empty correction")
    out=["\t".join(["term"]+list(names)+[f"D{i}" for i in labels])]
    for x,v in sorted(coeff.items()):
        term="*".join(t if n==1 else f"{t}^{n}" for t,n in zip(names,x) if n) or "1"
        out.append("\t".join([term]+list(map(str,x))+list(map(str,v))))
    return "\n".join(out)+"\n"

if __name__=="__main__":
    t=table()
    if sys.argv[1:]==["--stdout"]:
        sys.stdout.write(t)
    elif sys.argv[1:]:
        raise SystemExit("Usage: python3 export_forms.py [--stdout]")
    else:
        if read("Polynomials.tsv")!=t:
            raise SystemExit("Polynomials.tsv differs from the exported coefficients")
        print("OK 8 columns D0 D1 D2 D3 D4 D7 D8 D9, 62 head monomials, 1082 correction monomials")

