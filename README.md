# The maximum dimension of multiplicative Hilbert cubes in the shifted squares

**Hyeyoon Jang** · 30 December 2026 · Unrefereed preprint · v1.1.0

[Manuscript (PDF)](paper/Hilbert-Cubes-Eight-Preprint.pdf) · [LaTeX](paper/Hilbert-Cubes-Eight-Preprint.tex) · [Lean statement](lean/TsangYip.lean) · [Reproduction guide](REPRODUCE.md)

[GitHub release v1.1.0](https://github.com/drhyeyoon-svg/hilbert-cubes-shifted-squares/releases/tag/v1.1.0) · [Zenodo DOI for all versions](https://doi.org/10.5281/zenodo.25793071) · [Licenses](LICENSE.md)

## Result

Let $m$ be a positive integer and let $u_1,\ldots,u_d$ be distinct positive integers. Suppose that

$$
m\prod_{i\in I}u_i+1
$$

is a square for every subset $I$ of $\{1,\ldots,d\}$, including the empty set.

At most **two** generators exceed one. The definition preceding [Question 1.6 of Tsang and Yip](https://doi.org/10.1007/s40993-026-00709-2) permits 1 as a generator. The maximum dimension for $k=2$ and $n=1$ is **three**. Every presentation attaining this bound has 1 as a generator. Different subsets may give the same product.

The base 3 and generators 5 and 8 give the four values 3, 15, 24 and 120. Adding one gives the squares of 2, 4, 5 and 11. Adjoining the generator 1 preserves the vertex set.

## Changes in v1.1.0

The revised preprint clarifies the dimension convention, supplies intermediate estimates, and identifies the code and archive in Section 6.2. Section 1.1 uses the four-row determinant bound from [Appendix A of the author's work on OEIS A235334](https://doi.org/10.5281/zenodo.25747334) to exclude four generators greater than one. It also gives a separate comparison with Hughes's three-row estimate. The sharp bound excluding three generators greater than one is independent of both comparisons. All 275 Lean modules are unchanged from v1.0.0.

## What is included

The computer-assisted proof splits into nine possible bases below 100 and a region with $m\ge100$. The former uses a continued fraction argument. The latter uses eight auxiliary polynomials. The proof bounds them in absolute value by a number strictly below one and rules out their simultaneous vanishing by an integer computation with minors. The count of eight is sufficient. We do not claim it is minimal.

| Entry point | Purpose |
|---|---|
| [CubeThree.lean](lean/CubeThree.lean) | Eight square equations and the exact bound with generators greater than one |
| [TsangYip.lean](lean/TsangYip.lean) | The definition allowing 1, the bound and its attainment |
| [EightMinors.lean](lean/EightMinors.lean) | Sixteen sign patterns and normalized cofactor identities |
| [Polynomials.tsv](lean/Polynomials.tsv) | Monomials and coefficients of the eight auxiliary polynomials |
| [PaperIndex.tsv](checks/PaperIndex.tsv) | Matching declarations and line numbers in the TeX and Lean sources |
| [Reproduction guide](REPRODUCE.md) | Build instructions, axiom checks and arithmetic tests |

## Rebuild

Use Lean 4.33.1 and Python 3.9 or later. No Mathlib installation is needed. From the repository root, run

```sh
python3 -B checks/check_snapshot.py
python3 -B checks/review.py --rebuild --jobs 3
```

The first command checks file integrity. The second builds all 275 Lean modules, checks a separately expressed statement, inspects the axiom dependencies and follows the proofs to the sign certificates and the eight bounds. See [REPRODUCE.md](REPRODUCE.md) for the alternative driver, integer checks and paper build.

## Scope and provenance

The claim concerns the single pair $(k,n)=(2,1)$. The proof uses the subset-product structure of a cube. It gives no bound of two or three for arbitrary bipartite Diophantine tuples.

ChatGPT (OpenAI) assisted with the mathematical arguments, formalization, computation, writing and literature search. Claude (Anthropic) assisted with verification of the Lean formalization and review of the manuscript. This preprint has not been peer reviewed. Corrections and references to related results are welcome.
