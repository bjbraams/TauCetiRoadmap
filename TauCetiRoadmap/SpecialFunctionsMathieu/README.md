# Roadmap: Mathieu functions and Hill's equation

**Summary.** This roadmap builds the theory of Chapter 28 of the NIST *Digital Library of
Mathematical Functions* (DLMF; see [References](#references)) as a library: Hill's equation
`w″ + (λ + Q(x)) w = 0` with a periodic coefficient, Mathieu's equation

```text
w″ + (a − 2q cos 2z) w = 0                                              (DLMF 28.2.1)
```

and its modified form `w″ − (a − 2q cosh 2z) w = 0` (28.20.1). Neither Mathlib nor Tau Ceti has
any of it. Mathlib has the real-variable existence and uniqueness theorems for ODEs, Fourier
series on `AddCircle`, `Complex.besselJ`, and the spectral theorem for compact self-adjoint
operators in the form of Tau Ceti's `ContinuousLinearMap.exists_hilbertBasis_forall_hasEigenvector`.
Tau Ceti has global solutions of linear systems with continuous coefficients (`TauCeti.dysonSeries`),
a real Wronskian lemma, decay of Fourier coefficients of functions holomorphic in a strip, and
Rouché's theorem.

The roadmap covers:
- Hill's equation: the basic solutions, the monodromy matrix, Floquet's theorem, the
  discriminant, and in the real case the periodic and antiperiodic eigenvalues, their
  interlacing and the eigenfunction expansion;
- Mathieu's equation in the complex domain: the basic solutions `w_I`, `w_II` as entire functions
  of `(z, a, q)`, their symmetries, the characteristic exponent `ν`, the Floquet solutions and
  Ince's theorem;
- the characteristic values `a_n(q)`, `b_n(q)` and the periodic Mathieu functions `ce_n`, `se_n`
  for real `q`: existence, ordering, zeros, normalization, orthogonality, Fourier series, the
  expansions in powers of `q`, the continued fractions, the continuation to complex `q` and the
  sum rules;
- the second solutions `fe_n`, `ge_n`, the integral equations and the expansions in series of
  Mathieu functions;
- the Mathieu functions of noninteger order `λ_ν`, `me_ν`, `ce_ν`, `se_ν`, their Fourier series,
  small-`q` expansions, stability and expansions;
- the modified Mathieu functions `Ce`, `Se`, `Me`, `Fe`, `Ge`, `M^{(j)}_ν`, the radial functions
  `Mc^{(j)}_n`, `Ms^{(j)}_n` and `Ie_n`, `Io_n`, `Ke_n`, `Ko_n`: Wronskians, connection formulas,
  expansions in Bessel functions and in cross-products of Bessel functions, asymptotics for large
  `Re z`, and the integral representations of §28.28;
- the equations of Whittaker–Hill and Ince, the Ince polynomials and the paraboloidal wave
  functions.

**This roadmap is most of DLMF Chapter 28, not all of it.** The formula ranges are in the table
under [Scope and ownership](#scope-and-ownership). The rest of the chapter is listed in
[Beyond this roadmap](#beyond-this-roadmap-a-roadmap-for-a-roadmap-do-not-implement): the
graphics, the asymptotic expansions for large `q`, the constants in the large-`m` behaviour of the
Fourier coefficients, the asymptotics of Hill eigenvalues for large index, the radii of
convergence of the `q`-series, the relations at imaginary `h` (28.20.22–28.20.24), the addition
theorems of §28.27, and the applications, computation and tables of §§28.32–28.35.

The roadmap rests on Mathlib, Tau Ceti and two roadmaps:
[AsymptoticExpansions](../AsymptoticExpansions/README.md) for linear equations in the complex
domain, and [SpecialFunctionsBessel](../SpecialFunctionsBessel/README.md) for `Y_ν`, the Hankel
functions, `I_ν`, `K_ν` and their behaviour for large argument.

Suggested home: `TauCeti/Analysis/SpecialFunctions/Mathieu/` for the Mathieu functions and
`TauCeti/Analysis/ODE/Hill.lean` for Hill's equation.

## Scope and ownership

The roadmap is complete when Tau Ceti proves all of the following.

1. **Hill's equation** (DLMF §§28.29, 28.30(i)).
2. **Mathieu's equation in the complex domain** (DLMF §28.2(i)–(iv), §28.5(i) Ince's theorem,
   §28.17).
3. **Characteristic values and periodic Mathieu functions for real `q`** (DLMF §28.2(v)–(vi),
   the real zeros of §28.9).
4. **Fourier series, expansions in `q` and continuation in `q`** (DLMF §§28.4(i)–(vi), 28.6(i)–(ii)
   without Table 28.6.1 and 28.6.20, 28.7).
5. **Second solutions, integral equations and expansions** (DLMF §§28.5, 28.10, 28.11).
6. **Noninteger order** (DLMF §§28.12, 28.14, 28.15, 28.17, 28.19).
7. **Modified Mathieu functions** (DLMF §§28.20, 28.22–28.25, 28.28).
8. **Whittaker–Hill and Ince** (DLMF §28.31).

The table maps DLMF onto the layers.

| DLMF | Where |
|---|---|
| 28.1 | Conventions. |
| 28.2.1–28.2.20 | Layer 2. |
| 28.2.21–28.2.24, 28.2.26–28.2.39 | Layer 3. |
| 28.2.25 | Layer 4 (4.2), after the expansions in `q` that fix the signs. |
| 28.3, 28.13, 28.21 (graphics) | Beyond this roadmap. |
| 28.4.1–28.4.23 | Layer 4 (4.1–4.2). |
| 28.4.24–28.4.27 | The ratio `A_{2m}/A_{2m−2} = −q/(4m²)(1 + O(1/m))` and its analogues in 4.1; the constants are beyond this roadmap. |
| 28.5.1–28.5.9 | Layer 5 (5.1); Ince's theorem is 2.3. |
| 28.6.1–28.6.19, 28.6.21–28.6.26 | Layer 4 (4.2–4.3). |
| Table 28.6.1, 28.6.20 | Beyond this roadmap. |
| 28.7.1–28.7.4 and the text of §28.7 up to its last paragraph | Layer 4 (4.4). |
| The last paragraph of §28.7 (one complete analytic function, irreducibility) | Beyond this roadmap. |
| 28.8 | Beyond this roadmap. |
| 28.9 | The real zeros in 3.3; the large-`q` and imaginary zeros are beyond this roadmap. |
| 28.10.1–28.10.10 | Layer 5 (5.2). |
| 28.11.1–28.11.7 | Layer 5 (5.3), for real `q`. |
| 28.12.1–28.12.15 | Layer 6 (6.1–6.2). |
| 28.14.1–28.14.10, 28.15.1–28.15.3 | Layer 6 (6.3). |
| 28.16 | Beyond this roadmap. |
| 28.17 | Layer 2 (2.4) and 6.4. |
| 28.18 | Section heading only. |
| 28.19.1–28.19.4 | Layer 6 (6.4), for real `q`. |
| 28.20.1–28.20.21, 28.20.25 | Layer 7 (7.1–7.2); 28.20.17–28.20.20 as characterizations. |
| 28.20.22–28.20.24 | Beyond this roadmap. |
| 28.22.1–28.22.14 | Layer 7 (7.3). |
| 28.23.1–28.23.13, 28.24.1–28.24.13 | Layer 7 (7.4). |
| 28.25.1–28.25.5 | Layer 7 (7.5). |
| 28.26, 28.27 | Beyond this roadmap. |
| 28.28.1–28.28.49 | Layer 7 (7.6). |
| 28.29.1–28.29.18 | Layer 1 (1.1–1.3). |
| 28.29.19–28.29.22 | Beyond this roadmap. |
| 28.30.1–28.30.4 | Layer 1 (1.4). |
| 28.31.1–28.31.24 | Layer 8, without the closing paragraph on asymptotic behaviour. |
| 28.32–28.35 | Beyond this roadmap. |

**Auxiliary targets.** These are owned here because the chapter needs them and no roadmap
supplies them in this form:
- linear second-order equations on `ℝ` with complex-valued continuous coefficients: complex
  Wronskians and the variation formula for the discriminant (1.1, 1.3);
- holomorphic dependence on parameters of the entire solutions of a linear equation with entire
  coefficients, and joint analyticity in `(z, a, q)` (2.1);
- separated Sturm–Liouville problems on a compact interval with a continuous potential: real
  simple eigenvalues, their ordering and Sturm's oscillation count (3.1);
- the limit of finite continued fractions with complex entries for the tails of a three-term
  recurrence with a minimal solution (4.3);
- compactness of an integral operator with continuous kernel on `L²` of a compact interval (1.4);
- the Bessel functions continued along a logarithm of their argument, `𝒞_μ⟨L⟩` of
  [Conventions](#conventions), and their agreement with the principal values (7.4).

**This roadmap does not own:**
- *The ordinary-point theorem and the irregular singularity of rank one.* These are
  AsymptoticExpansions §10.2 and §10.4; this roadmap applies them (2.1, 7.2, 7.5).
- *Bessel functions.* `J_ν` is Mathlib's `Complex.besselJ`; `Y_ν`, `H^{(1,2)}_ν`, `I_ν`, `K_ν` and
  their large-argument behaviour are SpecialFunctionsBessel's. This roadmap consumes them in
  Layer 7 and in 5.2.
- *Self-adjoint realizations of Sturm–Liouville operators.* OperatorTheory/UnboundedOperators
  §4.8 owns the general Sturm–Liouville expression with endpoint classification and Weyl's
  alternative. This roadmap proves only what Hill's and Mathieu's equations need on compact
  intervals and the circle, by elementary means, and consumes nothing from there.
- *The Mathieu groups.* `M₁₁, …, M₂₄` (Rank24LatticeConstructions, CFSGBasicProperties) are
  unrelated to this roadmap despite the name.

## Conventions

- **Names.** Everything lives in the namespace `TauCeti`. Functions take their parameters first
  and their variable last, so that `mathieuCe n q` is the function `z ↦ ce_n(z, q)`:

```text
hillWI Q λ x, hillWII Q λ x          : (ℝ → ℝ) → ℂ → ℝ → ℂ       w_I, w_II of 28.29
hillDiscriminant Q λ                 : (ℝ → ℝ) → ℂ → ℂ           Δ(λ)       (28.29.15)
hillPeriodicEigenvalue Q n           : (ℝ → ℝ) → ℕ → ℝ           λ_n        (28.29.16)
hillAntiperiodicEigenvalue Q n       : (ℝ → ℝ) → ℕ → ℝ           μ_{n+1}    (28.29.17)
mathieuWI a q z, mathieuWII a q z    : ℂ → ℂ → ℂ → ℂ             w_I(z; a, q), w_II(z; a, q)
mathieuA n q, mathieuB n q           : ℕ → ℝ → ℝ                 a_n(q), b_n(q)
mathieuCe n q z, mathieuSe n q z     : ℕ → ℝ → ℂ → ℂ             ce_n(z, q), se_n(z, q)
mathieuFourierA n k q, mathieuFourierB n k q : ℕ → ℕ → ℝ → ℝ     A^n_k(q), B^n_k(q)
mathieuFe n q z, mathieuGe n q z     : ℕ → ℝ → ℂ → ℂ             fe_n, ge_n
mathieuFeC n q, mathieuGeS n q       : ℕ → ℝ → ℝ                 C_n(q), S_n(q)
mathieuLambda ν q                    : ℝ → ℝ → ℝ                 λ_ν(q)
mathieuMe ν q z                      : ℝ → ℝ → ℂ → ℂ             me_ν(z, q)
mathieuCeNu ν q z, mathieuSeNu ν q z : ℝ → ℝ → ℂ → ℂ             ce_ν, se_ν, ν ∉ ℤ
mathieuCoeff ν m q                   : ℝ → ℤ → ℝ → ℝ             c^ν_{2m}(q)
modifiedMathieuM j ν h z             : ℕ → ℝ → ℝ → ℂ → ℂ         M^{(j)}_ν(z, h), j = 1, …, 4
```

  and the derived names `modifiedMathieuCe`, `…Se`, `…Me`, `…Fe`, `…Ge`, `radialMathieuMc`,
  `radialMathieuMs`, `mathieuIe`, `mathieuIo`, `mathieuKe`, `mathieuKo`, `incePolynomialC`,
  `incePolynomialS`. Derivatives are Mathlib's `deriv`; no derivative functions are introduced.
- **The parameters.** `a`, `q` and `z` are complex in Layer 2. From Layer 3 on, the characteristic
  values and the eigenfunctions are functions of **real** `q`; the continuation to complex `q` is
  the content of 4.4. In Layer 7, `h > 0` and `q = h²` except where stated. DLMF's `ν̂` is the
  principal solution of 28.2.16 and is used only in statements.
- **The basic solutions.** `mathieuWI a q` is the unique entire `w` with
  `w″ + (a − 2q cos 2z) w = 0`, `w(0) = 1`, `w′(0) = 0`; `mathieuWII a q` the one with
  `w(0) = 0`, `w′(0) = 1` (28.2.5). In Lean either may be defined by choice from the existence and
  uniqueness theorem of 2.1, or as the sum of the Taylor series whose coefficients are fixed by the
  recursion; 2.1 proves the two agree.
- **The `m`-th smallest element.** For `S : Set ℝ`, `nthLeast S 0 = sInf S` and
  `nthLeast S (m + 1) = sInf (S ∩ Ioi (nthLeast S m))`. It is used only for sets that 3.1 and 1.3
  prove closed, discrete, bounded below and infinite, where it is the `m`-th element in increasing
  order, counted from `0`.
- **Characteristic values (Table 28.2.1, 28.2.21–28.2.22).** For real `q`:

```text
a_{2m}(q)   = nthLeast {a : ℝ | w_I′(π/2; a, q) = 0} m
a_{2m+1}(q) = nthLeast {a : ℝ | w_I(π/2; a, q) = 0} m
b_{2m+1}(q) = nthLeast {a : ℝ | w_II′(π/2; a, q) = 0} m
b_{2m+2}(q) = nthLeast {a : ℝ | w_II(π/2; a, q) = 0} m
```

  `mathieuB 0 q = 0`; no theorem concerns it.
- **Eigenfunctions and signs (28.2.30).** For real `q`,
  `ce_n(z, q) = ce_n(0, q) · w_I(z; a_n(q), q)` with `ce_n(0, q) = (π / ∫₀^{2π} w_I(x; a_n(q), q)² dx)^{1/2} > 0`,
  and `se_n(z, q) = se_n′(0, q) · w_II(z; b_n(q), q)` with
  `se_n′(0, q) = (π / ∫₀^{2π} w_II(x; b_n(q), q)² dx)^{1/2} > 0`; `se_0 = 0`. DLMF fixes the sign
  by continuity in `q` from 28.2.29. Since `ce_n(0, q)` and `se_n′(0, q)` never vanish (an even
  solution with `w(0) = 0` is `0`), the two conventions agree; 3.3 proves it.
- **Second solutions (28.5).** For real `q ≠ 0` put
  `t_n(q) = (−1)ⁿ w_II(π; a_n(q), q) / (π ce_n(0, q))`, nonzero by Ince's theorem,
  `f_n = w_II(·; a_n(q), q)/t_n − z ce_n`, and
  `C_n(q) = sign(t_n(q)) (π / ∫₀^{2π} f_n(x, q)² dx)^{1/2}`, `fe_n = C_n (z ce_n + f_n)`.
  Symmetrically `t′_n(q) = (−1)ⁿ w_I′(π; b_n(q), q) / (π se_n′(0, q))`,
  `g_n = w_I(·; b_n(q), q)/t′_n − z se_n`, `S_n = sign(t′_n) (π/∫₀^{2π} g_n²)^{1/2}`,
  `ge_n = S_n (z se_n + g_n)`. So `fe_n′(0, q) > 0` and `ge_n(0, q) > 0`. At `q = 0` the values are
  28.5.7: `fe_0 = z`, `fe_n = sin nz`, `ge_n = cos nz`, with `C_0(0) = √2`, `C_n(0) = S_n(0) = 0`
  (`n ≥ 1`) and `f_n(·, 0) = g_n(·, 0) = 0`: for `n = 0` the formula gives `f₀(·, 0) = 0`, and for
  `n ≥ 1`, where it would divide by `t_n(0) = 0`, `f_n` and `g_n` are defined to be `0` at `q = 0`.
  For `n ≥ 1` this is DLMF's sign rule ("`C_n f_n → sin nz`");
  for `n = 0` DLMF fixes no sign, and the roadmap takes `C_0 > 0`.
- **Noninteger order (28.12).** For real `ν ∉ ℤ` and real `q`, with `k = ⌊|ν|⌋`,
  `λ_ν(q) = nthLeast {a : ℝ | w_I(π; a, q) = cos πν} k`, and for `ν = m ∈ ℤ`, `λ_m = a_m` (`m ≥ 0`),
  `λ_m = b_{−m}` (`m < 0`) (28.12.3). With `a = λ_ν(q)`,

```text
me_ν(z, q) = me_ν(0, q) · (w_I(z; a, q) + i sin(πν)/w_II(π; a, q) · w_II(z; a, q)),
me_ν(0, q) = (π / ∫₀^π |w_I(x) + i sin(πν)/w_II(π) · w_II(x)|² dx)^{1/2} > 0,
```

  `ce_ν = ½(me_ν(z) + me_ν(−z))`, `se_ν = −½ i (me_ν(z) − me_ν(−z))` (28.12.12–13), and
  `me_n = √2 ce_n`, `me_{−n} = −√2 i se_n` (28.12.11). 6.1 proves `w_II(π; λ_ν(q), q) ≠ 0` and that
  this is the normalization 28.12.5 with DLMF's continuity sign.
- **Modified functions (28.20).** For real `ν` and `h > 0`, `M^{(3)}_ν(·, h)` is the unique solution
  of `w″ − (λ_ν(h²) − 2h² cosh 2z) w = 0` with `M^{(3)}_ν(x, h) / H^{(1)}_ν(2h cosh x) → 1` as
  `x → +∞` through reals, `M^{(4)}_ν` the one with `H^{(2)}_ν`, and
  `M^{(1)} = ½(M^{(3)} + M^{(4)})`, `M^{(2)} = (M^{(3)} − M^{(4)})/(2i)` (28.20.13–14). The radial
  functions are `Mc^{(j)}_n = M^{(j)}_n` and `Ms^{(j)}_n = (−1)ⁿ M^{(j)}_{−n}` (28.20.15–16).
  `Ie_n(·, h)`, `Io_n(·, h)` are the multiples of `Ce_n(·, −h²)`, `Se_n(·, −h²)` with
  `Ie_n(x, h)/I_n(2h cosh x) → 1`, and `Ke_n(·, h)`, `Ko_n(·, h)` the solutions of
  `w″ − (a + 2h² cosh 2z) w = 0` (with `a = a_n(−h²)`, resp. `b_n(−h²)`) with
  `Ke_n(x, h)/K_n(2h cosh x) → 1`, as `x → +∞`. These are the normalizations that DLMF's
  definitions 28.20.17–28.20.20 imply (see 7.1).
- **Continued fractions.** `K(b₀; a_k/b_k)_{k≥1}` denotes `lim_{N→∞}` of the finite fraction
  `a₁/(b₁ + a₂/(b₂ + ⋯ + a_N/b_N))`, written out as a `Finset`-recursion; Mathlib's
  `GenContFract` carries the algebra of convergents but no analytic convergence theory. Division
  is Lean's, with `x/0 = 0`, so every statement about a finite fraction carries the hypothesis that
  its partial denominators are nonzero (4.3).
- **Branches.** Powers, square roots and logarithms are principal. `J₀(2√X)` means the entire
  function `∑ (−X)^k/(k!)²` of `X`, so 28.10.9 needs no branch.
- **Continued Bessel evaluations.** The expansions of §§28.23–28.24 hold on regions where the
  argument `h e^{±z}`, `2h cosh z` or `2h sinh z` winds around `0`, and there the Bessel factors are
  continued along `z`, not evaluated on the principal branch. For `L ∈ ℂ` (a logarithm of the
  argument) put
  `J_μ⟨L⟩ = ∑_{k≥0} (−1)^k e^{(μ+2k)L} / (2^{μ+2k} k! Γ(μ + k + 1))`, entire in `(μ, L)`;
  `Y_μ⟨L⟩`, `H^{(1,2)}_μ⟨L⟩` from `J_{±μ}⟨L⟩` by 10.2.3 and 10.4.3 for `μ ∉ ℤ` and by continuity in
  `μ` at the integers; `I_μ⟨L⟩`, `K_μ⟨L⟩` likewise from 10.25.2 and 10.27.4. Then
  `𝒞_μ⟨L⟩ = 𝒞_μ(e^L)` whenever `|Im L| < π`, and `𝒞_μ⟨L⟩` is entire in `L` (for `Y`, `H`, `K`:
  holomorphic in `L` for each `μ`). Write `𝒞_μ(h e^{±z})` for `𝒞_μ⟨log h ± z⟩`, and for
  `Re z > 0`, `𝒞_μ(2h cosh z)` for `𝒞_μ⟨log h + z + log(1 + e^{−2z})⟩` and `𝒞_μ(2h sinh z)` for
  `𝒞_μ⟨log h + z + log(1 − e^{−2z})⟩` (since `2h cosh z = h e^z (1 + e^{−2z})`), the logarithms
  principal since `|e^{−2z}| < 1`. At integer
  order `J_n⟨L⟩ = J_n(e^L)` and `I_n⟨L⟩ = I_n(e^L)` for all `L`, so the distinction matters only
  for `Y`, `H`, `K` and for noninteger order. lean-DLMF's `besselJExp`, `besselYExp`,
  `mathieuCylExp` (`Modified/Basic/Functions.lean`) are this construction.

- **Corrections to DLMF.** Several printed statements are false, and the roadmap states corrected
  forms; each is checked numerically in the Examples of its layer:
  - §28.20(iii): the solutions of 28.20.2 are asymptotic to `ζ^{−1/2} e^{±2ihζ}`, not `ζ^{1/2}` (7.2);
  - 28.5.6: `C_{2m+1}(−q) = −S_{2m+1}(q)` (5.1);
  - 28.5.5 at `n = 0`, `q = 0`: impossible, and `fe₀(·, q) ↛ fe₀(·, 0)` (5.1);
  - 28.6.16 at `n = 0`: the right side needs a factor `2` (4.3);
  - 28.23.2–28.23.5 with `j = 1`, `ν ∉ ℤ`: valid only where `|cosh z| > 1` (resp. `|sinh z| > 1`);
    checked for 28.23.2, the others following by the same term estimate (7.4);
  - 28.28.11: the factor is `e^{iνπ/2}`, not `e^{iνπ}` (7.6);
  - 28.28.16: the overall sign, and the lower sign belongs to `−π ≤ y ≤ 0` (7.6).

## Exact supplier contracts

### From [AsymptoticExpansions](../AsymptoticExpansions/README.md)

- **Ordinary points**
  ([§10.2](../AsymptoticExpansions/README.md#102-ordinary-points)): for coefficients holomorphic on
  a disc, the initial-value problem has a unique solution holomorphic on the disc, with Taylor
  coefficients given by the recursion. 2.1 applies it on every disc to get entire solutions, and
  7.1 to the modified equation.
- **Irregular singularity of rank one**
  ([§10.4](../AsymptoticExpansions/README.md#104-irregular-singularity-of-rank-one-at-infinity)):
  existence and uniqueness of the solutions with prescribed exponential behaviour. 7.2 applies it
  to the algebraic form 28.20.2 at `ζ = ∞`, where `λ₁,₂ = ±2ih` and `μ₁ = μ₂ = −½`; 7.5 reads off
  28.25.1–28.25.3.

### From [SpecialFunctionsBessel](../SpecialFunctionsBessel/README.md)

- `Complex.besselY`, `Complex.hankelH1`, `Complex.hankelH2`, `Complex.besselI`,
  `Complex.besselK` with the definitions of its Conventions, their equations, recurrences and
  Wronskians (its Layer 1), used in 7.1–7.6 and 5.2.
- The Hankel expansions and the large-argument expansion of `K_ν` (its §5.1) and the
  large-argument forms of `J`, `Y`, `I` (its §5.2), used for the normalizations of 7.1 (`K` for
  `Ke_n`, `Ko_n`) and for 7.5.
- Holomorphy in the order and the continuation formulas 10.11 (its §§1.2, 1.5), used to show
  that the continued evaluations `𝒞_μ⟨L⟩` of [Conventions](#conventions) agree with the principal
  values on `|Im L| < π` and to read off their values on the other sheets.
- The Jacobi–Anger expansions and Graf's addition theorem (its §2.3–2.4), used for 7.4 and 7.6.

Suggested.lean declares local copies of the definitions it needs, per the gate on cross-roadmap
imports.

### From Tau Ceti

- `TauCeti.dysonSeries`, `TauCeti.dysonSeriesLeft`, `TauCeti.hasDerivAt_dysonSeriesLeft`
  (`TauCeti/Analysis/ODE/DysonSeries.lean`): global solutions on `ℝ` of `Γ′ = p Γ` for continuous
  `p` with values in a real Banach algebra. 1.1 takes `p(x) = [[0, 1], [−(λ + Q(x)), 0]]` in
  `Matrix (Fin 2) (Fin 2) ℂ`.
- `TauCeti.wronskian_eq_of_hasDerivAt` (`TauCeti/Analysis/ODE/Wronskian.lean`), the real-valued
  constancy of the Wronskian; 1.1 proves the complex-valued version beside it.
- `TauCeti.norm_fourierCoeff_le_of_differentiableOn_strip` (`TauCeti/Analysis/Fourier/Decay.lean`)
  and the uniqueness theorems of `TauCeti/Analysis/Fourier/Uniqueness.lean`: Fourier coefficients
  of a function holomorphic and bounded on a strip decay exponentially; a function with vanishing
  Fourier coefficients vanishes almost everywhere. Used in 2.3, 4.1, 5.3, 6.3.
- `ContinuousLinearMap.exists_hilbertBasis_forall_hasEigenvector`
  (`TauCeti/Analysis/InnerProductSpace/Spectrum.lean`): a compact symmetric operator has a Hilbert
  basis of eigenvectors. Used in 1.4.
- `AnalyticAt.exists_analyticAt_eventually_eq_zero_iff` (`TauCeti/Analysis/Analytic/Inverse.lean`),
  the analytic implicit root theorem, and `TauCeti.rouche`
  (`TauCeti/Analysis/Complex/Conformal/Rouche.lean`). Used in 3.2, 4.2 and 4.4.
- `TauCeti.Polynomial.exists_analyticOnNhd_prod_X_sub_C_powerSubstitution_ball`
  (`TauCeti/Analysis/Polynomial/Puiseux/Monic.lean`): a monic degree-`d` family, analytic and
  separable off a hyperplane, splits into analytic linear factors after the substitution `t ↦ tⁿ`
  for any nonzero multiple `n` of `d!`. Used for the Puiseux expansions in 4.4.

### From Mathlib

- `ODE_solution_unique`, `ODE_solution_unique_of_mem_Icc`, `gronwallBound` and
  `norm_le_gronwallBound_of_norm_deriv_right_le`, for uniqueness and the estimates in 1.1–1.3.
- `HasFPowerSeriesOnBall`, Cauchy's estimates, `AnalyticOnNhd`,
  `TendstoLocallyUniformlyOn.differentiableOn`, for 2.1.
- `fourierCoeff`, `fourierBasis`, `hasSum_fourier_series_of_summable`, `tsum_sq_fourierCoeff`,
  for 1.4, 4.1, 5.3.
- `IsCompactOperator`, `LinearMap.IsSymmetric`, `MeasureTheory.Lp`, for 1.4.
- `Complex.besselJ` and `Complex.besselJ_neg_int`, for 5.2, 7.4 and 7.6.
- `intervalIntegral` and its change-of-variables lemmas, `Real.cos`, `Complex.cosh`, throughout.

## How to read the build

Layer 1 is the real-variable Floquet and spectral theory of Hill's equation, with a continuous
real periodic coefficient. Layer 2 is Mathieu's equation in the complex domain, entire in all
three variables; restricted to real `x` and real `(a, q)` it is Hill's equation with
`Q(x) = −2q cos 2x`, and Layer 3 uses Layer 1 there. Layer 3 defines `a_n`, `b_n`, `ce_n`, `se_n`
for real `q` through the four separated problems on `[0, π/2]`. Layer 4 turns to the Fourier
coefficients, the dependence on `q` near `0` and the continuation to complex `q`. Layers 5 and 6
complete the integer-order and noninteger-order theories. Layer 7 is the modified equation and
consumes SpecialFunctionsBessel; Layer 8 the three-term Hill equations of Whittaker–Hill and Ince.

The harder material is in 1.3 (the interlacing theorem), 4.4 (the exceptional values and the sum
rules), 7.4 (the cross-product expansions) and 7.6 (the integrals of products).

## Layer 1: Hill's equation

Throughout, `Q : ℝ → ℝ` is continuous with `Q(x + π) = Q(x)`. DLMF 28.29.3 normalizes
`∫₀^π Q = 0` and asks `π` to be the least period; no theorem below needs either, and they are not
hypotheses.

### 1.1 Basic solutions

DLMF 28.29.1, 28.29.4–28.29.5. For every `λ ∈ ℂ` there are unique `C²` functions
`hillWI Q λ`, `hillWII Q λ : ℝ → ℂ` solving `w″ + (λ + Q(x)) w = 0` with initial values `(1, 0)`
and `(0, 1)` at `0`. Prove:
- every solution is `w(0) w_I + w′(0) w_II`;
- the complex Wronskian `w_I w_II′ − w_I′ w_II` is `1`;
- `w_I(x + π) = w_I(π) w_I(x) + w_I′(π) w_II(x)` and the same for `w_II` (28.29.4–5);
- for fixed `x`, `λ ↦ w_I(x, λ)`, `w_II(x, λ)` and their `x`-derivatives are entire, with
  `|w(x, λ)| ≤ C e^{|x| |Im √λ|}` uniformly for `|x| ≤ X` and `|λ| ≥ 1`;
- for real `λ` they are real.

The proof takes the `2 × 2` matrix solution `TauCeti.dysonSeriesLeft p` of `Γ′ = p Γ`; its Dyson
terms are polynomials in `λ` bounded on compacts, so the sum is entire in `λ`.

*Needs:* Tau Ceti `dysonSeriesLeft`, `wronskian_eq_of_hasDerivAt`; Mathlib `ODE_solution_unique`.

### 1.2 Floquet theory

DLMF 28.29.6–28.29.14. Let `M(λ)` be the monodromy matrix 28.29.8 and
`Δ(λ) = w_I(π, λ) + w_II′(π, λ)` (`hillDiscriminant`, 28.29.15). Prove:
- `det M = 1`, so the eigenvalues of `M` are the roots of `μ² − Δ μ + 1`;
- for `ν ∈ ℂ` there is a nontrivial solution with `w(x + π) = e^{iπν} w(x)` iff
  `2 cos πν = Δ(λ)` (28.29.7–28.29.9); such a Floquet solution is `e^{iνx} P(x)` with `P`
  `π`-periodic (28.29.10);
- if `ν ∉ ℤ`, the Floquet solutions for `ν` and `−ν` form a fundamental pair;
- if `ν ∈ {0, 1}`, there is a nontrivial solution `P` of period `π` (`ν = 0`) or `2π` (`ν = 1`); every
  solution `w` independent of `P` has `w(x + π) = (−1)^ν w(x) + c P(x)`, and `c = 0` iff
  `M = (−1)^ν I` (28.29.11–28.29.12);
- if some solution has least period `nπ` with `n ≥ 3`, every solution has period `nπ`;
- `w(x + π) + w(x − π) = Δ w(x)` for every solution (28.29.13), and a nontrivial solution is a
  Floquet solution for `ν` or `w(x + π) − e^{iνπ} w(x)` is one for `−ν`;
- if `Q` is even, `w_I` is even, `w_II` is odd, `w_I(π) = w_II′(π)` so `cos πν = w_I(π, λ)`
  (28.29.14), and the analogues of 28.2.10–28.2.13 hold:
  `w_I(π) − 1 = 2 w_I′(π/2) w_II(π/2)`, `w_I(π) + 1 = 2 w_I(π/2) w_II′(π/2)`,
  `w_I′(π) = 2 w_I(π/2) w_I′(π/2)`, `w_II(π) = 2 w_II(π/2) w_II′(π/2)`; the `π`-periodic
  (antiperiodic) solutions are then spanned by those of `w_I`, `w_II` that are.

*Needs:* 1.1.

### 1.3 The discriminant and the eigenvalues in the real case

DLMF 28.29.15–28.29.18. Prove:
- **growth**: `Δ` is entire, and `|Δ(λ) − 2 cos π√λ| ≤ C e^{π|Im √λ|}/|√λ|` for `|λ| ≥ 1`, with
  `C` depending on `∫₀^π |Q|`; consequently `Δ` has order exactly `½`;
- **the variation formula**: `Δ′(λ) = −∫₀^π (w_II(π) w_I(x)² + (w_II′(π) − w_I(π)) w_I(x) w_II(x) − w_I′(π) w_II(x)²) dx`;
- **monotonicity on the bands**: for real `λ` with `|Δ(λ)| < 2`, `Δ′(λ) ≠ 0`; at a real `λ` with
  `Δ(λ) = ±2` and `Δ′(λ) = 0`, `±Δ″(λ) < 0`; `Δ(λ) → +∞` as `λ → −∞`;
- **the eigenvalues**: all roots of `Δ − 2` and `Δ + 2` are real and at most double; a root is double
  iff all solutions are periodic (antiperiodic). With roots counted with multiplicity,
  `hillPeriodicEigenvalue Q n` is the `n`-th root of `Δ − 2` and
  `hillAntiperiodicEigenvalue Q n` the `n`-th root of `Δ + 2`, counted from `0` (DLMF's
  `λ_n` and `μ_{n+1}`); (28.29.1) has a solution of period `π` iff `λ = λ_n` for some `n`, and of
  antiperiod `π` iff `λ = μ_n`; `λ_n, μ_n → ∞`;
- **interlacing** (28.29.18): `λ₀ < μ₁ ≤ μ₂ < λ₁ ≤ λ₂ < μ₃ ≤ μ₄ < λ₃ ≤ λ₄ < ⋯`.

The variation formula comes from differentiating the equation in `λ` and the Wronskian identity
(Eastham (1973), Theorem 2.3.1); the sign of `Δ″` at a critical point on `|Δ| = 2` follows from the
same quadratic form being definite. The counting comes from the growth estimate, by comparing with
`2 cos π√λ` on large circles (Rouché).

*Needs:* 1.1–1.2; Tau Ceti `rouche`.

### 1.4 Eigenfunction expansion

DLMF 28.30.1–28.30.4. Let `λ̂₀ ≤ λ̂₁ ≤ ⋯` be the merged sequence of the `λ_n` and `μ_n`, and
`w_m` real `2π`-periodic solutions with `w_m″ + (λ̂_m + Q) w_m = 0` and
`(1/2π) ∫₀^{2π} w_m w_n = δ_{mn}`. Prove:
- such a family exists, and the `w_m` form a Hilbert basis of `L²(0, 2π)` with the measure
  `dx/2π`;
- every `2π`-periodic `f : ℝ → ℂ` with `f`, `f′` absolutely continuous on `[0, 2π]` and
  `f″ ∈ L²(0, 2π)` satisfies `f = ∑ f_m w_m` with `f_m = (1/2π) ∫₀^{2π} f w_m`, the series
  converging absolutely and uniformly.

Prove first that an integral operator on `L²(a, b)` with continuous kernel is compact (uniform
approximation of the kernel by finite sums of products). For `c` below `λ̂₀`, the Green operator of
`−w″ − (Q + c) w` with periodic conditions on `[0, 2π]` has a continuous symmetric kernel built from
`w_I`, `w_II`; apply Tau Ceti's spectral theorem. Uniform convergence for `f` as stated follows by
writing `f` as the Green operator applied to an `L²` function and using Bessel's inequality.

*Needs:* 1.1–1.3; Tau Ceti `ContinuousLinearMap.exists_hilbertBasis_forall_hasEigenvector`;
Mathlib `IsCompactOperator`.

### Examples

- For `Q = 0`, `Δ(λ) = 2 cos π√λ`, `λ_n` is `0, 4, 4, 16, 16, …` and `μ_n` is `1, 1, 9, 9, …`, all
  inequalities in 28.29.18 between equal values being equalities.
- For `Q(x) = −2 cos 2x` (Mathieu with `q = 1`), `λ₀ = a₀(1) = −0.45513 86041`,
  `μ₁ = b₁(1) = −0.11024 88170`, `μ₂ = a₁(1) = 1.85910 80725`, `λ₁ = b₂(1) = 3.91702 47730`,
  `λ₂ = a₂(1) = 4.37130 09827`; all inequalities are strict.

### Dependencies

Tau Ceti ODE and spectral results; Mathlib ODE uniqueness and `L²`.

## Layer 2: Mathieu's equation in the complex domain

### 2.1 Basic solutions and analyticity

DLMF 28.2.1–28.2.6 and the text of §28.2(ii). Prove:
- for all `a, q, w₀, w₁ ∈ ℂ` and `z₀ ∈ ℂ` there is a unique entire solution with `w(z₀) = w₀`,
  `w′(z₀) = w₁`; it is entire as a function of `(z, a, q) ∈ ℂ³` (`AnalyticOnNhd ℂ` on `ℂ × ℂ × ℂ`);
- `mathieuWI a q` is even, `mathieuWII a q` is odd, and their Wronskian is `1` (28.2.6);
- the algebraic forms: if `w` solves 28.2.1 on `ℂ`, then on any open `U` where `ζ = sin² z` has a
  holomorphic inverse `z(ζ)`, `u(ζ) = w(z(ζ))` solves 28.2.2, and similarly for `ζ = cos z` and
  28.2.3; 28.2.2 has regular singularities at `0` and `1` with exponents `0` and `½`.

Joint analyticity: the Taylor coefficients of `w_I(·; a, q)` at `0` are polynomials in `(a, q)`
determined by the recursion from AsymptoticExpansions §10.2, and a majorant series bounds them
uniformly on polydiscs, so the triple series converges absolutely there.

*Needs:* AsymptoticExpansions §10.2; Mathlib `HasFPowerSeriesOnBall`.

### 2.2 Symmetries and translations

DLMF 28.2.4, 28.2.7–28.2.13, 28.2.16 (second equality). Prove:
- the substitutions `z ↦ −z`, `z ↦ z ± π` and `(z, q) ↦ (z ± π/2, −q)` map solutions to solutions;
- 28.2.7–28.2.13 for complex `a, q`;
- `w_I(π; a, q) = w_I(π; a, −q)`, and `w_I(π; a, q)` is an entire function of `(a, q²)`.

*Needs:* 2.1; for 28.2.9–13, the proof of 1.2 run for complex coefficients.

### 2.3 Characteristic exponents, Floquet solutions and Ince's theorem

DLMF 28.2.14–28.2.20, §28.5(i) (Ince's theorem). Prove:
- for `ν ∈ ℂ` there is a nontrivial solution with `w(z + π) = e^{iπν} w(z)` iff `e^{iπν}` is an
  eigenvalue of the matrix 28.2.15, iff `cos πν = w_I(π; a, q)` (28.2.16); the roots are
  `±ν̂ + 2n` with `ν̂ = π⁻¹ arccos w_I(π; a, q)` (principal), `0 ≤ Re ν̂ ≤ 1`, and `ν` is a double
  root iff `ν ∈ ℤ`;
- 28.2.17 and the dichotomy following it;
- **Ince's theorem**: if `q ≠ 0` and a nontrivial solution has period `π` or `2π`, no independent
  solution has either period; hence for `q ≠ 0` the Floquet solution for a given `ν` is unique up to
  a factor;
- the Fourier series 28.2.18 of a Floquet solution converges absolutely and locally uniformly on
  `ℂ`, its coefficients satisfy 28.2.19, and conversely a nontrivial solution of 28.2.19 with
  28.2.20 gives a Floquet solution.

Ince's theorem: coexistence of an even and an odd solution of period `π` (or `2π`) with the same
`a` makes their Fourier coefficients two solutions of the same three-term recurrence that both
satisfy 28.2.20; such solutions are proportional, and the first equations of 28.4.5 and 28.4.8
(resp. 28.4.6 and 28.4.7) then force `q = 0`.

*Needs:* 2.1–2.2; Tau Ceti `norm_fourierCoeff_le_of_differentiableOn_strip`.

### 2.4 Stability

DLMF §28.17. `(a, q)` is stable if every solution is bounded on `ℝ`. Prove:
- if some characteristic exponent `ν` is real and `ν ∉ ℤ`, `(a, q)` is stable;
- if `Im ν ≠ 0`, `(a, q)` is unstable and every nontrivial solution is unbounded on `ℝ`; of the
  Floquet solutions for `ν` and `−ν` (2.3), one tends to `0` and the other is unbounded as
  `x → +∞`;
- for real `a`, `q`: `(a, q)` is stable iff `|w_I(π; a, q)| < 1`, or `q = 0` and `a > 0`.

The description of the boundary of the real stable set by the curves `a = a_n(q)`, `b_n(q)` is in
3.2, after the characteristic values are defined.

*Needs:* 2.3.

### Examples

- At `q = 0`: `w_I = cos √a z`, `w_II = sin(√a z)/√a` (entire in `a`), `w_I(π; a, 0) = cos π√a`,
  so `ν̂ = √a` for `0 ≤ a ≤ 1`.
- 28.2.16 at `q = ±1`: `w_I(π; 1.5, ±1) = −1.56374 29712`, so `(1.5, 1)` is unstable (it lies between
  `b₁(1)` and `a₁(1)`); `w_I(π; 3, ±1) = 0.51331 05431`, so `(3, 1)` is stable (between `a₁(1)` and
  `b₂(1)`).

### Dependencies

AsymptoticExpansions §10.2; Layer 1; Tau Ceti Fourier decay.

## Layer 3: characteristic values and periodic Mathieu functions for real `q`

Throughout, `q` is real.

### 3.1 Separated problems on `[0, π/2]`

Auxiliary. For a continuous real `V` on `[0, L]` and the four boundary conditions
`w′(0) = w′(L) = 0`, `w′(0) = w(L) = 0`, `w(0) = w′(L) = 0`, `w(0) = w(L) = 0`, prove that the
eigenvalues of `−w″ + V w = a w` are real and simple, form an increasing sequence tending to `∞`,
and that the eigenfunction of the `m`-th eigenvalue has exactly `m` zeros in `(0, L)` (Sturm). The
proof uses the Prüfer angle and the comparison theorem; existence follows from the angle being
continuous and strictly increasing in `a`, with limits at `±∞`.

*Needs:* 1.1.

### 3.2 The characteristic values

DLMF Table 28.2.1, 28.2.21–28.2.24, 28.2.26–28.2.28. Prove:
- for real `q`, the four sets in [Conventions](#conventions) are closed, discrete, bounded below
  and infinite, every complex root of the four boundary functions of `a` is real and simple, and
  `a_n(q)`, `b_n(q)` are the eigenvalues of Table 28.2.1;
- `a_n(0) = n²` (`n ≥ 0`), `b_n(0) = n²` (`n ≥ 1`) (28.2.23–24);
- `a_{2n}(−q) = a_{2n}(q)`, `a_{2n+1}(−q) = b_{2n+1}(q)`, `b_{2n+2}(−q) = b_{2n+2}(q)`
  (28.2.26–28);
- **weak ordering**: the merged sequence of the `a_n(q)`, `b_n(q)` is the sequence `λ_n`, `μ_n` of
  1.3 for `Q = −2q cos 2x`, so it satisfies the non-strict interlacing 28.29.18; and
  `a_n(q) ≠ b_n(q)` for `q ≠ 0`, `n ≥ 1`;
- `a_n` and `b_n` are real-analytic on `ℝ`;
- for real `a`, `q`, the boundary in `ℝ²` of the stable set of 2.4 is the union of the curves
  `a = a_n(q)` and `a = b_n(q)`.

The strict ordering 28.2.25 is proved in 4.2, where the expansions in `q` fix its signs.

The four sets are the spectra of the problems of 3.1 for `V = 2q cos 2x` on `[0, π/2]`, by 28.2.10–13
and parity. Weak ordering: 1.3 applied to `Q = −2q cos 2x`; Ince's theorem makes
`a_n(q) ≠ b_n(q)` for `q ≠ 0`. Real-analyticity: the roots are simple, so the analytic implicit
root theorem applies to the entire boundary function. The stability boundary: by 2.4 and
28.2.10–28.2.13, `|w_I(π; a, q)| = 1` exactly on the four sets.

*Needs:* 1.3, 2.1–2.4, 3.1; Tau Ceti `AnalyticAt.exists_analyticAt_eventually_eq_zero_iff`.

### 3.3 Eigenfunctions, normalization and zeros

DLMF Table 28.2.2, 28.2.29–28.2.39, §28.9 (first sentence). Prove:
- `ce_{2n}` is `π`-periodic and even, `ce_{2n+1}` `π`-antiperiodic and even, `se_{2n+1}`
  antiperiodic and odd, `se_{2n+2}` periodic and odd (Table 28.2.2); they are real on `ℝ`;
- the normalizations 28.2.30 and orthogonality 28.2.31–28.2.33;
- `ce_0(z, 0) = 1/√2`, `ce_n(z, 0) = cos nz`, `se_n(z, 0) = sin nz` (28.2.29), and
  `(q, z) ↦ ce_n(z, q)`, `se_n(z, q)` are continuous, and real-analytic in `q`; so the sign
  convention of [Conventions](#conventions) is DLMF's;
- the change of sign of `q`, 28.2.34–28.2.37;
- 28.2.38–28.2.39;
- each of `ce_{2n}`, `se_{2n+1}`, `ce_{2n+1}`, `se_{2n+2}` has exactly `n` zeros in `(0, π/2)`, and
  they depend continuously on `q`.

*Needs:* 3.1–3.2.

### Examples

- At `q = 1`: `a₀ = −0.45513 86041`, `b₁ = −0.11024 88170`, `a₁ = 1.85910 80725`,
  `b₂ = 3.91702 47730`, `a₂ = 4.37130 09827`, `b₃ = 9.04773 92598`, `a₃ = 9.07836 88472`, in the
  order 28.2.25; at `q = −1` the same numbers with `a₁ ↔ b₁` and `a₃ ↔ b₃`.
- `ce₀(z, 0)² = ½` integrates to `π` over `[0, 2π]`, which is why `A^0_0(0) = 1/√2`.

### Dependencies

Layers 1–2; Tau Ceti implicit root theorem.

## Layer 4: Fourier series, expansions in `q` and continuation in `q`

### 4.1 Fourier series

DLMF 28.4.1–28.4.20 and the leading ratio in §28.4(vii). With
`A^n_k(q) = (1/π) ∫₀^{2π} ce_n(x, q) cos kx dx` for `k ≥ 1`, `A^n_0 = (1/2π) ∫₀^{2π} ce_n`, and
`B^n_k(q) = (1/π) ∫₀^{2π} se_n(x, q) sin kx dx`, prove:
- 28.4.1–28.4.4, the series converging absolutely and uniformly on compact subsets of `ℂ`, and
  the coefficients of the other parity vanishing;
- the recurrences 28.4.5–28.4.8, the normalizations 28.4.9–28.4.12, the values at `q = 0`
  28.4.13–28.4.16, and the changes of sign 28.4.17–28.4.20;
- `A^{2n}_{2m}/A^{2n}_{2m−2} = −q/(4m²) (1 + O(1/m))` as `m → ∞` for `q ≠ 0`, and the same for the
  other three families.

The ratio estimate is the recurrence, since the coefficients are the minimal solution.

*Needs:* 3.3; Mathlib `fourierCoeff`, `hasSum_fourier_series_of_summable`; Tau Ceti Fourier decay
on strips.

### 4.2 Expansions in `q`

DLMF 28.4.21–28.4.23, 28.6.1–28.6.15, 28.6.21–28.6.26. Prove:
- each `a_n`, `b_n`, and each `A^n_k`, `B^n_k`, `ce_n(z, ·)`, `se_n(z, ·)`, is the restriction to a real
  interval around `0` of a function holomorphic on a disc `|q| < r_n` with `r_n > 0`;
- their Taylor coefficients at `0` are those of 28.6.1–28.6.14, 28.6.21–28.6.26 and 28.4.21–28.4.23,
  through the printed orders; in particular `a_m(q) − b_m(q) = 2q^m/(2^{m−1}(m − 1)!)² (1 + O(q²))`
  (28.6.15);
- **ordering** (28.2.25): for `q > 0`, `a₀ < b₁ < a₁ < b₂ < a₂ < ⋯`; for `q < 0`,
  `a₀ < a₁ < b₁ < b₂ < a₂ < a₃ < ⋯`.

At `q = 0` the roots `a = n²` of the four boundary functions are simple, so the analytic implicit
root theorem gives the holomorphic extension; the Taylor coefficients come from equating powers of
`q` in the recurrences 28.4.5–28.4.8. The ordering: by the weak ordering of 3.2 it remains to
compare `a_n` with `b_n`; `a_n − b_n` is continuous and nonzero on `q > 0` (3.2), so it has
constant sign there, which 28.6.15 fixes near `0`; `q < 0` follows by 28.2.26–28.2.28.

*Needs:* 3.2, 4.1; Tau Ceti `AnalyticAt.exists_analyticAt_eventually_eq_zero_iff`.

### 4.3 Continued fractions

DLMF 28.6.16–28.6.19. Auxiliary first: for a three-term recurrence
`x_{k+1} − β_k x_k + α_k x_{k−1} = 0` with `|β_k| → ∞` and `α_k` bounded, there is `k₀` such that
for `k ≥ k₀` the finite continued fractions for `x_k/x_{k−1}` built from the tail have nonzero
partial denominators and converge to the ratio of the minimal solution (Pincherle), and that ratio
is finite at every `k ≥ k₀` where the minimal solution has `x_{k−1} ≠ 0`. Then prove:
- the tails: for each `n` and each index of the tail, the infinite fraction converges to the
  quotient of consecutive Fourier coefficients `A^n_{k+2}/A^n_k` (resp. `B`), whenever
  `A^n_k(q) ≠ 0`;
- 28.6.16–28.6.19 for `n ≥ 1`, under the hypothesis that the partial denominators of the finite
  head (in 28.6.16 the fraction descending from `(2n − 2)² − a` to `0² − a`, and its analogues in
  28.6.17–28.6.19) are nonzero at the characteristic value, and that the coefficient
  (`A^{2n}_{2n}`, resp. its analogue) in the denominator of the quotient the tail represents is
  nonzero;
- for `n = 0`, `a = −2q²/(4 − a − q²/(16 − a − q²/(36 − a − ⋯)))` with `a = a₀(q)`, for all real
  `q`; the right side of 28.6.16 at `n = 0` lacks the factor `2`. Here the head is empty and the tail
  starts at `A^0_2/A^0_0`, with `A^0_0(q) ≠ 0` by 5.2 (and at `q = 0` both sides are `0`).

The hypotheses on the head are not removable with Lean's division: if `a₄(q*) = 0`
(`q* = 69.42837 82910`, which exists since `a₄(0) = 16` and `a₄(q) → −∞`), the recurrence 28.4.5
gives `A^4_2(q*) = 0` and the head of 28.6.16 at `n = 2` ends in `2q²/(0² − a) = 2q²/0`.

*Needs:* 4.1, 5.2 (for `A^0_0 ≠ 0`).

### 4.4 Continuation to complex `q` and sum rules

DLMF §28.7, 28.7.1–28.7.4. Let `F^{(1)}(a, q) = w_I′(π/2; a, q)`, `F^{(2)} = w_II(π/2; ·)`,
`F^{(3)} = w_I(π/2; ·)` and `F^{(3′)} = w_II′(π/2; ·)`, entire on `ℂ²`. Call `q ∈ ℂ` exceptional for
`F` if `F(·, q)` has a multiple root. Prove:
- the exceptional set of each `F` is a closed discrete subset of `ℂ` disjoint from `ℝ`;
- `a_n`, `b_n` extend holomorphically to an open neighbourhood of `ℝ` in `ℂ`, and continue
  analytically along every path in `ℂ` that starts on `ℝ` and avoids the exceptional set, the
  continued value remaining a root of the same `F`;
- at an exceptional `q₀` and a root `a₀` of multiplicity `k`, the roots near `a₀` of `F(·, q)` for `q`
  near `q₀` are the values of `k` functions, each given by a convergent series in `(q − q₀)^{1/p}`
  with `p = k!` (any nonzero multiple of `k!` serves), finite at `q₀`;
- the **sum rules** 28.7.1–28.7.4 for real `q`, the series converging absolutely.

DLMF says only that the branch points are algebraic; the exponent `1/k` would need a theorem on
the local monodromy at Mathieu collisions, which the roadmap does not claim. The last paragraph of
§28.7 (the branches of each family form one complete analytic function) is beyond this roadmap.

The discreteness: for `|q| ≤ R`, all roots of `F(·, q)` with `Re a` large lie close to the squares
and are simple (Rouché against the `q = 0` function); the finitely many others, near a given `q₀`,
are the roots of a monic polynomial `P(a, q)` of degree `k` in `a` whose coefficients, obtained from
the power sums `∮ aʲ ∂_a F/F da`, are holomorphic in `q`; its discriminant is holomorphic and
nonzero on `ℝ`, so `P(·, q)` is separable for `q` near `q₀`, `q ≠ q₀`, and Tau Ceti's
`exists_analyticOnNhd_prod_X_sub_C_powerSubstitution_ball` with exponent `k!` gives the Puiseux
series.

The sum rules, for 28.7.1 (the others are the same with the diagonal entry `1 + q`, `1 − q`, or the
index set shifted). Let `H_N` be the `N × N` truncation of the recurrence matrix 28.4.5, made
symmetric by the scaling `A₀ ↦ √2 A₀`, with diagonal `(2m)²` and off-diagonal entries `√2 q, q, q, …`,
and `λ^{(N)}_0 ≤ ⋯ ≤ λ^{(N)}_{N−1}` its eigenvalues. Prove:
- for fixed `n`, `λ^{(N)}_n → a_{2n}(q)` as `N → ∞`;
- for `M` large (depending on `q`) and every `N > M`,
  `−C q²/M ≤ ∑_{n<M} (λ^{(N)}_n − (2n)²) ≤ 0`.

The upper bound is Ky Fan's inequality: the sum of the `M` smallest eigenvalues is at most the trace
of the compression of `H_N` to the first `M` coordinates, which is `∑_{n<M} (2n)²`. For the lower
bound, split `H_N` at the cut between coordinates `M − 1` and `M`, where the only coupling is the
entry `q`, and use `2q x_{M−1} x_M ≥ −t x_{M−1}² − (q²/t) x_M²`: then `H_N ≥ A_t ⊕ B_t` with
`A_t` the top block minus `t` in its last diagonal entry and `B_t` the bottom block minus `q²/t` in
its first. Gershgorin puts the spectrum of `A_t` below `4(M − 1)² + 3|q|` and that of `B_t`
above `4M² − 2|q| − q²/t`; with `t = q²/(2M)` and `6M > 4 + 5|q|`, every eigenvalue of `B_t`
exceeds every eigenvalue of `A_t`, so the `M` smallest eigenvalues of `A_t ⊕ B_t` are those of
`A_t`, whose sum is `∑_{n<M} (2n)² − q²/(2M)`, and Weyl monotonicity gives the bound with
`C = ½`. Letting `N → ∞`, `|∑_{n<M} (a_{2n}(q) − (2n)²)| ≤ q²/(2M)`, which is 28.7.1. A uniform bound on single eigenvalues
cannot replace this: the largest eigenvalue of `H_N` lies `≍ q²/N` above `4(N − 1)²`, because the
truncation removes its upper neighbour.

*Needs:* 3.2, 4.1–4.2; Tau Ceti `rouche` and
`exists_analyticOnNhd_prod_X_sub_C_powerSubstitution_ball`.

### Examples

- At `q = 0.1`, `a₀ = −0.00499 45438`, and the three terms `−q²/2 + 7q⁴/128 − 29q⁶/2304` of
  28.6.1 give `−0.00499 45438`.
- The first exceptional values of `a₀` are `q₀ = ±1.4688 i`, where `a₀(q₀) = a₂(q₀) = 2.0886`
  (DLMF §28.7): a numerical check that `F^{(1)}(·, q₀)` has a double root there.
- The truncated sums `∑_{n<60} (a_{2n}(1) − 4n²) = −0.0021` and `∑_{n<60} (a_{2n+1}(1) − (2n + 1)²) = 0.9979`
  differ from `0` and `q = 1` by the tail `≈ q²/(8·60)`.
- 28.6.16 with `n = 0`: at `q = 0.5`, `a₀ = −0.12176 55449`, the corrected right side is
  `−0.12176 55449` and the printed one `−0.06088 27725`; at `q = 2`, `a₀ = −1.51395 68851` against
  `−0.75697 84425` printed.

### Dependencies

Layer 3; Tau Ceti Rouché and implicit roots; Mathlib `fourierCoeff`.

## Layer 5: second solutions, integral equations and expansions

### 5.1 Second solutions

DLMF 28.5.1–28.5.9. With the definitions of [Conventions](#conventions), prove for real `q ≠ 0`:
- `fe_n`, `ge_n` solve 28.2.1 with `a = a_n(q)`, `b_n(q)`; `f_{2m}` is `π`-periodic and odd,
  `f_{2m+1}` antiperiodic and odd, `g_{2m+1}` antiperiodic and even, `g_{2m+2}` periodic and even;
  `f_n`, `g_n` are the unique functions with these properties making 28.5.1–28.5.2 solutions;
- the normalization 28.5.5;
- as `q → 0` with `n ≥ 1`: `C_n, S_n → 0`, `C_n f_n → sin nz`, `S_n g_n → cos nz`, and
  `fe_n(z, q) → sin nz`, `ge_n(z, q) → cos nz` locally uniformly;
- `C_{2m}(−q) = C_{2m}(q)`, `S_{2m+2}(−q) = S_{2m+2}(q)`, and `C_{2m+1}(−q) = −S_{2m+1}(q)`;
- every solution independent of `ce_n` (resp. `se_n`) is unbounded on `ℝ`;
- the Wronskians 28.5.8–28.5.9.

At `n = 0`, 28.5.5 cannot hold at `q = 0` since `f₀(·, 0) = 0`; as `q → 0`, `C₀(q) → ∞` and
`fe₀(·, q)` does not tend to `fe₀(·, 0) = z`. The roadmap states 28.5.1 and 28.5.5 for `q ≠ 0` and
28.5.7 as the values at `q = 0`.

*Needs:* 3.3, 2.3 (Ince).

### 5.2 Integral equations

DLMF 28.10.1–28.10.10. Prove 28.10.1–28.10.8 for real `h ≠ 0` and `q = h²`, and 28.10.9–28.10.10 for
real `q`, with `J₀(2√X)` as in [Conventions](#conventions). Each left side is a solution of
Mathieu's equation in `z` with the parity and period of the right side (differentiate under the
integral and integrate by parts), so it is a multiple of the eigenfunction; the multiple is read off
at one point from the Fourier series.

Then prove that for real `q ≠ 0` the coefficients `A^{2m}_0(q)`, `A^{2m+1}_1(q)`, `B^{2m+1}_1(q)`,
`B^{2m+2}_2(q)` are nonzero; the joining factors of 7.3 divide by them. For `A^{2m}_0` and `q > 0`:
if it vanished, the left side of 28.10.1 would vanish for all `z`, so every moment
`∫₀^{π/2} cos^{2k} t · ce_{2m}(t) dt` would vanish; the even polynomials in `cos t` are dense in
`C[0, π/2]`, so `ce_{2m} = 0` there, a contradiction. 28.10.3, 28.10.5 and 28.10.7 give the other
three in the same way, with density in the continuous functions vanishing at `π/2`, at `0`, and at
both, respectively; `q < 0` follows by 28.4.17–28.4.20.

*Needs:* 3.3, 4.1; Mathlib `Complex.besselJ`.

### 5.3 Expansions in series of Mathieu functions

DLMF 28.11.1–28.11.7. For real `q` and `f` `2π`-periodic and holomorphic on a strip
`S = {|Im z| < σ}`, prove 28.11.1–28.11.2 with absolute and uniform convergence on compact subsets
of `S`, and the examples 28.11.3–28.11.7. On `ℝ` this is 1.4 for `Q = −2q cos 2x`; in the strip, the
coefficients `α_n` decay like `e^{−σ′n}` for every `σ′ < σ` (expand in the Fourier basis and use the
decay of `A^n_k`, `B^n_k` away from `k = n`), and `|ce_n(z)|, |se_n(z)| ≤ C e^{n|Im z|}`.

*Needs:* 1.4, 4.1; Tau Ceti Fourier decay on strips.

### Examples

- At `q = 0.5`: `C₁(0.5) = 0.49414`, `S₁(0.5) = 0.49419`, `C₁(−0.5) = −0.49419 = −S₁(0.5)`,
  `S₁(−0.5) = −0.49414 = −C₁(0.5)`; at `q = 1.5`, `C₁(−1.5) = −1.35802 = −S₁(1.5)`. The relation
  `C₂(−q) = C₂(q)` holds (`0.03082` at `q = ±0.5`).
- `C₀(q)` is `14.29`, `56.61`, `282.85` at `q = 0.2, 0.05, 0.01`, growing like `2.83/q`: the
  normalization 28.5.5 makes `fe₀` blow up as `q → 0`.
- 28.11.3 at `z = 0`: `1 = 2 ∑ A^{2n}_0(q) ce_{2n}(0, q)`.

### Dependencies

Layers 1, 3–4; Mathlib `Complex.besselJ`.

## Layer 6: noninteger order

Throughout, `ν` and `q` are real; `ν ∉ ℤ` unless stated.

### 6.1 The eigenvalues `λ_ν`

DLMF 28.12.1–28.12.3 and the text of §28.12(i). Prove:
- the roots `a` of `w_I(π; a, q) = cos πν` are real and simple, the set of them is
  `{λ_{ν+2n}(q) : n ∈ ℤ}`, and `n ↦ λ_{ν+2n}(q)` is injective;
- `λ_ν(0) = ν²` (28.12.1) and `λ_ν(−q) = λ_ν(q) = λ_{−ν}(q)` (28.12.2);
- `λ_ν(q)` is real-analytic in `(ν, q)` on `(ℝ ∖ ℤ) × ℝ`;
- for `q ≠ 0` and `m ∈ ℤ ∖ {0}`, the one-sided limits of `λ_ν(q)` as `ν → m` are `a_{|m|}(q)` and
  `b_{|m|}(q)`, the smaller one from the side of smaller `|ν|`; in particular `λ_ν` is discontinuous
  at `ν = m`.

*Needs:* 1.3 (bands: `Δ′ ≠ 0` where `|Δ| < 2`), 2.3, 3.2, 4.2 (the ordering 28.2.25).

### 6.2 `me_ν`, `ce_ν`, `se_ν`

DLMF 28.12.4–28.12.15. Prove:
- `w_II(π; λ_ν(q), q) ≠ 0`, `me_ν(·, q)` is a Floquet solution for `ν` with `a = λ_ν(q)`, and
  `me_ν(−z, q)` one for `−ν`;
- `me_ν(z, 0) = e^{iνz}`, the normalization 28.12.5, pseudoperiodicity 28.12.6 and orthogonality
  28.12.7;
- 28.12.8–28.12.10 (`conj (me_ν(z, q)) = me_ν(−z̄, q)` holds for all real `ν`, `q` here);
- the definitions 28.12.11–28.12.13, reality of `ce_ν`, `se_ν` on `ℝ`, and 28.12.14–28.12.15;
- when `ν = s/m` is rational and not an integer, every solution has period `2mπ`;
- `me_ν(0, q) > 0` is DLMF's continuity convention (the two sides of the normalization are
  continuous in `q` and `me_ν(0, q) ≠ 0`).

*Needs:* 6.1, 2.3.

### 6.3 Fourier series and small `q`

DLMF 28.14.1–28.14.10, 28.15.1–28.15.3. With
`c^ν_{2m}(q) = (1/π) ∫₀^π me_ν(x, q) e^{−i(ν+2m)x} dx`, prove 28.14.1–28.14.10 (the coefficients
are real), the expansion 28.15.1 and 28.15.3 as Taylor coefficients of functions holomorphic in `q`
near `0` (for fixed `ν`), and the continued-fraction equation 28.15.2 in the sense of 4.3.

*Needs:* 6.2, 4.2–4.3.

### 6.4 Stability and expansions

DLMF §28.17 for real noninteger `ν`, 28.19.1–28.19.4. Prove that real `ν ∉ ℤ` gives a stable pair,
and 28.19.2–28.19.3 for `f` holomorphic on a strip `S ⊇ ℝ` with 28.19.1, absolutely and uniformly
on compact subsets of `S`, with the example 28.19.4.

*Needs:* 6.3, 5.3.

### Examples

- At `q = 1`: `λ_{1.5}(1) = 2.53718 00871`, `λ_{2.5}(1) = 6.34844 71759`; `λ_{0.999}(1) = −0.11025 0`
  `≈ b₁(1)` and `λ_{1.001}(1) = 1.85911 1 ≈ a₁(1)`.
- At `q = 0`, `w_II(π; ν², 0) = sin(πν)/ν` and `me_ν(z, 0) = e^{iνz}`.

### Dependencies

Layers 1–5.

## Layer 7: modified Mathieu functions

Throughout, `h > 0`, `q = h²`, and `ν` is real, unless stated.

### 7.1 The modified equation and its solutions

DLMF 28.20.1–28.20.8, 28.20.13–28.20.20. Prove:
- the algebraic form 28.20.2 under `ζ = cosh z`;
- 28.20.3–28.20.7: `Ce_ν(z, q) = ce_ν(iz, q)`, `Se_ν(z, q) = −i se_ν(iz, q)`, `Me_ν = me_ν(−iz)`,
  `Fe_n = −i fe_n(iz)`, `Ge_n = ge_n(iz)` solve 28.20.1, with both sign choices in 28.20.3–28.20.4
  and 28.20.6–28.20.7 giving the same function; 28.20.5 has no sign choice (at `q = 0`,
  `me_ν(−iz) = e^{νz}` and `me_ν(iz) = e^{−νz}` differ);
- the four `M^{(j)}_ν` of [Conventions](#conventions) exist and are unique; `M^{(1)}`, `M^{(2)}`
  are real on `ℝ`; 28.20.13–28.20.16;
- `Ie_n`, `Io_n`, `Ke_n`, `Ko_n` exist and are unique. DLMF defines them by 28.20.17–28.20.20,
  through `Mc^{(j)}_n(z, ih)`, a continuation in `h` that the roadmap does not construct; the
  characterizations of [Conventions](#conventions) are the normalizations at `+∞` that
  28.20.17–28.20.20 imply, and 7.4 proves the expansions 28.24.6–28.24.13 for them.

Existence of `M^{(3)}`, `M^{(4)}` is 7.2; their uniqueness along the real axis: two solutions both
`∼ H^{(1)}_ν(2h cosh x)` differ by a solution that is `o((cosh x)^{−1/2})`, and a nonzero
combination of `M^{(3)}`, `M^{(4)}` is not.

*Needs:* Layers 3, 5, 6; SpecialFunctionsBessel Layer 1 and §§5.1–5.2.

### 7.2 Asymptotics and Wronskians

DLMF 28.20.8–28.20.12, 28.20.21, 28.20.25. Prove:
- the algebraic form 28.20.2 has independent solutions asymptotic to `ζ^{−1/2} e^{±2ihζ}` as
  `ζ → ∞` in the sectors `|ph(∓iζ)| ≤ 3π/2 − δ` (DLMF prints `ζ^{1/2}`);
- 28.20.9–28.20.10 in the stated strips, and 28.20.11–28.20.12 for `|Im z| ≤ π − δ`;
- the Wronskians 28.20.21;
- the translation formulas 28.20.25 for `s ∈ ℤ`.

*Needs:* 7.1; AsymptoticExpansions §10.4; SpecialFunctionsBessel §5.1.

### 7.3 Connection formulas

DLMF 28.22.1–28.22.14. Define the joining factors by 28.22.5–28.22.10 (well defined by the
nonvanishing in 5.2), and prove 28.22.1–28.22.4, 28.22.11–28.22.12, 28.22.13 (with `me_ν(0, h²) ≠ 0`, by 6.2) and
28.22.14 for `ν ∉ ℤ`.

*Needs:* 7.1–7.2, 5.1–5.2, 6.2, 4.1.

### 7.4 Expansions in Bessel functions and in cross-products

DLMF 28.23.1–28.23.13, 28.24.1–28.24.13. The Bessel factors are the continued evaluations of
[Conventions](#conventions); first prove their agreement with the principal values on
`|Im L| < π`. Then prove:
- 28.23.2–28.23.5 for `|cosh z| > 1` (resp. `|sinh z| > 1`) and `Re z > 0` for all `j`; for
  `ν ∈ ℤ` and `j = 1`, for all `z`. For `j = 1` and `ν ∉ ℤ` the series diverge where `|cosh z| < 1`
  (resp. `|sinh z| < 1`), contrary to DLMF's "valid for all `z` when `j = 1`": the terms with
  `n → −∞` grow like `((2h)²/|2h cosh z|²)^{|n|}`;
- 28.23.6–28.23.13 in the regions stated after 28.23.13;
- 28.24.1 for every `n ∈ ℤ` and all `z ∈ ℂ`, in its multiplied form (both sides `0` when
  `c^ν_{2n}(h²) = 0`);
- 28.24.2–28.24.13 for every index `s` in the form multiplied through by the coefficient in the
  denominator (`ε_s A^{2m}_{2s}(h²)` in 28.24.2, and its analogues), and in DLMF's quotient form
  under the hypothesis that this coefficient is nonzero; for 28.24.2–28.24.9 for all `z ∈ ℂ`, for
  28.24.10–28.24.13 on `|Im z| < π`; absolutely and uniformly on compact sets. At the lowest index
  (`s = 0` in 28.24.2, and the coefficients `A^{2m}_0`, `A^{2m+1}_1`, `B^{2m+1}_1`, `B^{2m+2}_2` at
  `q = h²` or `−h²` in general) the coefficient is nonzero by 5.2, so the quotient forms hold
  there unconditionally.

Principal values do not suffice for the global identities: with principal `Y_ℓ(h e^z)`, the right
side of 28.24.2 at `m = s = 0`, `j = 2`, would be `2πi`-periodic in `z`, making `Mc^{(1)}_0(it)` and
`Mc^{(2)}_0(it)` two independent `2π`-periodic solutions of Mathieu's equation, against Ince's
theorem. With principal values the identities hold on `|Im z| < π` only. The nonvanishing
hypotheses are not removable either: at `q* = 69.42837 82910`, where `a₄(q*) = 0`, the coefficient
`A^4_2(q*)` vanishes, and with Lean's division 28.24.2 at `m = 2`, `s = 1` would make
`Mc^{(j)}_4(·, √q*)` zero.

The cross-product theorem: a series `∑_ℓ c_ℓ u_{ℓ−n}(he^{−z}) v_{ℓ+n}(he^z)` whose coefficients
satisfy the recurrence 28.14.4 and decay like `K^{|ℓ|}/(|ℓ|!)²`, with `u`, `v` solutions of the Bessel
recurrence growing at most like `A^{|k|} |k|!`, converges, is independent of `n` up to the factor
`c_{2n}`, and solves 28.20.1; its normalization at `Re z → ∞` is read off from the term `ℓ = n`.

*Needs:* 7.1–7.3, 6.3, 5.2, 4.1; SpecialFunctionsBessel Layer 1 (with §§1.2, 1.5) and §2.3.

### 7.5 Large `Re z`

DLMF 28.25.1–28.25.5. Prove the asymptotic expansions 28.25.1 with the coefficients 28.25.2–28.25.3,
valid in 28.25.4–28.25.5, for fixed `h > 0` and fixed real `ν`.

*Needs:* 7.2; AsymptoticExpansions §10.4.

### 7.6 Integrals, integral representations and integral equations

DLMF 28.28.1–28.28.49. Prove:
- 28.28.2–28.28.5;
- 28.28.7–28.28.9 for paths `L_j` along whose ends `Im w(t) → +∞`, so that the integrands decay;
- 28.28.11–28.28.14 under 28.28.10, with `e^{iνπ/2}` in place of DLMF's `e^{iνπ}` in 28.28.11;
- 28.28.15, and 28.28.16 in the corrected form
  `∫₀^∞ sin(2h cos y cosh t) Ce_{2n}(t, h²) dt = (π A^{2n}_0(h²) / (2 ce_{2n}(π/2, h²))) (ce_{2n}(y, h²) ∓ 2 fe_{2n}(y, h²)/(π C_{2n}(h²)))`,
  the upper sign for `0 ≤ y ≤ π` and the lower for `−π ≤ y ≤ 0`; DLMF prints an extra overall minus
  sign and assigns the lower sign to `π ≤ y ≤ 2π`, where neither sign holds (`fe_{2n}` is not
  periodic);
- 28.28.17–28.28.23;
- 28.28.24–28.28.49, each with the hypothesis that the `D`-, `Ds`-, `Dc`- or `Dsc`-value in its
  denominator is nonzero.

*Needs:* 7.1–7.4, 6.2, 5.1; SpecialFunctionsBessel §2.4.

### Examples

- For `ν = 0`, `h = √2`: `|M^{(3)}_0(x, h)| (cosh x)^{1/2}` is `0.47682, 0.47475, 0.47447, 0.47443`
  at `x = 2, 3, 4, 5`, tending to `(πh)^{−1/2} = 0.47444`, while `|M^{(3)}_0| (cosh x)^{−1/2}` tends
  to `0`; so the solutions of 28.20.2 behave like `ζ^{−1/2}`.
- 28.28.11 with `ν = n ∈ {0, 1, 2, 3}`, `h = 1`, `z = 1 + 0.5i`: the ratio of the left side to
  `½πi ce_n(0, 1) Mc^{(3)}_n(z, 1)` is `1, i, −1, −i` (to the quadrature accuracy), that is
  `e^{inπ/2}`, not `e^{inπ}`.
- 28.28.16 with `n = 0`, `h = 1`: the left side is `0.17414` at `y = 0.7` and `y = −0.7`, and
  `−0.17414` at `y = π ± 0.7`. The corrected right side gives these values on `[−π, π]`. DLMF's sign
  gives `−0.17414` at `y = 0.7`, and neither sign gives `−0.17414` at `y = π + 0.7` (the two
  choices give `−1.10403` and `2.38220`).
- 28.23.2 with `j = 1`, `ν = ½`, `q = 1`, `z = i` (`|cosh z| = 0.540`): the terms
  `|c_{2n} J_{ν+2n}(2 cos 1)|` are `3.6·10³` at `n = −12`, `1.4·10²` at `n = −9`, `6.6` at `n = −6`.

### Dependencies

Layers 3–6; AsymptoticExpansions §10.4; SpecialFunctionsBessel.

## Layer 8: equations of Whittaker–Hill and Ince

### 8.1 Ince's equation and Ince polynomials

DLMF 28.31.1–28.31.15. Prove:
- the substitution 28.31.2 maps solutions of 28.31.1 (with `k² < 0`) to solutions of Ince's
  equation 28.31.3, and back;
- the formal Fourier solutions 28.31.4–28.31.5 with the recurrences 28.31.6–28.31.9, and their
  convergence;
- for `p ∈ ℕ` and real `ξ`, the Ince polynomials `C^m_p`, `S^m_p` (28.31.10–28.31.11) exist: the
  recurrence truncates, and the finite tridiagonal matrix has real distinct eigenvalues
  `a^m_p(ξ)`, `b^m_p(ξ)`, ordered so that the polynomial has exactly `m` zeros in `[0, π)`, all simple;
  the normalization 28.31.12 with `C^m_p(0) > 0`, `S^m_p′(0) > 0`;
- the limits 28.31.13, and 28.31.14–28.31.15 as `p → ∞`, `ξ → 0`, `pξ → 2q`.

*Needs:* 3.3, 4.1.

### 8.2 Paraboloidal wave functions

DLMF 28.31.16–28.31.24. Prove 28.31.18–28.31.21, and the double orthogonality relations
28.31.22–28.31.24 on the stated contours, the inner integrals over `[0, 2π]` and the outer ones
converging because `hc`, `hs` decay like `exp(−¼ ξ cos 2u)` along them.

*Needs:* 8.1.

### Examples

- For `p = 0`, `C^0_0 = 1/√2` and `a^0_0(ξ) = 0` for all `ξ`: the recurrence 28.31.6 with `p = 0` gives
  `−2ηA₀ = 0` from the top row once `A₂ = 0`.

### Dependencies

Layers 3–4.

## Downstream consumers

- Spheroidal wave functions (DLMF Chapter 30) and Lamé functions (DLMF Chapter 29), which reduce to
  Mathieu functions in limiting cases.
- Separation of variables for the Helmholtz equation in elliptic and parabolic cylinder coordinates
  (DLMF §28.32), on top of the PDE roadmap.
- Stability theory of periodic linear systems: Hill's discriminant and the bands of 1.3 are the
  one-dimensional periodic Schrödinger operator's spectrum.

## Beyond this roadmap (a roadmap for a roadmap; do not implement)

- **Graphics**: §§28.3, 28.13, 28.21.
- **Large `q`**: the eigenvalue expansions and the exponentially small splitting 28.8.1–28.8.2, Sips'
  and Goldstein's expansions and the uniform approximations of §28.8(ii)–(iv), §28.16, §28.26, and
  the large-`q` behaviour of the zeros and the imaginary zeros in §28.9. Their proofs need
  turning-point theory with a large parameter (Meixner and Schäfke (1954), §2.8; Sips' expansions
  are derived formally in DLMF's sources).
- **The constants** in 28.4.24–28.4.27, which tie the decay of the Fourier coefficients to
  `w_II(π/2)` and `w_I(π/2)`.
- **Radii of convergence**: Table 28.6.1 and the bound 28.6.20.
- **Global structure of the branches**: the last paragraph of §28.7, that the `a_{2n}(q)` (and
  likewise each of the other three families) are branches of one complete analytic function,
  equivalently that each of the four eigenvalue equations is irreducible. The local continuation
  of 4.4 does not show that the monodromy acts transitively on the branches. lean-DLMF states it as
  `mathieu_eigenEquation_irreducible` (`Continuation.lean`), admitted.
- **Sharper Puiseux exponents**: that the ramification at an exceptional value of multiplicity `k`
  needs only `(q − q₀)^{1/k}` (4.4 proves `1/k!`).
- **Hill eigenvalue asymptotics**: 28.29.19–28.29.22 (Hochstadt).
- **Complex-variable Hill equations** with `Q` analytic in a strip, §28.30(ii), and the expansions of
  §§28.11, 28.19 at complex normal and exceptional values of `q`.
- **Addition theorems**, §28.27, which DLMF describes without formulas.
- **Imaginary `h`**: 28.20.22–28.20.24 and DLMF's route to `Ie_n`, `Io_n`, `Ke_n`, `Ko_n` through
  `M^{(j)}_ν(z, ih)`, which need the continuation of `M^{(j)}_ν` in `h` off the positive axis, past
  the exceptional values of `λ_ν(h²)`.
- The closing paragraph of §28.31(iii) on the asymptotic behaviour of the paraboloidal wave
  functions as `z → ±i∞`.
- **Applications, computation and tables**: §§28.32–28.35.

## Prior formalization

[`lean-DLMF`](https://github.com/bjbraams/lean-DLMF) (Apache-2.0) formalizes Chapter 28 in
`DLMF/Mathieu/` (about 35,000 lines, with the ODE support in `DLMFMathlib/Analysis/ODE/`). It is the
same author's work, and this roadmap reuses its design where that fits: the basic solutions by
majorant series, the characteristic values as ordered roots of the four boundary functions with no
operator theory, the sign conventions `ce_n(0) > 0`, `se_n′(0) > 0`, `fe_n′(0) > 0`, `ge_n(0) > 0`, Ince's
theorem through the Fourier recurrences, and the Pincherle argument for the continued fractions.
This roadmap differs in defining `λ_ν` and `me_ν` for real `ν` and `q` by the band structure rather
than by continuation along segments, in defining `M^{(j)}_ν` by their Hankel asymptotics rather than
by a cross-product series at a chosen index, and in proving the small-`q` expansions as Taylor
coefficients of holomorphic functions rather than as `O`-estimates.

| lean-DLMF | Here | Status there |
|---|---|---|
| `Basic/`, `Properties/` | 2.1–2.3, 3.2–3.3 | proved |
| `SturmBridge`, `SpectralContinuity`; `DLMFMathlib/Analysis/ODE/Sturm*` | 3.1–3.3 | proved (separated Sturm–Liouville problems, comparison, oscillation count, continuity of the spectrum) |
| `FourierSeries`, `SmallQ*`, `ContinuedFractionTails`, `EigenvalueInterlacing` | 4.1–4.3, the ordering in 4.2 | proved, except 28.4.24–27, 28.6.20 and the radii; `EigenvalueInterlacing` proves the ordering after the small-`q` work, the order of 4.2 here |
| `Continuation` | 4.4 | admitted, including the sum rules and the irreducibility (beyond this roadmap) |
| `SecondSolutions` | 5.1 | proved, except the `q → 0` limits |
| `IntegralEquations`, `Expansions` | 5.2–5.3 | 28.10.1–8 proved; 28.10.9–10, 28.11 admitted |
| `Noninteger/` | Layer 6 | the normalization, Floquet property and symmetries of 28.12, real-root continuation (`RealContinuation`, `CoefficientPaths`), 28.14.1–9, 28.15.2, 28.17 proved; the enumeration of all roots by `λ_{ν+2n}` (`isMathieuCharExp_iff_exists_mathieuLambda`) and the discontinuity at integer `ν` (`not_continuousAt_mathieuLambda`), 28.14.10, 28.15.1, 28.15.3, 28.19 admitted |
| `Modified/` | Layer 7 | 28.22, 28.24, 28.20.21 proved, with the continued Bessel evaluations (`Modified/Basic/Functions`, `CrossSeries`) and the nonvanishing hypotheses of 7.4; 28.20.9–12, 28.23, 28.25, most of 28.28 admitted |
| `Hill/` | Layers 1, 8 | Floquet theory proved; 28.29.16–18, 28.30, most of 28.31 admitted |

The admitted statements there are proof work here. 6.1's band labelling of `λ_ν` by `nthLeast` is
new; the bridge from lean-DLMF's continuation along segments to it is part of 6.1. A theorem
with a proof there may still rest on admitted prerequisites; the table does not certify the
transitive closure. lean-DLMF's counterexample to 28.2.33 at
`n = 0` concerns its junk value `se_0`; with `se_0 = 0` here, 28.2.33 holds as printed.

## References

- NIST Digital Library of Mathematical Functions, Chapter 28, <https://dlmf.nist.gov/28>, Release
  1.2.8 (2026-09-15).
- F. M. Arscott, *Periodic Differential Equations*, Pergamon (1964).
- M. S. P. Eastham, *The Spectral Theory of Periodic Differential Equations*, Scottish Academic
  Press (1973), Chapters 1–2.
- E. L. Ince, *Ordinary Differential Equations*, Longmans (1927), §§7.4, 20.
- W. Magnus and S. Winkler, *Hill's Equation*, Interscience (1966), §§1.3, 2.1–2.3.
- N. W. McLachlan, *Theory and Application of Mathieu Functions*, Oxford (1947).
- J. Meixner and F. W. Schäfke, *Mathieusche Funktionen und Sphäroidfunktionen*, Springer (1954),
  §§2.1–2.7.
- F. W. J. Olver, *Asymptotics and Special Functions*, A K Peters (1997), Chapter 7.
