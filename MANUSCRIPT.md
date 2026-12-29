# Integer formulas for truncated polynomial products of lengths 9 and 10

Kangsu Kim · KΛRMA Research · 2026-12-30 · v1.0.0 · MIT  
[ORCID 0009-0003-3133-8151](https://orcid.org/0009-0003-3133-8151) · [KARMA082@proton.me](mailto:KARMA082@proton.me)

**Abstract.** We give two symmetric division-free integer formulas for truncated polynomial multiplication. At lengths 9 and 10 they use 25 and 30 products, respectively. Compared with the cited integer bounds, each saves one product. Both counts match the best published characteristic-2 bounds. The formulas work on any abelian group with a biadditive product, without divisions in the ring. The tables come with an exact integer verifier and axiom-free proofs in Lean 4.37.1.

## 1. Two product counts

Let $A$ be an abelian group with a multiplication that is additive in each variable. Given $a,b\in A^n$, we want the first $n$ coefficients of their ordered convolution,

$$
c_k=\sum_{i=0}^{k} a_i b_{k-i},\qquad 0\le k\lt n.
$$

For an associative ring this is multiplication modulo $x^n$ with a central variable $x$. The definition also makes sense without a unit, commutativity or associativity of multiplication.

**Table 1. Upper bounds in ordered products**

| Length | Earlier integer | Characteristic 2 | Here over $\mathbb{Z}$ | Characteristic-2 sources |
| ---: | ---: | ---: | ---: | :--- |
| 9 | 26 [W] | 25 | **25** | [P], [S], [I] |
| 10 | 31 [C] | 30 | **30** | [P], [S], [I], [D] |

**Theorem.** For each length in Table 1 the corresponding file in `formulas/` computes every $c_k$ with the indicated number of products in $A$. Each row uses the same integer weights on the left and right inputs. The weights apply in every characteristic.

Our counts measure division-free integer bilinear formulas: one multiplication of two input linear forms per row, with additions and multiplication by fixed integers counted separately and no divisions in the ring. By contrast, over $\mathbb{Q}$ (or any field with at least $2n-2$ elements) the $2n-1$ upper bounds (17 at length 9 and 19 at length 10) of Winograd [Wi] and Fiduccia and Zalcstein [FZ], formalized in Lean 4 by Stapleton [St], require division. Table 1 records upper bounds.

**Example.** At length 9, direct expansion uses $1+2+\cdots+9=45$ products. The table uses 25. Each of these products can contribute to several outputs. Section 2 shows how the unwanted terms cancel over the integers.

## 2. Reading and proving a formula

Each file lists $r$ triples $(U_s,V_s,W_s)$ of integer vectors of length $n$. Rows are numbered from 1 and coordinates from 0. The inputs share the same weights, $U_s=V_s$. Compute each $P_s$ once and use it in every output that needs it.

$$
P_s=\Biggl(\sum_{i=0}^{n-1}U_{s,i}a_i\Biggr)\Biggl(\sum_{j=0}^{n-1}V_{s,j}b_j\Biggr),\qquad d_k=\sum_{s=1}^{r}W_{s,k}P_s.
$$

### The integer identity

**Proof.** Fix $0\le i,j,k\lt n$. The tables satisfy the following finite set of identities. Section 3 gives two ways to verify every entry.

$$
C_{ijk}=\sum_{s=1}^{r} W_{s,k}U_{s,i}V_{s,j}=[i+j=k].
$$

The brackets equal 1 when the condition holds and 0 otherwise. Biadditivity gives $(u a_i)(v b_j)=(uv)(a_i b_j)$ for every pair of integers $u,v$, including negative ones. Distributing the products in $d_k$ and collecting terms in the additive group gives

$$
d_k=\sum_{i,j=0}^{n-1} C_{ijk}(a_i b_j)=\sum_{i=0}^{k}a_i b_{k-i}=c_k.
$$

Conversely, take $A=\mathbb{Z}$ and give each input just one nonzero entry, a 1 at $i$ and $j$ respectively. The output at $k$ recovers $C_{ijk}$. Thus the integer test is equivalent to the formula holding for every such $A$. This proves the theorem.

### Three entries at length 9

In `T09_r25.json` the first product is $a_0b_0$. Its output vector is $(1,0,-1,1,1,1,-1,1,1)$. The negative contribution at degree 2 must cancel, while $a_0b_2$ must survive. The last line below checks a product beyond the truncation point.

**Table 2. Nonzero contributions in file order**

| $(i,j,k)$ | Signed contributions | Sum | Reason |
| :--- | :--- | ---: | :--- |
| $(0,0,2)$ | $-1+1+1-1-2+2$ | 0 | $0+0\ne 2$ |
| $(0,2,2)$ | $1-1+1-2+2$ | 1 | $0+2=2$ |
| $(5,4,8)$ | $1-1$ | 0 | $5+4\ge 9$ |

### Why factor order matters

On $\mathbb{Z}^2$ set $(x,y)(s,t)=(ys,xs)$. For $e=(1,0)$ and $f=(0,1)$ we have $ee=f$, $fe=e$ and $ef=0$. Thus $(ee)e\ne e(ee)$. Constant inputs $f,e$ give $e$ at degree zero. Reversing the two factors in every row gives zero, even though $U_s=V_s$.

## 3. Checking the certificates

The JSON files are complete formulas. Each Lean file also contains its own literal row list. The two checks below meet at those lists. Run the commands from the directory containing `lean-toolchain`.

**Table 3. Coverage of the two certificates**

| File | Rows | Max $\lvert U\rvert$ | Max $\lvert W\rvert$ | Cells | Roots |
| :--- | ---: | ---: | ---: | ---: | ---: |
| `T09_r25.json` | 25 | 1 | 2 | 729 | 28 |
| `T10_r30.json` | 30 | 1 | 2 | 1,000 | 28 |

The maxima are the largest absolute entries. A cell is an integer equality for one ordered triple $(i,j,k)$. A root is a named theorem selected for export in a `.roots` file.

### Independent integer check

With Python 3.10 or later, the standard library suffices. The verifier checks the shape, symmetry and exact agreement of all 1,575 signed entries with the Lean lists. It fixes $i,j$, accumulates the whole output vector and compares all 1,729 cells, including every required zero.

```sh
python -I -B -X utf8 verify.py
python -I -B -X utf8 verify.py --force-fail
```

The first run reports `FloatOps=0` and `BAD=0`. The second adds 1 to the first output weight at length 9 in memory. Only $C_{000}$ changes. It reports `BAD=1` and exits with status 1. Twenty matrix examples and 60 noncommutative, nonassociative three-dimensional integer algebra examples (30 per length) also check factor order. The exhaustive cell test proves the integer identities.

### Lean 4.37.1 and independent replay

Each module imports only `Init`. Its `ZAlg` structure records the additive laws, the integer action and biadditivity. The theorem `tensor_identity_uvw` establishes the coordinate identity by direct kernel evaluation of the full grid.

For instance, `T09.t09_bilinear_formula_zalg` proves the row count and the ordered identity for all inputs. The theorem `T09.t09_formula_cauchy` gives the sum from Section 1. The length-10 module `T10` follows the same naming convention.

```sh
python -I -B -X utf8 check_lean.py
python -I -B -X utf8 check_lean.py --force-fail
```

The first command builds each source twice in clean directories, compares both outputs, runs `leanchecker` and sends the named roots through `leanexport` to `nanoda_bin` with no permitted axioms. All 56 roots have empty axiom lists. Note that `leanexport` and `nanoda_bin` are external tools not bundled with the standard Lean 4.37.1 release (commit `6be762c4573d`); replay was tested with `lean4export` v3.1.0 ([leanprover/lean4export](https://github.com/leanprover/lean4export)) and `nanoda_bin` from `nanoda_lib` v0.4.31 ([ammkrn/nanoda_lib](https://github.com/ammkrn/nanoda_lib)). The second command alters one output weight per module while preserving symmetry so that `coeff_ok` alone rejects both modules, and exits with status 1.

## 4. Comparison with public formulas

### Integer benchmarks

Wang [W, Table 6] cites Cenk and Özbudak [C] (as reference [13] in v11) for the ring-general bounds 27 and 31 at lengths 9 and 10. The footnote to that table gives an explicit 26-product integer formula at length 9, first appearing in v9 (3 July 2026) and retained in v11 (29 August 2026). Our integer comparisons therefore use 26 and 31. Our counts are for division-free integer bilinear formulas, distinct from the $2n-1$ division-allowed bounds (17 and 19) over fields with at least $2n-2$ elements [Wi], [FZ], [St]. The 25-product table answers the [length-9 question](https://github.com/wcgbg/tensor-rank-lower-bound/issues/2#issuecomment-7971297014) in [I] by exhibiting the integer formula.

### Characteristic-2 benchmarks, lower bounds and attribution

Pokhriyal [P, Section II.B] reports a 2 December 2026 timestamp for counts of 25 and 30 at lengths 9 and 10; the Lean certificates of [P] hold over every ring of characteristic 2, including noncommutative ones. Scientist42 [S] posted 25 and 30 at lengths 9 and 10 on 3 December. The thread [I] opened with 30 at length 10, and SLIME (`viftode4`) posted the [25-product binary table](https://github.com/wcgbg/tensor-rank-lower-bound/issues/2#issuecomment-7565629639) on 9 December. Our earlier release [D] provides the explicit $\mathbb{F}_2$ witness `f2_T10_R30` with 30 products at length 10.

SLIME's 2-adic lift at length 9 stalled at $2^{36}$ (comments [7854602884](https://github.com/wcgbg/tensor-rank-lower-bound/issues/2#issuecomment-7854602884) and [7867068964](https://github.com/wcgbg/tensor-rank-lower-bound/issues/2#issuecomment-7867068964)). Reducing our length-9 table modulo 2 yields the 25 rows posted by SLIME (`viftode4`) verbatim, and reducing our length-10 table modulo 2 yields Table VII of [P] verbatim. By contrast, reading those binary tables directly as $0/1$ integer tables fails on 355 of 729 cells at length 9 and 214 of 1,000 cells at length 10.

Our earlier Lean 4 release [L] proves the $\mathbb{F}_2$ lower bounds 22 and 25 at lengths 9 and 10 (the length-9 lower bound of 22 is due to Scientist42 [S]; Wang [W] gave 21 and 24). Reducing any integer bilinear scheme modulo 2 yields a scheme over $\mathbb{F}_2$, so these $\mathbb{F}_2$ lower bounds hold over $\mathbb{Z}$ as well. Together with Table 1, the division-free integer bilinear complexity satisfies $22\le R_{\mathbb{Z}}(T_9)\le 25$ and $25\le R_{\mathbb{Z}}(T_{10})\le 30$.

### Why the integer check is necessary

A zero residual modulo 2 can hide an even error. For example, change the first output weight of row 1 at length 9 from $1$ to $-1$. The binary table is unchanged, but the coefficient of $a_0 b_0$ in the constant output becomes $-1$. The test in Section 2 detects the difference of two.

Table 1 records the best published characteristic-2 and integer bounds from the cited sources. The certificates establish upper bounds; determining the exact minimum number of products remains open.

### References

**[W]** C. Wang (2026). Automated Lower Bounds for Bilinear Complexity over Finite Fields. Table 6 and its footnote (citing [C] as [13] in v11; length-9 integer bound introduced in v9 on 3 July 2026 and retained in v11 on 29 August 2026). [arXiv 2603.07280v11](https://arxiv.org/abs/2603.07280v11)

**[C]** M. Cenk and F. Özbudak (2011). Multiplication of polynomials modulo $x^n$. Theoretical Computer Science 412, issue 29, 3451–3462. [doi.org/10.1016/j.tcs.2011.02.031](https://doi.org/10.1016/j.tcs.2011.02.031)

**[P]** P. Pokhriyal (2026). Fewer Multiplications for Truncated Binary Polynomial Products: New Bilinear Upper Bounds with Lean Certificates. Section II.B and Tables I and VII. [arXiv 2612.34217v1](https://arxiv.org/abs/2612.34217v1)

**[S]** Scientist42 (2026). Certified Bilinear Rank Bounds and Multiplication Schemes for Small Polynomial Products, Matrices, and Tensors over F2 and F3. [doi.org/10.5281/zenodo.24774918](https://doi.org/10.5281/zenodo.24774918)

**[I]** SLIME (viftode4), P. Pokhriyal and contributors (2026). New upper bounds over F2/F3 for truncated and cyclic products (current: F2 T10 <= 30, T11 <= 34). [GitHub issue 2](https://github.com/wcgbg/tensor-rank-lower-bound/issues/2)

**[L]** K. Kim (KΛRMA Research) (2026). Lower bounds 25, 28 and 31 for truncated binary polynomial multiplication of lengths 10, 11 and 12, with Lean 4 proofs (`truncated-poly-rank-f2-lower-lean4` v1.0.0, 29 December 2026, MIT). [github.com/karma012382/truncated-poly-rank-f2-lower-lean4](https://github.com/karma012382/truncated-poly-rank-f2-lower-lean4)

**[D]** K. Kim (KΛRMA Research) (2026). Explicit Bilinear Tensor Decompositions over $\mathbb{F}_2$ and $\mathbb{F}_3$ (`finite-field-tensor-decompositions-v1` v1.3.3; witness `f2_T10_R30`). [doi.org/10.5281/zenodo.25573159](https://doi.org/10.5281/zenodo.25573159)

**[Wi]** S. Winograd (1977). Some bilinear forms whose multiplicative complexity depends on the field of constants. Mathematical Systems Theory 10, 169–180. [doi.org/10.1007/BF01683270](https://doi.org/10.1007/BF01683270)

**[FZ]** C. M. Fiduccia and Y. Zalcstein (1977). Algebras having linear multiplicative complexities. Journal of the ACM 24(2), 311–331. [doi.org/10.1145/322003.322014](https://doi.org/10.1145/322003.322014)

**[St]** M. D. Stapleton (2026). Complete Winograd-Fiduccia-Zalcstein Bilinear Tensor Rank Dichotomy for $P_{m,n}$ and $F[X]/(X^d)$ Over Arbitrary Fields (Lean 4 formalization). [doi.org/10.5281/zenodo.24770430](https://doi.org/10.5281/zenodo.24770430)

### AI-Assistance Disclosure

Large language models (Claude Opus, Gemini, and GPT/Codex) were used in proof search, exact-integer verification, Lean 4 formalization, and drafting. KΛRMA Research directed the research, set the verification standards, reviewed all results, and takes full responsibility for the content.
