# Truncated polynomial products of lengths 9 and 10

Kangsu Kim · KΛRMA Research · 2026-12-30 · v1.0.1 · MIT  
[ORCID 0009-0003-3133-8151](https://orcid.org/0009-0003-3133-8151) · [KARMA082@proton.me](mailto:KARMA082@proton.me)

We give two symmetric division-free integer formulas for truncated polynomial multiplication. At lengths 9 and 10 they use 25 and 30 products, respectively. Compared with the cited integer bounds, each saves one product. Both counts match the best published characteristic-2 bounds. The formulas work on any abelian group with a biadditive product, without divisions in the ring. The tables come with an exact integer verifier and axiom-free proofs in Lean 4.37.1.

## What the counts mean

The length-9 formula improves the 26-product integer bound of [Wang](https://arxiv.org/abs/2603.07280v11) (2026; introduced in v9). The length-10 formula improves the 31-product ring-general bound of [Cenk and Özbudak](https://doi.org/10.1016/j.tcs.2011.02.031). Both counts are division-free and match the best published characteristic-2 bounds, crediting [Pokhriyal](https://arxiv.org/abs/2612.34217v1), [Scientist42](https://doi.org/10.5281/zenodo.24774918), [SLIME](https://github.com/wcgbg/tensor-rank-lower-bound/issues/2) and our earlier binary witness release [finite-field-tensor-decompositions-v1](https://doi.org/10.5281/zenodo.25573159). Combined with our Lean 4 characteristic-2 lower bounds [truncated-poly-rank-f2-lower-lean4](https://github.com/karma012382/truncated-poly-rank-f2-lower-lean4) (length-9 bound of 22 due to Scientist42), the division-free integer counts are bracketed within 22–25 at length 9 and 25–30 at length 10. See the [paper](MANUSCRIPT.md) for details.

## Reproducibility

Start with the [verification instructions](README.md). The verifier checks all 1,729 integer equalities, 20 matrix examples, 60 noncommutative nonassociative three-dimensional integer algebra examples and exact agreement of all 1,575 entries with the two Lean sources. The lists of exported theorems contain 56 roots. The checks with `--force-fail` each return 1 on successful detection.

The [MIT license](LICENSE) covers the contents of this release. The [manifest](SHA256SUMS.txt) covers every other file. Attribution and the AI assistance disclosure appear in the [citation file](CITATION.cff).

## Archival record and checksums

- Concept DOI: [10.5281/zenodo.25767782](https://doi.org/10.5281/zenodo.25767782) (previous v1.0.0 DOI: [10.5281/zenodo.25767783](https://doi.org/10.5281/zenodo.25767783))
- `MANUSCRIPT.pdf` SHA-256: `32117a7c8dfa8af7a4bae1c53df1c30dbf7c5958557078494fe446ec95ea7102`
