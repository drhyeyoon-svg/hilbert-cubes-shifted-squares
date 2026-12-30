# Verification record · eight-polynomial edition

This is the submitting side's record. For an independent review, start with the statement, the source and a clean installation. The supplied text files are evidence of a run. Lean does not read them as proof inputs.

## Clean build

The local build ran from 2026-12-30T18:11:00+09:00 through 2026-12-30T18:29:40+09:00, about 18 min 40 s by the host clock. The toolchain was Lean 4.33.1 on x86-64 Linux, commit 819816b2e0a3bf405af45ae5c7af2491d8f5bee6. All 275 project modules passed with warnings treated as errors.

1. StageOne.log records the first invocation, with StageOne alone and an empty project object directory.
2. Build.log records the other 274 compiler invocations in completion order with selected inspection output. Each process used the same new output directory as its sole project import path and the flags `-j1 -s131072 -DwarningAsError=true`. The scheduler allowed up to eight processes and up to three SCol modules at once. The build used a two-phase local scheduler. The two published drivers reproduce the checks with their own scheduling.
3. Built.sha256 contains each compiled source digest in build completion order. All 275 were compared with the distributed files. From the lean directory, run `sha256sum -c ../evidence/Built.sha256`. The project import closure is the full set of 275 sources.
4. The final importer printed the principal axiom reports. Each of the sixteen `EightMinors.checked` certificates, numbered 0 through 15, was reported to depend on no axioms.

## Supplemental checks

- DeclarationAudit.log comes from the review driver in `--objects` mode against the objects just built. It includes the separate specification, the equivalence of the cube predicates and verification of both restated targets. It covers 19,477 local declaration entries, of which 18,123 are theorem entries, including generated auxiliaries. The only axiom dependencies found were `propext`, `Classical.choice` and `Quot.sound`. No project axiom was admitted.
- The proof-body traversal from `TsangYip.exact_dimension` reached 18,894 local constants. The traversal from `CubeNatural.no_eight_squares` reached 18,860. Both reached all eight column bounds and all sixteen certificates, as well as the small-base exclusion.
- Replay.log records an extra replay of six modules using the same toolchain, with the new object directory on LEAN_PATH and one worker thread. The command was `leanchecker -v EightMinors CubeObstruction CubeAnalytic CubeForms CubeBridge CubeHeads`. This is an additional check by Lean's own kernel. The scope of this extra replay is six modules.
- Arithmetic.log gives commands and results for exact integer, coefficient and table checks. The two algorithms for the 576 determinants agreed. An independently implemented recurrence in Python checked 213,016 initial states. These arithmetic scripts have no role in the Lean import graph.
- The single-file TeX source was typeset from a clean directory. All 22 pages agreed with the packaged PDF in extracted text and raster rendering in the production environment.

The meaning of the published definition, mathematical exposition and historical priority remain matters for independent review.
