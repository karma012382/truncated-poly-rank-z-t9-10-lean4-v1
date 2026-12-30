# Integer formulas for truncated polynomial products of lengths 9 and 10

Kangsu Kim · KΛRMA Research · 2026-12-30 · v1.0.1 · MIT  
[ORCID 0009-0003-3133-8151](https://orcid.org/0009-0003-3133-8151) · [KARMA082@proton.me](mailto:KARMA082@proton.me)

[Read the paper](MANUSCRIPT.pdf) · [Markdown edition](MANUSCRIPT.md) · [Release notes](RELEASE_NOTES.md) · [Citation](CITATION.cff)

The two division-free formulas compute the first $n$ coefficients of an ordered polynomial product. They work for every abelian group with biadditive multiplication. The multiplication can be noncommutative and nonassociative, and it needs no unit.

| Length | Products | Integer table | Lean source | Export list |
|---:|---:|:---|:---|:---|
| 9 | 25 | [T09_r25.json](formulas/T09_r25.json) | [T09.lean](lean/T09.lean) | [28 roots](lean/T09.roots) |
| 10 | 30 | [T10_r30.json](formulas/T10_r30.json) | [T10.lean](lean/T10.lean) | [28 roots](lean/T10.roots) |

## Use a table

The field `dimension` is the length and `rank` counts the supplied products. It gives an upper bound. Every entry of `terms` is a triple of integer lists $U,V,W$ in ascending degree order. In each row $U=V$. Compute the two weighted input sums, multiply the left sum by the right sum in that order and add the product to each output with weight $W_k$. Use exact integers for all coefficients.

For example, row 1 at length 9 multiplies the two constant terms. Its vector $W=(1,0,-1,1,1,1,-1,1,1)$ subtracts this product at degrees 2 and 6 and adds it at degrees 0, 3, 4, 5, 7 and 8. Section 2 of the paper shows the cancellations.

## Check the integers

Run from this directory with Python 3.10 or newer. These scripts use only the standard library. With GNU coreutils, `sha256sum -c SHA256SUMS.txt` checks the complete distribution except the manifest itself.

```sh
python -I -B -X utf8 verify.py
python -I -B -X utf8 verify.py --force-fail
```

The first command must exit 0 with `FloatOps=0` and `BAD=0`. It compares 1,575 integer entries with the rows in the Lean files and checks all 1,729 tensor coordinates. The parser rejects repeated keys, noninteger tokens and Boolean coefficients. Twenty matrix examples and 60 noncommutative, nonassociative three-dimensional integer algebra examples (30 per length) verify that ordered products agree and reversed products differ. The second command changes one output weight in memory. It must report one residual and exit 1.

## Replay the proofs

Install Lean 4.37.1 (commit `6be762c4573d`) as pinned in [lean-toolchain](lean-toolchain). Note that `leanexport` and `nanoda_bin` are external tools not bundled with the standard Lean 4.37.1 distribution; the full replay script requires matching `leanchecker` plus compatible `leanexport` (verified with `lean4export` v3.1.0, format 3.1.0, [leanprover/lean4export](https://github.com/leanprover/lean4export)) and `nanoda_bin` with JSON configuration support (verified with `nanoda_lib` v0.4.31, [ammkrn/nanoda_lib](https://github.com/ammkrn/nanoda_lib)) in the Lean bin directory or on PATH. Each module imports only `Init`. To check one source using Lean alone run `lean -j1 lean/T09.lean`.

```sh
python -I -B -X utf8 check_lean.py
python -I -B -X utf8 check_lean.py --force-fail
```

The first run checks the export lists against the theorem declarations and printed axiom reports. It compares both `.olean` and `.ilean` files from two clean builds, replays each module with `leanchecker` and exports the listed roots with their dependencies. Nanoda checks this export with `permitted_axioms=[]` and a hard error on any other axiom. The empty axiom lists cover all 56 listed theorems. In each module, `tensor_identity_uvw` is the integer identity, the theorem ending in `_bilinear_formula_zalg` includes the count and the universal formula, and `_formula_cauchy` gives the convolution sum.

The second run alters one output weight in a temporary copy of each source while keeping symmetry intact, so that `coeff_ok` alone rejects each module. It must print two rejections and exit 1. A replay error returns 2. Append `--module T09` to either command to check a single module.

## Rebuild the paper

Copy [MANUSCRIPT.tex](MANUSCRIPT.tex) to a clean directory. Set `SOURCE_DATE_EPOCH=1798588800`, `FORCE_SOURCE_DATE=1` and `TZ=UTC`. Run `pdflatex -interaction=nonstopmode -halt-on-error MANUSCRIPT.tex` three times. Compare the second and third PDFs. Reproducing a byte digest also depends on the TeX distribution and fonts.

The [MIT license](LICENSE) applies to this release. The [citation file](CITATION.cff) includes the AI assistance disclosure.

## Contact

If you build on these results, please cite this release and let us know: https://thebenchmarque.com/karma-research#krForm
