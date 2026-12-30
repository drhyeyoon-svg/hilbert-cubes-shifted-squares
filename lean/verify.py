#!/usr/bin/env python3
"""Build the Lean sources from scratch in a new temporary directory."""
import argparse
import concurrent.futures as cf
import hashlib
import os
from pathlib import Path
import re
import subprocess
import tempfile
import time

ROOT = Path(__file__).resolve().parent
TARGET = "TsangYip"
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}
REQUIRED = {"TsangYip.exact_dimension", "TsangYip.three_requires_one",
            "TsangYip.three_attained", "TsangYip.sharp_bound", "CubeNatural.no_eight_squares", "CubeNatural.exact_dimension",
            "CubeNatural.noThree", "CubeNatural.standard_statement", "SmallCF.no_cube", "Cert.analytic", "CubeObstruction.modular_obstruction",
            "CubeObstruction.cube_obstruction", "EightMinors.obstruction"} | {
                f"EightMinors.checked{i}" for i in range(16)}

def check_output(text, final):
    seen = set()
    for name, axes in re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]", text):
        bad = set(a.strip() for a in axes.split(",") if a.strip()) - ALLOWED
        if bad:
            raise RuntimeError(f"{name} has additional axioms {bad}")
        seen.add(name)
    seen.update(re.findall(r"'([^']+)' does not depend on any axioms", text))
    if final and not REQUIRED <= seen:
        raise RuntimeError(f"Missing axiom reports {REQUIRED - seen}")

def graph(goal):
    deps = {}
    def visit(m):
        if m in deps:
            return
        if not re.fullmatch(r"[A-Za-z0-9_]+", m):
            raise ValueError(f"Unexpected module name {m}")
        src = (ROOT / (m + ".lean")).read_text(encoding="utf-8")
        rows = re.findall(r"^import[ \t]+(.+)$", src, re.M)
        deps[m] = {i for row in rows for i in row.split("--")[0].split()} - {"Std", "Init"}
        for i in sorted(deps[m]):
            visit(i)
    visit(goal)
    if goal == TARGET and set(deps) != {p.stem for p in ROOT.glob("*.lean")}:
        raise RuntimeError("Sources differ from the dependency closure")
    if goal == TARGET:
        cols = {n for n in deps if n.startswith("SCol")}
        if len(deps)!=275 or cols != {"SCol"+str(i) for i in [0,1,2,3,4,7,8,9]} or "EightMinors" not in deps:
            raise RuntimeError("Expected the standalone eight-polynomial proof")
    return deps

def build(lean, jobs, target, out):
    deps = graph(target)
    total = len(deps)
    env = os.environ.copy()
    env["LEAN_PATH"] = str(out)
    env.pop("LEAN_SRC_PATH", None)
    env.pop("LEAN_OPTS", None)
    def one(m):
        then = time.monotonic()
        cmd = [lean, "-j1", "-s131072", "-DwarningAsError=true",
               "-o", str(out / (m+".olean")), m+".lean"]
        proc = subprocess.run(cmd, env=env, cwd=ROOT, stdout=subprocess.PIPE,
                              stderr=subprocess.STDOUT, encoding="utf-8", errors="replace")
        if proc.returncode:
            raise RuntimeError(f"{m} failed with status {proc.returncode}\n{proc.stdout}")
        check_output(proc.stdout, m == TARGET)
        return time.monotonic() - then, proc.stdout
    done, active, todo = set(), {}, set(deps)
    # Start StageOne alone. Avoid duplicating its peak memory usage.
    with cf.ThreadPoolExecutor(max_workers=jobs) as pool:
        while todo or active:
            ready = sorted(m for m in todo if deps[m] <= done)
            if "StageOne" in ready:
                ready = ["StageOne"]
            elif "StageOne" in active.values():
                ready = []
            # Schedule three large columns at most. Interleave them with the
            # independent continued fraction blocks to limit peak memory.
            def priority(m):
                if m.startswith("SCol"):
                    return 1
                if m.startswith("CFM") and "B" in m:
                    return 2
                return 0
            ready.sort(key=priority)
            columns = sum(m.startswith("SCol") for m in active.values())
            for m in ready:
                if len(active) == jobs:
                    break
                if m.startswith("SCol"):
                    if columns >= 3:
                        continue
                    columns += 1
                todo.remove(m)
                active[pool.submit(one,m)] = m
            if not active:
                raise RuntimeError("Dependency cycle")
            for f in cf.wait(active, return_when=cf.FIRST_COMPLETED).done:
                m = active.pop(f)
                elapsed, result = f.result()
                done.add(m)
                print(f"[{len(done)}/{total}] {m} OK ({elapsed:.1f}s)", flush=True)
                if m == target:
                    print(result, end="", flush=True)
    print("PASS", target, total, "Lean modules", flush=True)

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--lean", default="lean", help="Lean 4.33.1 executable")
    parser.add_argument("--jobs", type=int, default=1)
    parser.add_argument("--target", default=TARGET, help="Default TsangYip checks all results")
    parser.add_argument("--dry-run", action="store_true", help="Check file hashes and dependencies only")
    args = parser.parse_args()
    if args.jobs < 1:
        parser.error("--jobs must be positive")
    for row in (ROOT/"SHA256SUMS").read_text(encoding="utf-8").splitlines():
        expected, path = row.split("  ",1)
        if hashlib.sha256((ROOT/path).read_bytes()).hexdigest() != expected:
            raise RuntimeError(f"Checksum mismatch {path}")
    deps = graph(args.target)
    print("Checksums OK. Modules in target", len(deps), flush=True)
    if args.dry_run:
        return
    lean = str(Path(args.lean).resolve()) if Path(args.lean).exists() else args.lean
    v = subprocess.check_output([lean,"--version"], cwd=ROOT, encoding="utf-8")
    print(v.strip(), flush=True)
    if not re.search(r"version 4\.33\.1[, )]", v):
        raise RuntimeError("Use Lean 4.33.1")
    with tempfile.TemporaryDirectory(prefix="cube-lean-") as td:
        build(lean, args.jobs, args.target, Path(td).resolve())

if __name__ == "__main__":
    main()

