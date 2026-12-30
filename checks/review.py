#!/usr/bin/env python3
"""Alternative build and supplemental audits. Python 3.9+, Lean 4.33.1, no external packages.
With no flags, do a STATIC check only. --rebuild does not import verify.py.
--objects DIR runs the two supplemental audits on an existing build and is NOT a rebuild.
"""
import argparse
from collections import Counter
from hashlib import sha256
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
from tempfile import TemporaryDirectory
from concurrent.futures import ThreadPoolExecutor,wait,FIRST_COMPLETED

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
SRC = ROOT/'lean'
def check(ok,msg):
    if not ok: raise ValueError(msg)
def sources():
    files=sorted(SRC.glob('*.lean'))
    check(len(files)==275,'expected 275 .lean files')
    hashes={f.name:sha256(f.read_bytes()).hexdigest() for f in SRC.iterdir() if f.is_file() and f.name!='SHA256SUMS'}
    lines=(SRC/'SHA256SUMS').read_text().splitlines()
    check(sorted(lines)==sorted(h+'  '+k for k,h in hashes.items()),'source checksums or file list differ')
    imports={}
    counts=Counter()
    for f in files:
        # Only a lexical screen. All imports in this release are unqualified.
        txt=f.read_text(encoding='utf8')
        body=re.sub(r'/-.*?-/|--[^\n]*','',txt,flags=re.S)
        check(re.fullmatch(r'[a-zA-Z0-9_]+',f.stem),f)
        bad=re.search(r'\b(sorry|sorryAx|admit|axiom|native_decide|unsafe|implemented_by|extern|run_cmd|run_tac)\b|#eval|warningAsError',body)
        check(not bad, f'{f.name} review token {bad}')
        dep=set()
        for line in body.splitlines():
            if line.lstrip().startswith('import '):
                dep.update(line.split()[1:])
        imports[f.stem]=dep-{'Std','Init'}
        counts['kernel']+=body.count('decide +kernel')
        counts['macros']+=len(re.findall(r'(?m)^(?:local )?macro ',body))
    selected = {0,1,2,3,4,7,8,9}
    check({x for x in imports if x.startswith('SCol')} == {'SCol'+str(i) for i in selected},'wrong column set')
    check('EightMinors' in imports['CubeObstruction'],'missing minor argument')
    seen=set()
    waiting=['TsangYip']
    while waiting:
        a=waiting.pop()
        if a not in seen:
            seen.add(a)
            waiting.extend(imports[a])
    check(seen==imports.keys(),'extra or missing source')
    print('STATIC source hashes OK. TsangYip reaches',len(seen),'project modules.',flush=True)
    print('Lexical screen OK. Tactic macros:',counts['macros'],'decide +kernel occurrences:',counts['kernel'],flush=True)
    return imports
def runlean(lean,folder,paths,name,make=False):
    env={k:v for k,v in os.environ.items() if not k.startswith('LEAN_')}
    env['LEAN_PATH']=os.pathsep.join(str(x) for x in paths)
    cmd=[lean,'-j1','-s131072','-DwarningAsError=true']
    if make:cmd+=['-o',str(paths[0]/(name+'.olean'))]
    r=subprocess.run(cmd+[name+'.lean'],cwd=folder,env=env,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,encoding='utf8')
    if r.returncode:raise RuntimeError(name+'\n'+r.stdout)
    return r.stdout
def build(lean,graph,objects,jobs):
    done=set()
    pending=set(graph)
    active={}
    with ThreadPoolExecutor(max_workers=jobs) as workers:
        while pending or active:
            eligible={k for k in pending if graph[k]<=done}
            if 'StageOne' in eligible:eligible={'StageOne'}
            if 'StageOne' in active.values():eligible.clear()
            for name in sorted(eligible,key=lambda x:(x.startswith('CFM'),x)):
                if len(active)>=jobs:break
                if name.startswith('SCol') and sum(n.startswith('SCol') for n in active.values())>=2:continue
                pending.remove(name)
                active[workers.submit(runlean,lean,SRC,[objects],name,True)]=name
            check(active,'import cycle')
            for job in wait(active,return_when=FIRST_COMPLETED).done:
                name=active.pop(job)
                out=job.result()
                done.add(name)
                print(f'{len(done)} / {len(graph)} {name} OK',flush=True)
                if name=='TsangYip':print(out,flush=True)
    check(len(done)==275,'missing modules')
    print('BUILD completed from sources',flush=True)
def audit(lean,graph,objects,temp):
    check(objects.is_dir() and all((objects/(m+'.olean')).is_file() for m in graph),'missing objects')
    for name in ['Statement','Bridge','Axioms','Paths']:
        content=(HERE/(name+'.in')).read_text(encoding='utf8')
        content=content.replace('--MODULES--',','.join(json.dumps(m) for m in sorted(graph)))
        (temp/(name+'.lean')).write_text(content,encoding='utf8')
        # Elaborate Statement without any project module on its import path.
        paths=[temp] if name=='Statement' else [temp,objects]
        out=runlean(lean,temp,paths,name,True)
        print(name,'OK',flush=True)
        print(out,end='',flush=True)
        if name=='Bridge':
            for prefix in ['same','eight','maximum']:
                match=re.search(r"'Review275\."+prefix+r"' depends on axioms:\s*\[([^\]]+)\]",out)
                check(match and {s.strip() for s in match.group(1).split(',')}<={'propext','Classical.choice','Quot.sound'}, prefix)
        if name=='Paths':
            check(out.count('ROOT ')==2 and out.count('COLUMNS ')==2 and out.count('MINORS ')==2,'incomplete body trace')
        if name=='Axioms':
            check(sorted(re.findall('^MODULE (\\w+) ',out,re.M))==sorted(graph),'module inventory')
            check('TOTAL 275 ' in out,'missing audit totals')
    print('PASS: separate specification, declaration audit and eight-column proof paths',flush=True)
def main():
    parser=argparse.ArgumentParser(description=__doc__)
    action=parser.add_mutually_exclusive_group()
    action.add_argument('--rebuild',action='store_true')
    action.add_argument('--objects',type=Path)
    parser.add_argument('--lean',default='lean')
    parser.add_argument('--jobs',type=int,default=2)
    args=parser.parse_args()
    graph=sources()
    if not (args.rebuild or args.objects):
        print('Static checks only. Lean was not run.')
        return
    check(args.jobs>0,'jobs must be positive')
    lean=shutil.which(args.lean)
    check(lean is not None,'missing lean')
    # Keep the basename of a toolchain wrapper, e.g. elan's "lean" symlink.
    lean=os.path.abspath(lean)
    v=subprocess.check_output([lean,'--version'],cwd=SRC,encoding='utf8')
    print(v.strip(),flush=True)
    check('version 4.33.1,' in v,'wrong version')
    with TemporaryDirectory(prefix='review275-') as tmp:
        temp=Path(tmp).resolve()
        shutil.copyfile(SRC/'lean-toolchain',temp/'lean-toolchain')
        if args.rebuild:
            objects=temp/'objects'
            objects.mkdir()
            build(lean,graph,objects,args.jobs)
        else:
            print('SUPPLEMENTAL AUDIT ONLY: objects supplied, no rebuild in this step.',flush=True)
            objects=args.objects.resolve()
        audit(lean,graph,objects,temp)
if __name__=='__main__':
    main()
