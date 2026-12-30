#!/usr/bin/env python3
"""Compare the three numerical tables and the source index with this release.
The check reads UTF-8 TeX. It does not verify the prose or the rendered PDF.
"""
import csv
from pathlib import Path
import re
from check_small import TABLE
from check_trees import PAPER

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
source = ROOT / 'lean'
tex = (ROOT / 'paper' / 'Hilbert-Cubes-Eight-Preprint.tex').read_text(encoding='utf8')
labels = [0, 1, 2, 3, 4, 7, 8, 9]

def check(ok, reason):
    if not ok:
        raise ValueError(reason)

def tabular(fmt):
    body = tex.split(r'\begin{tabular}{'+fmt+'}')
    check(len(body)==2, fmt)
    return body[1].split(r'\end{tabular}')[0]

def numbers(fmt):
    for line in tabular(fmt).replace(r'\,','').splitlines():
        if re.match(r'^\s*\d+ *&',line):
            yield tuple(int(x.strip()) for x in line.rstrip('\\').split('&'))

def readtsv(path):
    with path.open(encoding='utf8') as f:
        return list(csv.reader(f,delimiter='\t'))

def main():
    expected = [(m, 4*m if m<15 else m, *row) for m,row in TABLE.items()]
    check(list(numbers('rrrrrr'))==expected,'small-base parameters')
    check(list(numbers('@{}rrrrrrr@{}'))==[(j,*PAPER[j]) for j in labels], 'large-base costs')
    rows = readtsv(source/'Polynomials.tsv')
    header = rows.pop(0)
    check(header[13:]==['D'+str(j) for j in labels], 'polynomial labels')
    expected = [[r[0].replace('*',''),*r[13:]] for r in rows if r[1]=='0']
    app = tabular('@{}lrrrrrrrr@{}')
    check(list(map(int,re.findall(r'P_(\d+)',app)))==labels,'appendix labels')
    found = [re.findall(r'\$([^$]+)\$',line) for line in app.splitlines() if line.startswith('$')]
    check(len(found)==62 and found==expected,'appendix coefficients')
    print('PASS: 9 small bases, 8 cost rows and 496 appendix coefficients match the reference data.')
    mod = readtsv(HERE/'Modules.tsv')[1:]
    check(len(mod)==275 and {r[0] for r in mod}=={f.name for f in source.glob('*.lean')},'modules')
    for file,lines,size,deps in mod:
        f = source/file
        body = f.read_text(encoding='utf8')
        check(len(body.splitlines())==int(lines) and f.stat().st_size==int(size),file)
        check(deps==', '.join(re.findall('^import (.*)$',body,re.M)),file)
    index = readtsv(HERE/'PaperIndex.tsv')[1:]
    check(len(index)==len(set(r[0] for r in index))==111,'paper index size')
    manuscript = tex.splitlines()
    for name,file,line,kind,refs in index:
        declaration = (source/file).read_text(encoding='utf8').splitlines()[int(line)-1]
        check(kind+' '+name.split('.')[-1] in declaration, name+' in Lean')
        for ref in refs.split(','):
            check(r'\lean{'+name+'}' in manuscript[int(ref)-1], name+' in TeX')
    print('PASS: 275 module entries and 111 named source references in the manuscript index.')

if __name__=='__main__':
    main()
