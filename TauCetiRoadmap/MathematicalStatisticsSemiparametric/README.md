# Roadmap: semiparametric statistics and missing data

**Summary.** This roadmap builds the information theory of semiparametric models and its
first applications, on Mathlib's Hilbert spaces `Lp ℝ 2 P`, orthogonal projections and
conditional expectations:
- the Hilbert geometry of scores: mean-zero `L²`, tangent spaces, efficient scores and
  information, and the conditional expectation as the adjoint of a pullback;
- differentiable paths of probability measures, their scores, and local asymptotic normality
  along a path;
- pathwise differentiable parameters, influence functions and the efficient influence function
  (canonical gradient), with the mean, the quantile and the semiparametric parameter `θ` of a
  model `P_{θ,η}` as worked cases;
- the lower bounds: the convolution and local asymptotic minimax theorems along paths, the
  characterization of efficiency by asymptotic linearity, and the semiparametric convolution
  bound `N(0, Ĩ⁻¹) * M`;
- efficient estimation: sample splitting as a measurable construction, the cross-fitting lemma,
  the one-step construction from a `√n`-consistent preliminary estimator, adaptive estimation of
  a centre of symmetry, and partially linear regression;
- missing data: missingness at random in measure-theoretic form, the observed-data likelihood
  and ignorability, augmented inverse-probability weighting, double robustness, and the
  efficient influence function and cross-fitted estimation of a missing mean;
- the EM algorithm: monotonicity, Fisher's identity, Louis's formula, the derivative of the EM
  map, fractions of missing information and the linear rate of convergence;
- multiple imputation: the conditional law of total variance, the posterior as a mixture over
  imputations, and the exact moments of Rubin's combining rules.

The material is van der Vaart's Chapter 25, Bickel–Klaassen–Ritov–Wellner and Kosorok's Chapter
18 for the information theory, and Little–Rubin for missing data, EM and multiple imputation (see
[References](#references)). Each headline carries a locator in a text listed under References.

`Suggested.lean` states the headlines of Layers 1–8 against the pinned Mathlib and Tau Ceti, with
the definitions those statements need.

Suggested home: `TauCeti/Statistics/Semiparametric/` for Layers 1–5 and
`TauCeti/Statistics/MissingData/` for Layers 6–8.

## Scope and ownership

The roadmap is complete when Tau Ceti proves all of the following.

1. **Hilbert geometry of scores.** `L²₀(P)` as the orthogonal complement of the constants,
   tangent spaces as closed submodules, efficient scores and the efficient information matrix
   with the information-loss inequalities, the conditional expectation operator as the adjoint of
   the pullback isometry, and the projection formula `A (A† A)⁻¹ A†` for a score operator.
2. **Differentiable paths.** Paths differentiable in quadratic mean from the right, the score
   as a mean-zero element of `L²`, independence of the dominating measure, bounded tilts, every
   element of `L²₀(P)` as a score, the information-loss lemma for images, parametric and location
   paths, families of paths, and local asymptotic normality along a path.
3. **Pathwise differentiability.** Pathwise derivatives, influence functions, the efficient
   influence function and its characterizations, the variance decomposition
   `Pφ² = Pφ̃² + P(φ - φ̃)²`, the Cramér–Rao supremum over submodels, the mean, the quantile and
   the median model, the efficient influence function `Ĩ⁻¹ ℓ̃` of `θ` in a semiparametric model,
   the symmetric-location and partially linear efficient scores, and least favourable submodels.
4. **Lower bounds.** Regularity along paths, asymptotic linearity, the identification of the
   influence function of a regular asymptotically linear estimator, the convolution and local
   asymptotic minimax theorems for linear tangent sets, efficiency as asymptotic linearity in the
   efficient influence function, and the semiparametric convolution bound.
5. **Efficient estimation.** Sample splitting, cross-fitted averages and the cross-fitting lemma
   with no fold-size condition, the one-step theorem with data splitting, adaptive estimation of
   a centre of symmetry, and the identification of the partially linear coefficient.
6. **Missing data.** Missingness at random and completely at random, the observed-data density,
   ignorability for likelihood and Bayesian inference, the augmented inverse-probability-weighted
   estimating function and its mixed-bias identity, identification and the efficient influence
   function of a missing mean, and its cross-fitted estimator.
7. **EM.** The observed-data likelihood at fixed observed data, the EM criterion `Q`, the EM
   inequality and monotonicity, stationarity of fixed points, Fisher's identity, Louis's formula,
   the derivative of the EM map, the fractions of missing information and local linear
   convergence.
8. **Multiple imputation.** The law of total variance for mixtures and for nested σ-algebras,
   the posterior as a mixture over the posterior predictive law, and the exact moments of the
   combined estimate and of Rubin's total variance, scalar and vector.

The numbers are those of the layers below, and `k.n` names subsection `n` of Layer `k`.

**Not owned here.** The following are used, not built:
- convergence in probability and in law on varying probability spaces, boundedness in
  probability along a filter, Le Cam's first and third lemmas, differentiability in quadratic
  mean of parametric models and of location families with its local asymptotic normality, the
  asymptotic representation theorem, the convolution and local asymptotic minimax theorems for
  Gaussian shift limits with Anderson's lemma, and the multivariate central limit theorem: these
  belong to MathematicalStatisticsAsymptotic, and the exact list is under
  [Exact supplier contracts](#from-mathematicalstatisticsasymptotic);
- i.i.d. families, the weak law of large numbers, Slutsky's lemma, the `o_P` algebra and
  contiguity basics:
  [MathematicalStatisticsFoundations](../MathematicalStatisticsFoundations/README.md),
  8.2–8.6;
- Z-estimator theory beyond the monotone `√n`-consistency lemma of 5.3, and every empirical-process
  result. Nothing in this roadmap uses a Donsker class: the cross-fitting lemma replaces the
  Donsker condition by sample splitting, and the one-step theorem of 5.2 uses splitting in the
  same way.

Every result that is not listed in a layer belongs to the
[boundary list](#beyond-this-roadmap-a-roadmap-for-a-roadmap-do-not-implement).

## Conventions

These are fixed for every target. A statement that departs from them is a different target.

- **Namespace.** The implementation is in the namespace TauCeti, with `MeasureTheory` and
  `ProbabilityTheory` opened. `Suggested.lean` states the prototypes in the namespace
  `TauCetiRoadmap.MathematicalStatisticsSemiparametric`.
- **Scores live in `Lp ℝ 2 P`.** For a probability measure `P` on `X`, a score, an influence
  function and a nuisance score are elements of Mathlib's `Lp ℝ 2 P`, with its inner product
  `⟪f, g⟫ = ∫ f g dP`. `L²₀(P)` is `meanZeroL2 P := (span ℝ {Lp.const 2 P 1})ᗮ`. A function
  `g : X → ℝ` with `MemLp g 2 P` enters through `MemLp.toLp`; statements that need a pointwise
  function coerce the `Lp` element back, and all pointwise identities are `P`-a.e.
- **Tangent spaces are closed submodules.** For a set `T ⊆ Lp ℝ 2 P`,
  `tangentSpace P T : ClosedSubmodule ℝ (Lp ℝ 2 P)` is the closure of `span ℝ T`. Projections are
  Mathlib's `Submodule.starProjection` of `(tangentSpace P T).toSubmodule`; the instance
  `Submodule.HasOrthogonalProjection` comes from completeness of a closed submodule of a Hilbert
  space.
- **Paths.** A path is `Q : ℝ → Measure X` with `Q 0 = P`, each `Q t` a probability measure. It
  is differentiable with score `g` relative to a σ-finite `ν` dominating every `Q t`
  (`HasPathScore ν Q g`) when
  `t⁻¹ ‖√q_t - √q_0 - (t/2) g √q_0‖_{L²(ν)} → 0` as `t ↓ 0`, with `q_t` the real Radon–Nikodym
  derivative of `Q t` with respect to `ν` and the norm Mathlib's `eLpNorm` in `ℝ≥0∞`. The
  one-sided limit is van der Vaart's (25.13), p. 362. With `eLpNorm` a remainder that is not
  square integrable has infinite norm, so no junk value of a Bochner integral can make it small.
  Values of `Q t` for `t < 0` play no role.
- **Tangent sets are path families.** A tangent set is the range of the scores of a
  `PathFamily 𝓜 P ν ι`: paths `path i` through `P`, each in the model `𝓜 : Set (Measure X)` for
  small `t ≥ 0`, with scores `score i`. Pathwise derivatives, regularity and the lower bounds are
  relative to a path family, as in van der Vaart, §25.3, where the tangent set is any set of scores
  of chosen submodels.
- **Parameters along paths.** A Euclidean parameter is read along the paths as
  `value : ι → ℝ → EuclideanSpace ℝ (Fin k)`, with `value i t = ψ (path i t)` for a functional
  `ψ` on the model; the lower bounds only use these values. Pathwise derivatives are continuous
  linear maps `ψ' : Lp ℝ 2 P →L[ℝ] EuclideanSpace ℝ (Fin k)` and the derivative along a path is
  one-sided, `HasDerivWithinAt (value i) (ψ' (score i)) (Ici 0) 0`.
- **Samples.** A sample of size `n` is `x : Fin n → X` with law `Measure.pi (fun _ ↦ P)`. Local
  alternatives along a path are the product laws of `path i (1/√n)`. An estimator sequence is
  `T : ∀ n, (Fin n → X) → EuclideanSpace ℝ (Fin k)`, measurable for every `n`. For results on a
  sequence of random variables on one probability space, the first `n` of an i.i.d. sequence are
  used, as in Foundations.
- **Convergence.** Convergence in probability on varying spaces is `TendstoInProbability μ X l c` of
  MathematicalStatisticsAsymptotic 1.1: for every `ε > 0`, `μ i {ω | ε ≤ dist (X i ω) c} → 0` along
  `l`, with sets measured by the outer measure. Asymptotic linearity at `P` with influence function
  `φ` is `TendstoInProbability (P^n) (√n (Tₙ - θ) - n^{-1/2} Σ φ(xᵢ)) atTop 0`. Convergence in law
  is Mathlib's `TendstoInDistribution`; on one probability space convergence in probability is
  Mathlib's `TendstoInMeasure`.
- **Gaussian laws and convolution.** `N(0, Σ)` is Mathlib's `multivariateGaussian 0 Σ`, and
  the convolution `L = N(0, Σ) * M` is Mathlib's `Measure.conv`.
- **Risks are lower integrals.** In the local asymptotic minimax theorem risks are
  `∫⁻ ENNReal.ofReal (ℓ x)`, so an unbounded loss with infinite risk is not a junk `0`.
- **Missing data.** One full observation is `w = (r, x, y) : Bool × X × ℝ`, with `r = true`
  when the response is observed. The observed part is `observe w = (r, x, if r then y else 0)`.
  Missingness at random with propensity `π : X → ℝ` is the set-function identity of 6.1, not a
  statement about conditional probabilities given null events.
- **EM at fixed observed data.** The observed data are fixed throughout Layer 7. The missing
  part `z` ranges over a measurable space `Z` with a σ-finite reference measure `ρ`, the
  parameter over a finite-dimensional real inner product space `E`, and the complete-data
  density at the observed data is `f : E → Z → ℝ`. The observed likelihood is `∫ f θ dρ`.
- **Multiple imputation at fixed observed data.** Layer 8 fixes the observed data. The
  complete-data posterior of `θ` is a Markov kernel `κ : Kernel M ℝ` from the missing data and
  the posterior predictive law of the missing data is `ν : Measure M`; `κ ∘ₘ ν` is then the
  observed-data posterior (8.2). The between-imputation variance has divisor `D - 1`.
- **Locators** are `(Author, Theorem, printed page)` in the editions listed under
  [References](#references). A locator marked *by the same argument* names the theorem whose
  proof the target follows when the hypotheses differ from those printed.

## Exact supplier contracts

### From Mathlib

- **Hilbert spaces:** `Lp`, `Lp.const`, `MemLp.toLp`, `eLpNorm`, `ClosedSubmodule`,
  `Submodule.topologicalClosure`, `Submodule.orthogonal` (`ᗮ`), `Submodule.starProjection`,
  `Submodule.norm_sq_eq_add_norm_sq_projection`, `InnerProductSpace.toDual`,
  `ContinuousLinearMap.adjoint`, `ContinuousLinearMap.IsPositive`, `Ring.inverse`, and
  `Lp.compMeasurePreservingₗᵢ` (`Mathlib/MeasureTheory/Function/LpSpace/Basic.lean` and its
  composition file); density of simple functions `Lp.simpleFunc.isDenseEmbedding`
  (`Mathlib/MeasureTheory/Function/SimpleFuncDenseLp.lean`) and of bounded continuous functions
  `BoundedContinuousFunction.toLp_denseRange`
  (`Mathlib/MeasureTheory/Function/ContinuousMapDense.lean`).
- **Conditional expectation:** `condExp` (`μ[f | m]`), `condExpL2`, `lpMeas`,
  `condExp_condExp_of_le`, `setIntegral_condExp`, `condExp_mul_of_stronglyMeasurable_left`,
  `condVar` (`Var[X; μ | m]`), `condVar_ae_eq_condExp_sq_sub_sq_condExp` and
  `integral_condVar_add_variance_condExp` (`Mathlib/Probability/CondVar.lean`), `condDistrib`,
  `ProbabilityTheory.cond` (`μ[|s]`), `CondIndepFun`.
- **Measures and kernels:** `Measure.withDensity`, `Measure.rnDeriv`, `Measure.map`,
  `Measure.pi`, `Measure.prod`, `Measure.dirac`, `Measure.bind` (`κ ∘ₘ ν`), `Kernel.comp`
  (`∘ₖ`), `Kernel.prod` (`×ₖ`), `Kernel.id`, `IsMarkovKernel`, `StandardBorelSpace`,
  `Measurable.measurePreserving`.
- **Probability:** `iIndepFun`, `variance`, `covarianceBilin` and `covarianceOperator`
  (`Mathlib/Probability/Moments/CovarianceBilin.lean`), `multivariateGaussian`, `Measure.conv`,
  `TendstoInMeasure`, `TendstoInDistribution`
  (`Mathlib/MeasureTheory/Function/ConvergenceInDistribution.lean`).
- **Divergence:** `klDiv`, `llr`, `toReal_klDiv` and `integral_llr_add_sub_measure_univ_nonneg`
  (`Mathlib/InformationTheory/KullbackLeibler/Basic.lean`).
- **Calculus and spectra:** `HasDerivWithinAt`, `HasFDerivAt`, `gradient` and `HasGradientAt`,
  `ContDiffOn`, `hasFDerivAt_integral_of_dominated_of_fderiv_le`,
  `hasDerivAt_integral_of_dominated_loc_of_deriv_le`, `spectrum`, `spectralRadius` and Gelfand's
  formula `spectrum.pow_nnnorm_pow_one_div_tendsto_nhds_spectralRadius`
  (`Mathlib/Analysis/Normed/Algebra/GelfandFormula.lean`), `Real.tanh`, `Matrix.PosDef`,
  `Matrix.PosSemidef`.

### From Tau Ceti

- **Quantiles:** `MeasureTheory.Measure.quantile` with `quantile_def` and
  `quantile_eq_of_le_cdf_iff` (`TauCeti/Probability/Quantile.lean`), for 3.3.
- **Sample means:** `TauCeti.integral_norm_finiteMean_sub_sq` and `integral_finiteMean_sub_sq`
  (`TauCeti/Probability/Moments/SampleMean.lean`), the mean-square error of an average of
  pairwise independent variables, for 8.3.

### From MathematicalStatisticsFoundations

[MathematicalStatisticsFoundations](../MathematicalStatisticsFoundations/README.md) supplies:
- 8.3: the algebra of convergence in probability, including `O_P(1) · o_P(1) = o_P(1)`;
- 8.4: Slutsky's lemma without separability;
- 8.5: `IsIndependentIdenticallyDistributed`, the law of `(X 0, …, X (n-1))` as `Measure.pi`,
  and the weak law of large numbers;
- 8.6: contiguity of sequences of laws and the transfer of convergence in probability under
  contiguity.

`Suggested.lean` carries a local copy of `IsIndependentIdenticallyDistributed`.

### From MathematicalStatisticsAsymptotic

MathematicalStatisticsAsymptotic supplies exactly the following, and nothing else is used:
- **Conventions** (1.1): `TendstoInProbability` and `IsBoundedInProbabilityAlong` on varying
  probability spaces along a filter. `Suggested.lean` carries local copies.
- **Contiguity** (7.1): Le Cam's first lemma (contiguity from the limit laws of the likelihood
  ratios), applied to log-likelihood ratios converging in law to `N(-σ²/2, σ²)`, whose
  exponential has mean `1`.
- **Le Cam's third lemma** (7.2), Gaussian form: joint convergence of `(Sₙ, log dQₙ/dPₙ)` to a
  Gaussian `(S, Λ)` with `Λ ~ N(-σ²/2, σ²)` under `Pₙ` gives `Sₙ → S + Cov(S, Λ)` under `Qₙ`.
- **Quadratic-mean differentiability** (7.3): differentiability in quadratic mean of parametric
  densities within a set of parameters, with the criterion of van der Vaart, Lemma 7.6, p. 95, and
  its consequence for location families `η(x - θ)` with `η` absolutely continuous of finite Fisher
  information (van der Vaart, Example 7.8, p. 96).
- **The asymptotic representation theorem** (7.4) for sequences of experiments `(Qₙ,h : h ∈ ℝᵐ)`
  that are locally asymptotically normal at each fixed `h`, with the limit `N(h, I⁻¹)` (van der
  Vaart, Theorem 7.10, p. 98, whose proof uses each `h` separately), and the two limit-experiment
  propositions of 7.5: the null law of an equivariant-in-law randomized estimator of `Ah` contains
  `N(0, A I⁻¹ Aᵀ)` as a convolution factor (van der Vaart, Proposition 8.4, p. 113), and the maximum
  risk of a randomized estimator of `Ah` under a bowl-shaped loss is at least the risk of `AX`
  (Proposition 8.6, p. 113), with Anderson's lemma (Lemma 8.5, p. 113).
- **The multivariate central limit theorem** (1.2) for i.i.d. vectors in `EuclideanSpace ℝ (Fin k)`.

## How to read the build

Layer 1 is Hilbert-space geometry and nothing else: every information bound of the roadmap is a
norm of a projection computed there. Layer 2 turns paths of measures into elements of `L²₀(P)` and
proves the one analytic fact that all later asymptotics rest on, local asymptotic normality along
a single path. Layer 3 identifies influence functions as the elements of `L²` whose inner
products with scores give the pathwise derivative; the efficient one is the projection onto the
tangent space. Layer 4 reduces the semiparametric lower bounds to the Gaussian shift limit
experiments of MathematicalStatisticsAsymptotic, by choosing finitely many orthonormal scores in a
linear tangent set and letting them fill the tangent space. Layer 5 constructs estimators that
attain the bounds; its only probabilistic tool beyond the weak law is conditional Chebyshev on
an independent fold, which is what sample splitting buys. Layers 6–8 are missing data. Layer 6
applies Layers 1–5 to the mean of a response missing at random. Layers 7 and 8 work at fixed
observed data and need only Layer 1 and Mathlib.

The layers are in build order: each needs only earlier layers and the suppliers. Layers 7 and 8
need nothing from Layers 2–6 and may be built first.

## Layer 1: Hilbert geometry of scores

### 1.1 Mean-zero `L²` and constants

- `meanZeroL2 P` (Conventions), with `mem_meanZeroL2_iff : f ∈ meanZeroL2 P ↔ ∫ f dP = 0`.
- `L²(P) = span {1} ⊕ L²₀(P)`, the projection onto `L²₀(P)` is `f ↦ f - ∫ f dP`, and
  `‖f - ∫ f dP‖² = Var_P f`.
- Bounded measurable mean-zero functions are dense in `L²₀(P)`; on a topological space with a
  finite Borel measure that is inner regular for closed sets (Mathlib's hypotheses of
  `BoundedContinuousFunction.toLp_denseRange`), bounded continuous mean-zero functions are dense.

These are the Hilbert-space facts of van der Vaart, §25.2, pp. 360–362.

*Needs:* Mathlib `Lp.const`, `Submodule.orthogonal`, `Lp.simpleFunc.isDenseEmbedding`,
`BoundedContinuousFunction.toLp_denseRange`.

### 1.2 Tangent spaces

- `tangentSpace P T` (Conventions). It is monotone in `T`, equals `T` when `T` is a closed
  submodule, and `tangentSpace P T ≤ meanZeroL2 P` when `T ⊆ meanZeroL2 P`.
- `tangentSpace P (T ∪ T')` is the closure of `tangentSpace P T + tangentSpace P T'`; if the two
  are orthogonal it is their sum, and the projections add.

*Needs:* 1.1; Mathlib `ClosedSubmodule`, `Submodule.topologicalClosure`.

### 1.3 Efficient scores and information

- `efficientScore P N ℓ = ℓ - Π_N ℓ`, with `Π_N` the projection onto `tangentSpace P N`: the
  residual of `ℓ` after projection onto the nuisance tangent space. It is orthogonal to `N`, and
  `efficientScore P N ℓ = ℓ` iff `ℓ ⊥ N`.
- `informationMatrix P ℓ` and `efficientInformationMatrix P N ℓ`, the Gram matrices of `ℓ` and of
  the efficient scores.
- `posSemidef_informationMatrix_sub_efficient`: `I - Ĩ` is positive semidefinite, and `Ĩ = I`
  iff every coordinate of `ℓ` is orthogonal to `N`. This is the algebraic form of the
  adaptation criterion (van der Vaart, §25.4, p. 369).
- `posSemidef_efficientInformationMatrix_sub_of_subset`: `N ⊆ N'` gives `Ĩ_N - Ĩ_{N'}` positive
  semidefinite.
- `Ĩ` is positive definite iff the efficient scores are linearly independent in `L²`.

*Needs:* 1.2; Mathlib `Submodule.starProjection`, `Submodule.norm_sq_eq_add_norm_sq_projection`,
`Matrix.PosSemidef`.

**Checks.**

- `efficientScore`: on `X = {0, 1, 2}` with the uniform law, `ℓ = (1, 0, -1)` and
  `N = {(1, -1, 0)}`: `⟪ℓ, n⟫ = 1/3`, `‖n‖² = 2/3`, so `Π_N ℓ = (1/2, -1/2, 0)`,
  `ℓ̃ = (1/2, 1/2, -1)`, `Ĩ = 1/2` and `I = 2/3`; `I - Ĩ = 1/6 = ⟪ℓ, n⟫²/‖n‖²`.
- `efficientScore`: with `N = {(1, -2, 1)}` instead, `⟪ℓ, n⟫ = 0`, so `ℓ̃ = ℓ` and `Ĩ = I`: an
  adaptive direction.
- `posSemidef_efficientInformationMatrix_sub_of_subset`: with `N' = {(1, -1, 0), (1, -2, 1)}`,
  which spans `L²₀`, `ℓ̃ = 0` and `Ĩ = 0 ≤ 1/2`.

### 1.4 The conditional expectation operator and score operators

- `pullbackL2 η m hm : Lp ℝ 2 (η.map m) →L[ℝ] Lp ℝ 2 η`, composition with a measurable map,
  an isometry by Mathlib's `Lp.compMeasurePreservingₗᵢ`.
- `condExpOperator η m hm := (pullbackL2 η m hm)†`, and `pullbackL2_condExpOperator_ae_eq`:
  composed with `m` it is `η[b | σ(m)]` a.e. It maps `L²₀(η)` onto `L²₀(η.map m)`, is a
  contraction, and is onto `L²(η.map m)` (its composition with the pullback is the identity).
- `starProjection_closure_range_eq`: for a continuous linear `A : H → L²(P)` from a real Hilbert
  space with `A† A` invertible, the projection onto `tangentSpace P (range A)` is
  `A (A† A)⁻¹ A†` (van der Vaart, §25.2, p. 362). Under invertibility the range of `A` is closed.
- `range (A†)ᗮ = ker A` and `(range A)ᗮ = ker A†`.

The adjoint form avoids a separate construction of conditional expectation on the image space:
`condExpOperator` reads `η[b | σ(m)]` on the sample space of `m`, which is what the
information-loss lemma 2.2 needs.

*Needs:* 1.1; Mathlib `Lp.compMeasurePreservingₗᵢ`, `ContinuousLinearMap.adjoint`, `condExp`,
`condExpL2`, `setIntegral_condExp`.

**Checks.**

- `condExpOperator`: `Y = {0, 1, 2}` uniform, `m y = 1{y ≥ 1}` and `b = (0, 1, 3)`: the image law
  gives mass `1/3` to `0` and `2/3` to `1`, and `condExpOperator b = (0 at 0, 2 at 1)`; its pullback
  is `(0, 2, 2)`, which is `η[b | σ(m)]`.
- `starProjection_closure_range_eq`: `H = ℝ`, `A a = a s` with `s ≠ 0`: `A† A = ‖s‖²` and the
  formula is the rank-one projection `f ↦ ⟪s, f⟫ s / ‖s‖²`.

### Dependencies

Mathlib only.

## Layer 2: differentiable paths

### 2.1 Path scores

- `HasPathScore ν Q g` (Conventions).
- `HasPathScore.memLp_integral_eq_zero`: a measurable path score at `P = Q 0` is in `L²(P)` and
  has mean zero (van der Vaart, Lemma 25.14, p. 363, first assertion). Route: the remainder is
  in `L²(ν)` for small `t`, and so are `√q_t` and `√q_0`, so `g √q_0 ∈ L²(ν)`; mean zero follows
  from `∫ (√q_t - √q_0)(√q_t + √q_0) dν = 0`, dividing by `t`.
- `hasPathScore_iff_of_absolutelyContinuous`: if every `Q t` is absolutely continuous with
  respect to both `ν` and `ν'`, the path scores relative to `ν` and `ν'` coincide. Route: pass
  to `ν + ν'` and use the chain rule for Radon–Nikodym derivatives.
- Uniqueness: two path scores of one path agree `P`-a.e.
- **Parametric paths.** If `p : EuclideanSpace ℝ (Fin k) → X → ℝ` is differentiable in quadratic
  mean at `θ` within `s` with score `ℓ̇` relative to `ν` (MathematicalStatisticsAsymptotic 7.3) and
  `θ + t a ∈ s` for `0 ≤ t < ε`, then `t ↦ ν.withDensity (p (θ + t a))` has path score `⟪a, ℓ̇⟫`
  relative to `ν`.
- **Location paths.** If `η` is a probability density, absolutely continuous with finite Fisher
  information `I_η = ∫ η'²/η`, then `t ↦ locationLaw η (θ + t)` has path score
  `-(η'/η)(x - θ)` relative to Lebesgue measure, with `η'/η := 0` where `η = 0`. This is the
  consumed location-family QMD of MathematicalStatisticsAsymptotic 7.3 (van der Vaart, Example 7.8,
  p. 96) read through the previous item.

*Needs:* Layer 1; Mathlib `Measure.rnDeriv`, `eLpNorm`; MathematicalStatisticsAsymptotic 7.3
(quadratic-mean differentiability and location QMD).

**Checks.**

- `HasPathScore`: the normal location path `Q t = N(t, 1)` relative to Lebesgue measure has
  score `g x = x`.
- `HasPathScore`: the path `Q t = Uniform[0, 1 + t]` has no score: on `[0, 1]` the difference
  `√q_t - √q_0` is `(1 + t)^{-1/2} - 1 ≈ -t/2`, and on `(1, 1 + t]` it is `(1 + t)^{-1/2} ≈ 1`,
  so the remainder has `L²` norm of order `√t` and `t⁻¹` times it diverges for every `g`.
- `HasPathScore.memLp_integral_eq_zero`: for `N(t, 1)`, `∫ x dN(0, 1) = 0` and
  `∫ x² dN(0, 1) = 1 < ∞`.

### 2.2 Constructions of paths

- `tiltPath P g C t`: the bounded tilt `dP_t = (1 + t g) dP` for `|t| C < 1`, and `P` otherwise.
  `hasPathScore_tiltPath`: for measurable `g` with `|g| ≤ C` and `∫ g dP = 0`, every `tiltPath`
  is a probability measure and the path has score `g` relative to `P` (van der Vaart, Example
  25.15, pp. 363–364).
- `exists_hasPathScore_of_mem_meanZeroL2`: every `g ∈ L²₀(P)` is the score of a path
  `dP_t = c(t) k(t g) dP` with `k(x) = 2 / (1 + e^{-2x})` and `c(t)` the normalizing constant
  (van der Vaart, Example 25.16, p. 364). Route: `0 < k < 2`, `k(0) = k'(0) = 1`, and `k'/k`
  takes values in `(0, 2)`, so the remainder is dominated by a multiple of `g² dP`, and
  dominated convergence applies.
- `hasPathScore_map`: if `Q` is a path on `Y` through `η` with score `b`, and `m : Y → X` is
  measurable, then `t ↦ (Q t).map m` has score `condExpOperator η m hm b`, relative to any
  σ-finite `ν'` dominating the image laws (van der Vaart, Lemma 25.34, p. 375). This is the
  information-loss lemma behind every missing-data tangent space.
- Paths in a product: if `t ↦ Q₁ t` and `t ↦ Q₂ t` have scores `g₁`, `g₂`, then
  `t ↦ (Q₁ t).prod (Q₂ t)` has score `g₁ ⊗ 1 + 1 ⊗ g₂`.

*Needs:* 2.1, 1.4; Mathlib `Measure.withDensity`,
`hasDerivAt_integral_of_dominated_loc_of_deriv_le`.

**Checks.**

- `tiltPath`: `P` uniform on `[0, 1]`, `g x = 2x - 1`, `C = 1`: for `|t| < 1` the density
  `1 + t(2x - 1)` is positive and integrates to `1`; at `t = 1` the cut-off returns `P`, although
  `2x` is still a density; the score is unaffected, since only small `t` matter.
- `exists_hasPathScore_of_mem_meanZeroL2`: `k(0) = 1`, `k'(x) = 4e^{-2x}/(1 + e^{-2x})²` gives
  `k'(0) = 1`, and `k'/k = 2e^{-2x}/(1 + e^{-2x}) ∈ (0, 2)`.
- `hasPathScore_map`: for `Q t = N(t, 1) ⊗ N(0, 1)` on `ℝ²` and `m (y₁, y₂) = y₁ + y₂`, the image
  path is `N(t, 2)` with score `x/2`, and `E[Y₁ | Y₁ + Y₂] = (Y₁ + Y₂)/2`.

### 2.3 Path families and local asymptotic normality along a path

- `PathFamily 𝓜 P ν ι` (Conventions), with the probability-measure field an instance.
- `tendstoInProbabilityZero_logLikelihoodRatio_path`: for a path with score `g` relative to `ν`,
  under `P^n`,
  `Σᵢ log (dQ_{1/√n}/dP)(xᵢ) = n^{-1/2} Σᵢ g(xᵢ) - ‖g‖²/2 + o_P(1)` (van der Vaart, Lemma 25.14,
  p. 363). The Radon–Nikodym derivative is that of `Q t` with respect to `P` (of its absolutely
  continuous part). Route: QMD gives `P(q_t = 0) = o(t²)`, so with probability tending to one no
  factor vanishes and Lean's `log 0 = 0` is never used; the expansion is that of van der Vaart,
  Theorem 7.2, p. 94, run along `t = 1/√n`.
- Contiguity: `P^n` and `Q_{1/√n}^n` are mutually contiguous, from the previous item, the central
  limit theorem and Le Cam's first lemma (MathematicalStatisticsAsymptotic 7.1).
- Joint convergence: for `φ ∈ L²₀(P)`, under `P^n` the pair
  `(n^{-1/2} Σ φ(xᵢ), log dQ^n_{1/√n}/dP^n)` converges in law to a Gaussian with covariance
  `⟪φ, g⟫`, so by Le Cam's third lemma `n^{-1/2} Σ φ(xᵢ) → N(⟪φ, g⟫, ‖φ‖²)` under
  `Q^n_{1/√n}`.

*Needs:* 2.1–2.2; Foundations 8.3–8.6; MathematicalStatisticsAsymptotic 7.1 and 7.2 (Le Cam's
first and third lemmas) and 1.2 (multivariate central limit theorem).

**Checks.**

- `tendstoInProbabilityZero_logLikelihoodRatio_path`: for `N(t, 1)` the log-likelihood ratio at
  `t = 1/√n` is `n^{-1/2} Σ xᵢ - 1/2` exactly, with `‖g‖² = 1`: the remainder is `0`.
- Joint convergence: for `N(t, 1)` and `φ x = x`, `n^{-1/2} Σ xᵢ ~ N(1, 1)` exactly under
  `N(1/√n, 1)^n`, matching `⟪φ, g⟫ = 1`.

### Dependencies

Layer 1; Foundations 8.3–8.6; MathematicalStatisticsAsymptotic as listed.

## Layer 3: pathwise differentiability and efficient influence functions

### 3.1 Influence functions and the canonical gradient

- `HasPathwiseDerivative F value ψ'` (Conventions).
- `IsInfluenceFunction F ψ' φ`: `ψ' (score i) = (⟪φ j, score i⟫)ⱼ` for every path; then this
  identity holds on all of `tangentSpace P (range score)`, by continuity.
- `efficientInfluence F ψ' j`: the Riesz representer of the `j`-th coordinate of `ψ'`,
  projected onto the tangent space. `efficientCovariance F ψ'` is its Gram matrix.
- `isInfluenceFunction_iff_starProjection`: `φ` is an influence function iff each `φ j` projects
  onto `efficientInfluence F ψ' j`. In particular the efficient influence function is the unique
  influence function in the tangent space (the canonical gradient), and it is an influence
  function.
- `norm_sq_eq_efficientInfluence_add`: for every influence function,
  `‖φ j‖² = ‖φ̃ j‖² + ‖φ j - φ̃ j‖²`, and `Pφφᵀ - Pφ̃φ̃ᵀ` is positive semidefinite.
- `isLUB_cramerRao_efficientInfluence`: for `k = 1` and a tangent set with a nonzero score,
  `‖φ̃‖²` is the least upper bound of `⟪φ̃, g⟫²/‖g‖²` over nonzero `g` in the tangent space, the
  Cramér–Rao bounds of the one-dimensional submodels (van der Vaart, Lemma 25.19, p. 365). Without
  a nonzero score the set is empty and has no least upper bound in `ℝ`.

*Needs:* Layers 1–2; Mathlib `InnerProductSpace.toDual`.

**Checks.**

- `isInfluenceFunction_iff_starProjection`: for the bounded tilts of a two-point law
  `P = (1 - p, p)` on `{0, 1}`, the tangent space is all of `L²₀`, spanned by `x - p`, and the
  mean `ψ(P) = p` has `ψ'(g) = ⟪x, g⟫`; `x` and `x - p` are influence functions, and only
  `x - p` is in the tangent space.
- `norm_sq_eq_efficientInfluence_add`: in that example `‖x‖² = p` and `‖x - p‖² = p(1 - p)`, and
  `p = p(1 - p) + p²`, the last term being `‖p‖²`.

### 3.2 Two calculus rules

- **Chain rule.** If `ψ'` is a pathwise derivative of `value` and `h : ℝᵏ → ℝᵐ` is
  differentiable at the common value `θ = value i 0` with derivative `Dh`, then `Dh ∘ ψ'` is a
  pathwise derivative of `h ∘ value`, with efficient influence function `Dh φ̃`.
- **Score operators.** For a model parametrized by a Hilbert space direction `b ∈ H` with score
  operator `A : H →L L²(P)`, a parameter with derivative `b ↦ ⟪χ, b⟫_H` is pathwise
  differentiable relative to `range A` iff `χ ∈ range A†`, and then the efficient influence
  function is the `ψ̃` with `A† ψ̃ = χ` in `closure (range A)`; if `χ = A† A b₀` then `ψ̃ = A b₀`
  (van der Vaart, Theorem 25.31, p. 373). With `A† A` invertible this is
  `ψ̃ = A (A† A)⁻¹ χ`, by 1.4.

*Needs:* 3.1, 1.4.

### 3.3 The mean, the quantile and the median model

- `hasDerivAt_integral_tiltPath`: for bounded measurable `f`, the mean `P f` along bounded tilts
  has derivative `⟪f - P f, g⟫`, so the canonical gradient in the nonparametric model is
  `f - P f` (van der Vaart, Example 25.24, p. 368). For `f ∈ L²(P)` the same holds along all
  bounded tilts, since `∫ f (1 + t g) dP = P f + t ⟪f, g⟫`.
- `hasDerivAt_quantile_tiltPath`: if `P` has a density `f` continuous and positive at
  `q = P.quantile p`, `0 < p < 1`, then along bounded tilts the quantile has derivative
  `∫ (p - 1{x ≤ q}) g dP / f(q)`; the canonical gradient is `(p - 1{x ≤ q})/f(q)`, with variance
  `p(1 - p)/f(q)²`. Route: the tilted distribution function is
  `F_t(x) = F(x) + t ∫_{-∞}^x g dP`, strictly increasing near `q` because `f ≥ f(q)/2` near `q`
  and `1 + t g ≥ 1 - |t| C`, so `F_t(q_t) = p` determines `q_t` (Tau Ceti
  `quantile_eq_of_le_cdf_iff`), and `(q_t - q) f(q) (1 + o(1)) = -t ∫_{-∞}^{q_t} g dP`.
- **The median model.** In the model of laws on `ℝ` with a density that is continuous on an open
  neighbourhood of its median `m` and positive at `m`, the median is pathwise differentiable
  relative to the bounded continuous tilts, with efficient influence function
  `(1/2 - 1{x ≤ m})/f(m)` and information bound `4 f(m)²`. Each bounded continuous tilt stays in
  the model for small `t ≥ 0`: the tilted density `(1 + t g) f` is continuous on the same
  neighbourhood `U` of `m`, and by `hasDerivAt_quantile_tiltPath` the tilted median `m_t` tends
  to `m`, so `m_t ∈ U` and `f(m_t) > 0` for small `t`. Continuity at the median alone does not
  suffice: a tilt can move the median onto a jump of `f` accumulating at `m`. The bounded
  continuous mean-zero functions are dense in `L²₀(P)` (1.1), so the tangent space is `L²₀(P)`
  and the canonical gradient is the efficient influence function. Written as a location model
  `η(x - θ)` with `η` unknown, ranging over densities with median zero that are continuous near
  `0` and positive at `0`, this is the information bound `4 η(0)²` for `θ`. With `η` known and
  of finite Fisher information `I_η`, the parametric location model is a submodel and its bound
  `I_η ≥ 4 η(0)²` is a different target (3.4, 5.3).

*Needs:* 3.1, 2.2; Tau Ceti `Measure.quantile`.

**Checks.**

- `hasDerivAt_quantile_tiltPath`: for `N(0, 1)` and `p = 1/2`, `f(0) = 1/√(2π)` and the variance
  bound is `(1/4) · 2π = π/2 ≈ 1.5708`; the information `4 f(0)² = 2/π ≈ 0.6366` is below the
  location information `1` of the normal family, as it must be, since the median model contains
  the normal location model.
- `hasDerivAt_integral_tiltPath`: for `f x = x²` under `N(0, 1)` the bound is
  `Var(X²) = 2`.

### 3.4 Semiparametric models: the efficient influence function of `θ`

- `efficientInfluence_semiparametric`: let every path `i` have score `aᵢᵀ ℓ̇ + gᵢ` with
  `gᵢ ∈ N` and move the parameter to `θ + t aᵢ`, let the scores span the same closed subspace as
  `ℓ̇₁, …, ℓ̇ₖ` and `N`, and let `Ĩ` be positive definite. Then the parameter is pathwise
  differentiable, with efficient influence function `Ĩ⁻¹ ℓ̃` (van der Vaart, Lemma 25.25,
  p. 369). Route: `Π_{N^⊥}` of a score is `Σ aᵢⱼ ℓ̃ⱼ`, and positive definiteness of `Ĩ`
  recovers `aᵢ` from it; the derivative `h ↦ Ĩ⁻¹ ⟪ℓ̃, h⟫` is continuous.
- **Symmetric location** (van der Vaart, Example 25.27, p. 370): in the model `η(x - θ)` with
  `η` symmetric, absolutely continuous, of finite Fisher information, the nuisance scores are
  even functions of `x - θ` and the location score `-(η'/η)(x - θ)` is odd, so they are
  orthogonal: the efficient score is the ordinary score and `Ĩ = I_η`. Route: reflection
  `x ↦ 2θ - x` preserves `locationLaw η θ`, so even and odd functions are orthogonal; the
  nuisance paths are bounded even tilts.
- **Partially linear regression.** Let `(D, X, Y)` with `D ∈ ℝᵈ` satisfy
  `Y = Dᵀβ + g(X) + ε`, `E[ε | D, X] = 0`, and let `ε` have, given `(D, X)`, a conditional
  density `h(e | D, X)` absolutely continuous in `e` with `ρ = -∂ₑ log h` and
  `E[‖D‖² ρ²] < ∞`, `E ρ² < ∞`, and homoscedastic `E[ε² | D, X] = σ² ∈ (0, ∞)`. In the model that
  imposes only the conditional mean restriction, the nuisance scores are
  `{a(D, X) : E a = 0}`, `{b : E[b | D, X] = 0, E[ε b | D, X] = 0}` and `{k(X) ρ}` (changes of the
  law of `(D, X)`, of the conditional law of `ε`, and of `g`), and the score for `β` is `D ρ`.
  Then the efficient score is `ℓ̃ = ε V/σ²` with `V = D - E[D | X]`, `Ĩ = Q/σ²` with
  `Q = E[V Vᵀ]`, and for `Q` positive definite the efficient influence function is `Q⁻¹ V ε` with
  covariance `σ² Q⁻¹` (Bickel–Klaassen–Ritov–Wellner, Example 5, pp. 107–108, partial splines;
  van der Vaart, §25.11.3, p. 415). Route, exact: `D ρ = V ρ + E[D | X] ρ` with the second term a
  `k(X) ρ` score; `ρ = ε/σ² + r` with `E[r | D, X] = 0` and `E[ε r | D, X] = 1 - 1 = 0`, using
  `E[ε ρ | D, X] = 1` (integration by parts) and homoscedasticity, so `V r` is a `b` score; and
  `ε V/σ²` is orthogonal to all three sets, the last because `E[V | X] = 0`. The paths are bounded
  tilts for `a` and `b` (a tilt by `b` keeps `E[ε | D, X] = 0` because `E[ε b | D, X] = 0`) and
  conditional location shifts of `ε` by `t k(X)` and `t aᵀD`, whose QMD is the location-family QMD
  of 2.1 applied conditionally on `(D, X)` and integrated by dominated convergence, with
  `E[‖D‖² ρ²] < ∞` the dominating bound.

*Needs:* 3.1, 1.3, 2.2.

**Checks.**

- Symmetric location: for the logistic density `η = e^{-x}/(1 + e^{-x})²`, `η'/η = 1 - 2F` with
  `F` the logistic distribution function, and `I_η = 1/3` (numerically `0.333333`); for `N(0, 1)`,
  `I_η = 1`.
- Partially linear: with `D = X + U`, `X, U` independent `N(0, 1)`, `V = U`, `Q = 1`, and
  `Ĩ = 1/σ²`, while the information with `g` known is `E[D²]/σ² = 2/σ²`: the price of the unknown
  `g` is half the information.
- `efficientInfluence_semiparametric`: with `N = ∅` it is the parametric `I⁻¹ ℓ̇`.

### 3.5 Least favourable submodels

- `efficientInformation_le_norm_sq_add`: among the scores `ℓ + g` with `g` in the nuisance
  tangent space, `‖ℓ + g‖²` is minimal exactly at `g = -Π_N ℓ`, where it equals `Ĩ` (the
  one-dimensional case; the matrix case is the same in the Loewner order). A submodel with score
  `ℓ̃` is least favourable (van der Vaart, §25.4, p. 369).

*Needs:* 1.3.

### Dependencies

Layers 1–2; Tau Ceti quantiles.

## Layer 4: regular estimators and lower bounds

### 4.1 Regularity and asymptotic linearity

- `IsRegularAlong F value T L`: for every path, `√n (Tₙ - value i 0)` converges in law to `L`
  under `P^n`, and `√n (Tₙ - value i (1/√n))` converges in law to `L` under
  `(path i (1/√n))^n`. The limit law is the same for every path and agrees with the null limit,
  as in Hájek's local regularity, where the parameter sequences `θₙ` with `√n |θₙ - θ|` bounded
  include `θₙ = θ` (Bickel–Klaassen–Ritov–Wellner, §2.2, Definition 7, p. 21). Without the null
  clause the definition is too weak: for the single path `N(t, 1)`, `value t = t` and `Tₙ = 0`,
  the alternatives alone give the limit `δ_{-1}`; `Tₙ` is asymptotically linear in `φ = 0`, but
  `ψ'(g) = 1 ≠ 0 = ⟪φ, g⟫`, so `φ` is not an influence function. The null limit `δ_0` rules
  this out.
- `IsAsymptoticallyLinear P T θ φ` (Conventions).

*Needs:* Layer 2; Mathlib `TendstoInDistribution`.

### 4.2 Regular asymptotically linear estimators

- `isInfluenceFunction_of_isRegularAlong`: if `T` is regular along `F`, asymptotically linear at
  `P` in `φ ∈ L²₀(P)ᵏ`, and the parameter has pathwise derivative `ψ'`, then `φ` is an influence
  function of `ψ'` (Bickel–Klaassen–Ritov–Wellner, §3.3, Proposition 1, p. 65). Route: under
  `P^n` the central limit theorem gives `√n (Tₙ - θ) → N(0, Pφφᵀ)`, so the null clause of
  regularity makes `L = N(0, Pφφᵀ)`; by 2.3, `√n (Tₙ - θ) → N(⟪φ, g⟫, Pφφᵀ)` under the path, and
  `√n (value (1/√n) - θ) → ψ'(g)`, so the alternative clause makes `N(⟪φ, g⟫ - ψ'(g), Pφφᵀ) = L`,
  and a probability measure on `ℝᵏ` equal to a translate of itself by `a` has `a = 0`.
- Consequently the asymptotic covariance `Pφφᵀ` of a regular asymptotically linear estimator
  dominates `Pφ̃φ̃ᵀ` (3.1); this is the form of the bound for asymptotically linear estimators.

*Needs:* 4.1, 3.1, 2.3.

### 4.3 Convolution and local asymptotic minimax

- `exists_conv_of_isRegularAlong`: let the tangent set be a linear space (the family is
  nonempty and every linear combination of two scores is a score of the family, so `0` is a
  score), the parameter be pathwise differentiable with common value at `t = 0`, and `T`
  regular with limit `L`. Then
  `L = N(0, Pφ̃φ̃ᵀ) * M` for a probability measure `M` (van der Vaart, Theorem 25.20, p. 366;
  Bickel–Klaassen–Ritov–Wellner, §3.3, Theorem 2, p. 63; Kosorok, Theorem 18.3).
- `lintegral_gaussian_le_iSup_liminf`: under the same tangent-set hypothesis, for a loss `ℓ ≥ 0`
  that is symmetric with closed convex sublevel sets and an estimator sequence with
  `√n (Tₙ - θ)` bounded in probability under `P^n`,
  `∫⁻ ℓ dN(0, Pφ̃φ̃ᵀ) ≤ sup_I liminf_n max_{i ∈ I} E_{path i (1/√n)} ℓ(√n (Tₙ - value i (1/√n)))`,
  the supremum over finite sets of paths (van der Vaart, Theorem 25.21, p. 366).
- Route for both (van der Vaart, proof on p. 366): fix an orthonormal family `g₁, …, g_m` in the
  tangent set, choose a path for each `hᵀg`, `h ∈ ℝᵐ`; by 2.3 the experiments
  `(path_{hᵀg}(1/√n)^n : h ∈ ℝᵐ)` are locally asymptotically normal at each fixed `h` with
  information the identity; the representation theorem, Proposition 8.4 and Proposition 8.6 of
  MathematicalStatisticsAsymptotic (7.4, 7.5) give the bounds with `A Aᵀ` in place of `Pφ̃φ̃ᵀ`,
  `A = (⟪φ̃ⱼ, g_l⟫)`; since `φ̃` lies in the tangent space, `A Aᵀ → Pφ̃φ̃ᵀ` along an increasing
  orthonormal family, and a Gaussian factor `N(0, Σ₁)` with `Σ₁ ≤ Σ₂` splits off `N(0, Σ₂)`.

*Needs:* 4.1, 3.1, 2.3; MathematicalStatisticsAsymptotic 7.4 (representation theorem) and 7.5
(Propositions 8.4 and 8.6, Anderson's lemma); Mathlib `Measure.conv`, `multivariateGaussian`.

**Checks.**

- `exists_conv_of_isRegularAlong`: the sample median under `N(θ, 1)` is regular with limit
  `N(0, π/2) = N(0, 1) * N(0, π/2 - 1)`.
- `IsRegularAlong`: Hodges' estimator `Tₙ = X̄ 1{|X̄| ≥ n^{-1/4}}` at `θ = 0` is not regular:
  under `N(h/√n, 1)^n`, `|X̄| < n^{-1/4}` with probability tending to one, so
  `√n (Tₙ - h/√n) → -h`, a limit depending on `h`, while the null limit is `δ_0`.

### 4.4 Efficiency

- `isRegularAlong_gaussian_iff_isAsymptoticallyLinear`: for a linear tangent set, `T` is regular
  with limit `N(0, Pφ̃φ̃ᵀ)` iff it is asymptotically linear in `φ̃` (van der Vaart, (25.22) and
  Lemma 25.23, p. 367; Kosorok, Theorem 18.7, p. 339). "If" is 2.3 with Le Cam's third lemma.
  "Only if" follows van der Vaart's proof: the oracle `Sₙ = θ + n⁻¹ Σ φ̃(xᵢ)` is efficient, the
  matching randomized estimators `S`, `T` in the limit experiment have equal projections onto
  the observation, and their covariances force `S = T`.

*Needs:* 4.3, 2.3.

### 4.5 The semiparametric convolution bound

- `exists_conv_semiparametric`: in the setting of 3.4 with a linear tangent set, the limit law of
  every estimator sequence of `θ` regular along the paths is `N(0, Ĩ⁻¹) * M`; and a sequence is
  regular with limit `N(0, Ĩ⁻¹)` iff
  `√n (Tₙ - θ) = n^{-1/2} Σ Ĩ⁻¹ ℓ̃(xᵢ) + o_P(1)`. This is 4.3 and 4.4 with 3.4, since
  `P (Ĩ⁻¹ ℓ̃)(Ĩ⁻¹ ℓ̃)ᵀ = Ĩ⁻¹`. For `N = ∅` it is the parametric convolution theorem along lines.

*Needs:* 4.3–4.4, 3.4.

### Dependencies

Layers 2–3; MathematicalStatisticsAsymptotic 7.4–7.5 (limit experiments).

## Layer 5: sample splitting and efficient estimation

### 5.1 Sample splitting and the cross-fitting lemma

- `SampleSplit n K`: a labelling `fold : Fin n → Fin K`; `SampleSplit.training s k` is the subtype
  of indices outside fold `k`. A split is data independent; restricting a sample `x : Fin n → O`
  to `s.training k` is a measurable map, and under `Measure.pi` the training sample of fold `k` is
  independent of the observations in fold `k`.
- `crossFittedAverage s fit φ o = n⁻¹ Σᵢ φ (fit (fold i) (o restricted to training (fold i))) (oᵢ)`,
  with `fit k` a nuisance estimator on the training sample of fold `k` and `φ h` an estimating
  function at nuisance `h`.
- `crossFittedAverage_asymptotically_linear`: let `W` be i.i.d. with law `P`, `K` fixed,
  `φ h₀ ∈ L²(P)`, `(p, o) ↦ φ (fit n k p) o` jointly measurable, and on every fold, with the
  nuisance held fixed: `‖φ(fitted) - φ h₀‖_{L²(P)} → 0` in probability, finite for every sample, and
  `√n (P φ(fitted) - P φ h₀) → 0` in probability. Then
  `√n (crossFittedAverage - P φ h₀) = n^{-1/2} Σ (φ h₀ (Wᵢ) - P φ h₀) + o_P(1)`. No condition on
  fold sizes is needed. Route: the difference is
  `Σₖ n^{-1/2} Σ_{i ∈ Iₖ} [(φ̂ₖ - φ₀)(Wᵢ) - P(φ̂ₖ - φ₀)] + Σₖ (|Iₖ|/n) √n P(φ̂ₖ - φ₀)`. Given the
  training sample, the first sum has mean zero and variance at most
  `(|Iₖ|/n) ‖φ̂ₖ - φ₀‖² ≤ ‖φ̂ₖ - φ₀‖²`, so conditional Chebyshev and the hypothesis make it
  `o_P(1)`; the second is `o_P(1)` since `|Iₖ|/n ≤ 1`.

*Needs:* Foundations 8.3, 8.5; Mathlib `Measure.pi`, `condExp`, `iIndepFun`.

**Checks.**

- `SampleSplit`: `n = 5`, `K = 2`, folds `(0, 0, 0, 1, 1)`: the training sets have `2` and `3`
  elements.
- `crossFittedAverage_asymptotically_linear`: with a single fold, `K = 1`, the training sample is
  empty, `fit` is a constant nuisance, and the lemma reduces to the hypotheses: bias
  `o(n^{-1/2})` and an `L²` limit.

### 5.2 The one-step theorem with data splitting

Let `{P_{θ,G} : θ ∈ Θ ⊆ ℝᵏ open, G ∈ 𝒢}` be a model and `ψ(x; θ, G)` a function with
`∫ ψ(·; θ, G) dP_{θ,G} = 0` and `∫ ‖ψ‖² dP_{θ,G} < ∞`. Suppose, for every `(θ, G)` and every
sequence `θₙ` with `√n |θₙ - θ|` bounded:
- (contiguity) `P^n_{θₙ,G}` and `P^n_{θ,G}` are mutually contiguous;
- (smoothness)
  `√n (θₙ - θ) + n^{-1/2} Σ [ψ(Xᵢ; θₙ, G) - ψ(Xᵢ; θ, G)] → 0` in `P^n_{θₙ,G}`-probability;
- (preliminary estimator) a `√n`-consistent estimator `θ̃ₙ` exists;
- (influence function estimator) estimators `ψ̂ₘ(·; θ; X₁, …, Xₘ)` exist with
  `√m ∫ ψ̂ₘ(x; θₘ) dP_{θₘ,G}(x) → 0` and `∫ ‖ψ̂ₘ(·; θₘ) - ψ(·; θₘ, G)‖² dP_{θₘ,G} → 0` in
  `P^m_{θₘ,G}`-probability.

Then the estimator built from four consecutive blocks of the sample (two discretized preliminary
estimators on the first and third, two influence-function estimators on the second and fourth,
each applied to blocks disjoint from those it was computed on) satisfies
`√n (θ̂ₙ - θₙ - n⁻¹ Σ ψ(Xᵢ; θₙ, G)) → 0` in `P^n_{θₙ,G}`-probability
(Bickel–Klaassen–Ritov–Wellner, §7.8, Theorem 1, p. 395, conditions (i)–(vi), with the estimator
(22), p. 396, due to Klaassen). The discretization is to the grid `n^{-1/2} ℤᵏ`, so that the
preliminary estimator takes, with probability close to one, one of finitely many values near
`θ`, at each of which the conditions apply to a deterministic sequence.

With `ψ = Ĩ⁻¹ ℓ̃` the efficient influence function this gives an estimator asymptotically linear
in `ψ`, hence efficient by 4.4 (Bickel–Klaassen–Ritov–Wellner, §7.8, Corollary 1, p. 398). The
smoothness condition is the local linearity of the score sum; it is a hypothesis here and is
verified in each application.

*Needs:* 5.1, 4.4; Foundations 8.3, 8.6.

### 5.3 Adaptive estimation of a centre of symmetry

- `IsSymmetricFiniteInformationDensity η η'`: `η` measurable, nonnegative, of integral `1`,
  even; `η'` measurable, odd and locally integrable with `η x = η 0 + ∫₀ˣ η'`; and
  `η'²/η` integrable. `locationLaw η θ` has density `η(x - θ)`, and
  `locationFisherInformation η η' = ∫ η'²/η`, with `η'²/0 = 0`.
- **Monotone preliminary estimator.** For `ψ = tanh(·/2)` (the logistic score), the estimator
  `θ̃ₙ = sup {t : Σ ψ(xᵢ - t) > 0}` is measurable and `√n`-consistent at every
  `locationLaw η θ`. Route, exact: `t ↦ Σ ψ(xᵢ - t)` is decreasing, so
  `P(√n (θ̃ₙ - θ) > M) ≤ P(n⁻¹ Σ ψ(xᵢ - θ - M/√n) ≥ 0)`; the summands have mean
  `-c M/√n + o(n^{-1/2})` with `c = E ψ'(X - θ) > 0` and variance at most `1`, and Chebyshev bounds
  the probability by `1/(c M)²` for large `n`. This replaces van der Vaart's appeal to Theorem
  5.21 (van der Vaart, §25.8.1, p. 397).
- `tendstoInProbabilityZero_locationScoreSum`: for bounded `hₙ`, under `locationLaw η θ`,
  `n^{-1/2} Σ [ℓ̇(xᵢ - θ - hₙ/√n) - ℓ̇(xᵢ - θ)] + I_η hₙ → 0` in probability, with
  `ℓ̇ = -η'/η` (Bickel–Klaassen–Ritov–Wellner, §2.1, Proposition 2, (15), p. 17, for a regular
  parametric model; the location model of finite information is regular by their Corollary
  A.5.1). By translation invariance this is the smoothness condition of 5.2 for `ψ = I_η⁻¹ ℓ̇`.
- **Score estimation.** Estimators `ℓ̂ₘ` of `ℓ̇` from a sample of `η` exist with
  `∫ (ℓ̂ₘ - ℓ̇)² η → 0` in probability and `∫ ℓ̂ₘ² η` consistent for `I_η`
  (Bickel–Klaassen–Ritov–Wellner, §7.8, Proposition 1, p. 400; one construction is the truncated
  kernel estimator of van der Vaart, (25.63) with Lemma 25.64, p. 398, applied to `|Xᵢ - θ|`).
  The odd symmetrization `x ↦ (ℓ̂ₘ(x) - ℓ̂ₘ(-x))/2` has integral zero against every symmetric
  density, so the bias condition of 5.2 holds exactly.
- `exists_adaptive_estimator_centre_of_symmetry`: one measurable estimator sequence, not depending
  on `η`, is asymptotically linear in `-(η'/η)(x - θ)/I_η` at every `η` satisfying
  `IsSymmetricFiniteInformationDensity` and every `θ` (van der Vaart, §25.8.1, p. 397;
  Bickel–Klaassen–Ritov–Wellner, §7.8, Example 1, pp. 398–401). It is therefore regular with limit
  `N(0, I_η⁻¹)` along the paths of 3.4, by 4.4: adaptive. Route: 5.2 with the three preceding
  items; contiguity is that of the location family (2.3).

*Needs:* 5.2, 3.4, 2.1–2.3; MathematicalStatisticsAsymptotic 7.3 (location QMD).

**Checks.**

- `tendstoInProbabilityZero_locationScoreSum`: for `η = N(0, 1)`, `ℓ̇(x) = x`, the sum is
  `-hₙ` exactly and `I_η = 1`: the expression is identically `0`.
- Monotone preliminary estimator: its asymptotic variance `Eψ²/(Eψ')²` is `3 = 1/I_η` under the
  logistic law, where it is the maximum likelihood estimator, and `1.016` under `N(0, 1)`
  (computed by quadrature), against the bound `1`.
- `IsSymmetricFiniteInformationDensity`: the Laplace density `e^{-|x|}/2` qualifies, with
  `η' = -sign(x) η` and `I_η = 1`; the uniform density on `[-1, 1]` does not, since it is not
  absolutely continuous on `ℝ`.

### 5.4 Partially linear regression: identification

- `partiallyLinear_identification`: with σ-algebras `σ(X) ≤ σ(D, X)`, `D` and `Y` in `L²`,
  `E[Y | D, X] = Dᵀβ + g(X)` with `g ∈ L²` and `σ(X)`-measurable, `V = D - E[D | X]` and
  `Q = E[V Vᵀ]` positive definite: `β = Q⁻¹ E[V (Y - E[Y | X])]`. Route, exact:
  `Y - E[Y | X] = Vᵀβ + (Y - E[Y | D, X])`, and `V` is `σ(D, X)`-measurable, so the second term is
  orthogonal to `V`.

The efficient influence function `Q⁻¹ V ε` of β is 3.4.

*Needs:* Mathlib `condExp`, `condExp_mul_of_stronglyMeasurable_left`.

**Checks.**

- `partiallyLinear_identification`: `D = X + U`, `Y = βD + X² + ε` with `X, U, ε` independent
  standard normal: `E[D | X] = X`, `V = U`, `E[Y | X] = βX + X²`, `Y - E[Y | X] = βU + ε` and
  `E[U(βU + ε)] = β`, with `Q = 1`.
- Without the partialling out, `E[D²]⁻¹ E[D Y] = β + E[D X²]/2 = β`, by symmetry, here; with
  `g(X) = X` instead it is `β + 1/2`, so the naive regression is biased.

### Dependencies

Layers 1–4; Foundations 8.3–8.6; MathematicalStatisticsAsymptotic 7.3 (location QMD) and 7.1
(contiguity).

## Layer 6: missing data

### 6.1 Missingness at random

- `IsMissingAtRandom Q π`: `π` measurable with values in `[0, 1]`, and
  `Q(R = 1, (X, Y) ∈ A) = ∫_{(X,Y) ∈ A} π(X) dQ` for every measurable `A ⊆ X × ℝ` (Little–Rubin,
  (6.51) and Definition 6.4A, p. 134, in set-function form).
- `isMissingAtRandom_iff_condExp`: for measurable `π` with values in `[0, 1]`, missingness at
  random is `E[1{R = 1} | X, Y] = π(X)` a.e.; then `R` and `Y` are conditionally independent given
  `X` (Mathlib `CondIndepFun`), and `π(X)` is a version of `P(R = 1 | X)`.
- Missing completely at random: `R` independent of `(X, Y)`; it is missingness at random with
  constant `π = P(R = 1)`.
- `observe` (Conventions) is measurable.

*Needs:* Mathlib `condExp`, `CondIndepFun`, `setIntegral_condExp`.

**Checks.**

- `IsMissingAtRandom`: `X ∈ {0, 1}` equiprobable, `π = (0.5, 0.8)`, `E[Y | X] = (1, 3)`: missing
  at random but not completely at random, and the complete-case mean
  `E[π m₀]/E[π] = 1.45/0.65 ≈ 2.2308` differs from `E Y = 2`.
- `IsMissingAtRandom`: `π(x) = 2` on a `Q`-null set fails the definition, although the
  conditional-expectation form holds; the `[0, 1]` hypothesis of
  `isMissingAtRandom_iff_condExp` excludes this.

### 6.2 The observed-data likelihood and ignorability

- `observedDensity ρ f π o`: `π(x) f(x, y)` if `r`, and `(1 - π(x)) ∫ f(x, y') dρ(y')` if not.
- `observedReference ν ρ = δ_true ⊗ (ν ⊗ ρ) + δ_false ⊗ (ν ⊗ δ₀)`.
- `map_observe_eq_withDensity`: if `(X, Y)` has density `f` with respect to `ν ⊗ ρ` (σ-finite)
  and `R` is missing at random with propensity `π`, the observed law `Q.map observe` has density
  `observedDensity ρ f π` with respect to `observedReference ν ρ` (Little–Rubin, (6.46)–(6.48),
  pp. 132–133).
- `setOf_isMaxOn_observedLikelihood` (ignorability for likelihood): for a parametric family
  `f θ`, propensities `π φ`, and a sample `o`, if every propensity factor
  `π_φ(xᵢ)` (observed) or `1 - π_φ(xᵢ)` (missing) is positive, the maximizers in `θ` of
  `∏ observedDensity` equal those of the ignorable likelihood `∏ (f θ (xᵢ, yᵢ) or ∫ f θ (xᵢ, ·))`,
  and in particular do not depend on `φ` (Little–Rubin, Theorem 6.1A, p. 134). The positivity
  hypothesis is necessary: if a factor vanishes, every `θ` maximizes the observed likelihood.
- **Ignorability for Bayesian inference.** If the prior on `Θ × Φ` is a product and the data are
  missing at random, the `θ`-marginal of the posterior from the observed likelihood is the
  posterior from the ignorable likelihood (Little–Rubin, Theorem 6.1B, p. 135). Stated with
  Mathlib's posterior `condDistrib` for a joint law on `(Θ × Φ) × (Fin n → Bool × X × ℝ)` with
  standard Borel `Θ × Φ`.

*Needs:* 6.1; Mathlib `Measure.withDensity`, `Measure.prod`, `condDistrib`.

**Checks.**

- `setOf_isMaxOn_observedLikelihood`: one observed `y = 1` under `f θ = N(θ, 1)` and
  `π_φ ≡ φ`: for `φ ∈ (0, 1]` the maximizer is `θ = 1`; for `φ = 0` the observed likelihood is
  identically `0` and every `θ` maximizes.
- `map_observe_eq_withDensity`: with `X` a point, `Y ~ N(0, 1)` and `π = 1/2`, the observed law
  is `(1/2) δ_true ⊗ N(0, 1) + (1/2) δ_false ⊗ δ₀`, and the density at `(false, ·, 0)` is
  `(1/2) · 1`.

### 6.3 Augmented inverse probability weighting and double robustness

- `aipwScore m π o = m(x) + r (y - m(x))/π(x)`, which equals
  `R Y/π(X) - (R - π(X)) m(X)/π(X)` on observed data.
- `integral_aipwScore_sub` (the mixed-bias identity): under missingness at random with
  propensity `π₀`, `Y` integrable, `m₀` a measurable version of `E[Y | X]`, `m(X)` integrable,
  and `π` measurable with `π ≥ δ > 0`:
  `E φ_{m,π} - E Y = E[(π₀ - π)(m₀ - m)/π]`. Route, exact: condition on `(X, Y)`, then on `X`.
- **Double robustness.** `E φ_{m,π} = E Y` when `π = π₀` (with `π₀ ≥ δ`), for every `m` with
  `m(X)` integrable, and when `m = m₀`, for every measurable `π ≥ δ`. Both are read off the
  identity above. Square integrability of `m` is not needed.
- `|E φ_{m,π} - E Y| ≤ δ⁻¹ ‖π - π₀‖_{L²} ‖m - m₀‖_{L²}`, by Cauchy–Schwarz.

*Needs:* 6.1; Mathlib `condExp`, `setIntegral_condExp`.

**Checks.**

- `integral_aipwScore_sub`: in the example of 6.1, with `m = 0` and `π = 1`, `φ = R Y` and
  `E φ = E[π₀ m₀] = (0.5 · 1 + 0.8 · 3)/2 = 1.45`, while
  `E[(π₀ - 1)(m₀ - 0)] = ((-0.5) · 1 + (-0.2) · 3)/2 = -0.55 = 1.45 - 2`.
- Double robustness: same example, `m = 0`, `π = π₀`: `E[R Y/π₀] = E[m₀] = 2`; and `m = m₀`,
  `π = 1`: `E[m₀ + R(Y - m₀)] = 2`, since `E[R (Y - m₀) | X] = π₀ · 0`.

### 6.4 Identification and the efficient influence function of a missing mean

- `marMean P`: for a law `P` of observed data, `∫ E_{P[| R = 1]}[Y | X = x] dP(x)`, through
  Mathlib's `condDistrib` of `Y` given `X` under the conditioned law `P[|R = 1]`.
- `marMean_map_observe`: under missingness at random with `π₀ ≥ δ > 0` and `Y` integrable,
  `marMean (Q.map observe) = E Y`. The lower bound on `π₀` makes the law of `X` absolutely
  continuous with respect to its law given `R = 1`, so the conditional mean among the observed is
  defined almost everywhere where it is integrated.
- `marPath Q₀ π₀ a e t`: the full-data path with density
  `(1 + t a(X, Y))(1 + t (R - π₀(X)) e(X))` with respect to `Q₀`, for bounded measurable `a` with
  `E a = 0` and bounded measurable `e`. It stays missing at random with propensity
  `π₀ + t π₀(1 - π₀) e`, and its observed path has score `E[a | O] + (R - π₀(X)) e(X)` (2.2).
- `hasDerivAt_marMean_marPath`: for `Y ∈ L²`, `π₀ ≥ δ` and `m₀` a measurable version of
  `E[Y | X]` with `m₀(X)` integrable (as in 6.3, so that the defining set integrals of `m₀` are not
  junk zeros), the derivative at `0` of the identified mean along the observed paths is
  `E[(φ_{m₀,π₀} - μ) (a + (R - π₀) e)]`.
- `eq_zero_of_forall_integral_mul_marScore_eq_zero`: the observed scores are dense in `L²₀` of
  the observed law. Route, exact: write `u(O) = R u₁(X, Y) + (1 - R) u₀(X)`; orthogonality to the
  `e` scores gives `π₀(1 - π₀)(E[u₁ | X] - u₀) = 0`, and to the `a` scores
  `π₀ u₁ + (1 - π₀) u₀ = 0`; hence `u₁ = 0` (using `π₀ ≥ δ`) and `u₀ = 0` where `π₀ < 1`.
- **The efficient influence function.** In the model of all observed laws arising from a law of
  `(X, Y)` with `Y ∈ L²` and a response mechanism missing at random with `π₀ ≥ δ`, the mean
  `E Y` is pathwise differentiable with efficient influence function
  `φ_{m₀,π₀} - μ = m₀(X) + R (Y - m₀(X))/π₀(X) - μ`, and the efficient variance is
  `Var m₀(X) + E[Var(Y | X)/π₀(X)]` (van der Vaart, Theorem 25.40, p. 380, Lemma 25.41, p. 381,
  and Example 25.43, p. 383). It follows from the two previous items, since the tangent space is
  all of `L²₀` and `φ_{m₀,π₀} - μ ∈ L²₀`.

*Needs:* 6.3, Layers 2–3; Mathlib `condDistrib`, `ProbabilityTheory.cond`.

**Checks.**

- Efficient variance, exact, in the example of 6.1 with `Var(Y | X) = 1`:
  `Var m₀ = 1` and `E[1/π₀] = (2 + 1.25)/2 = 1.625`, total `2.625`.
- `marPath`: `E[(1 + t a)(1 + t (R - π₀) e)] = E[(1 + t a) E[1 + t (R - π₀) e | X, Y]]` and this
  is `E[1 + t a] = 1`, by missingness at random.

### 6.5 Cross-fitted estimation of a missing mean

- With a split into `K` folds, nuisance estimators `m̂ₖ`, `π̂ₖ` on the training samples, and
  `μ̂ = crossFittedAverage` of `aipwScore`: if `Y ∈ L²`, `π₀ ≥ δ` and `π̂ₖ ≥ δ`, and on every fold
  `‖m̂ₖ - m₀‖_{L²(P_X)} → 0` and `‖π̂ₖ - π₀‖_{L²(P_X)} → 0` in probability with
  `√n ‖m̂ₖ - m₀‖ ‖π̂ₖ - π₀‖ → 0` in probability, then
  `√n (μ̂ - μ) = n^{-1/2} Σ [φ_{m₀,π₀}(Oᵢ) - μ] + o_P(1)`, an efficient estimator by 6.4 and 4.4.
  No fold-size condition is needed. Route: 5.1 with `φ(m, π) = aipwScore m π`; the bias
  condition is the Cauchy–Schwarz bound of 6.3; the `L²` condition follows from
  `φ_{m,π} - φ_{m₀,π₀} = (m - m₀)(1 - R/π) + R (Y - m₀)(π₀ - π)/(π π₀)`, whose norm is at most
  `(1 + δ⁻¹) ‖m - m₀‖ + (E[σ²(X) D(X)])^{1/2}` with `σ²(X) = Var(Y | X)` integrable and
  `D = (1/π - 1/π₀)²`. No upper bound on `π̂ₖ` is assumed; instead `π, π₀ ≥ δ` give
  `D ≤ 4δ⁻²` and `D ≤ δ⁻⁴ (π - π₀)²`, so for every `M > 0`
  `E[σ² D] ≤ M δ⁻⁴ ‖π - π₀‖² + 4δ⁻² E[σ² 1{σ² > M}]`, and `‖π - π₀‖ → 0` in probability forces
  the last term of the norm bound to `0` in probability.

*Needs:* 5.1, 6.3, 6.4.

### Dependencies

Layers 1–5; Foundations 8.3–8.5.

## Layer 7: the EM algorithm and missing information

### 7.1 Setting

- `obsLikelihood ρ f θ = ∫ f θ dρ` and `obsLogLikelihood = log obsLikelihood`.
- `missingLaw ρ f θ = ρ.withDensity (f θ / obsLikelihood ρ f θ)`, the conditional law of the
  missing part given the observed data; a probability measure when `f θ > 0` is integrable and
  `ρ ≠ 0`.
- `emQ ρ f θ θ' = ∫ log f θ d(missingLaw θ')`, the criterion `Q(θ | θ')` (Little–Rubin, (8.13)–
  (8.17), pp. 193–194).
- `IsEMStep ρ Θ f θ' θ''`: `θ'' ∈ Θ` maximizes `Q(· | θ')` over `Θ`. An EM map `M` is a function
  with `IsEMStep ρ Θ f θ' (M θ')` for every `θ' ∈ Θ`.

### 7.2 Monotonicity and stationarity

- `emQ_sub_le_obsLogLikelihood_sub`: for positive measurable integrable `f θ`, `f θ'` with
  `log f θ`, `log f θ'` integrable under `missingLaw θ'`,
  `L(θ) - L(θ') = Q(θ | θ') - Q(θ' | θ') + KL(missingLaw θ' ‖ missingLaw θ)`, and so
  `Q(θ | θ') - Q(θ' | θ') ≤ L(θ) - L(θ')` (Little–Rubin, (8.17)–(8.18), p. 194). Route:
  `log f θ - log f θ' = (L(θ) - L(θ')) + log (dk_θ/dk_θ')`, integrate under `k_θ'`, and use Gibbs'
  inequality `toReal_klDiv`, `integral_llr_add_sub_measure_univ_nonneg`.
- `obsLogLikelihood_le_of_isEMStep`: an EM step does not decrease `L` (Little–Rubin, Theorem 8.1,
  p. 194). Equality forces `missingLaw θ'' = missingLaw θ'`.
- **Stationarity.** If `θ*` is an interior point of `Θ` maximizing `Q(· | θ*)`, `L` and
  `Q(· | θ*)` are differentiable at `θ*`, and Fisher's identity `∇L(θ*) = ∇Q(θ* | θ*)` holds, then
  `∇L(θ*) = 0`. Little–Rubin, Theorem 8.2, p. 195, draw the same conclusion for a limit of EM
  iterates.

*Needs:* 7.1; Mathlib `klDiv`, `llr`, `toReal_klDiv`, `integral_llr_add_sub_measure_univ_nonneg`.

**Checks.**

- `obsLogLikelihood_le_of_isEMStep`: genetic linkage data `(125, 18, 20, 34)` with cell
  probabilities `(1/2 + θ/4, (1 - θ)/4, (1 - θ)/4, θ/4)` (Little–Rubin, Example 8.5, pp. 199–200):
  from `θ₀ = 0.5` the iterates are `0.608247, 0.624321, 0.626489, 0.626777, 0.626816, …`, with
  strictly increasing log-likelihood, converging to `θ̂ = 0.626821` (computed).

### 7.3 Fisher's identity and Louis's formula

- `EMRegular ρ f U`: `U` open; `f θ > 0` measurable; `θ ↦ f θ z` of class `C²` on `U`; and one
  `ρ`-integrable `G` with `|f θ z| + ‖D f θ z‖ + ‖D² f θ z‖ ≤ G z` and
  `(‖D log f θ z‖² + ‖D² log f θ z‖) f θ' z ≤ G z` for all `θ, θ' ∈ U`.
- `completeScore f θ z = ∇_θ log f θ z`.
- `hasGradientAt_obsLogLikelihood` (Fisher's identity): `∇L(θ) = E_{missingLaw θ}[completeScore θ]`
  for `θ ∈ U`. Route: differentiate under the integral sign
  (`hasFDerivAt_integral_of_dominated_of_fderiv_le`).
- `louis_formula`: for `θ ∈ U`, `-D²L(θ) = -D²₁Q(θ | θ) - Cov_{missingLaw θ}(completeScore θ)`, that
  is `i_{obs} = i_{com} - i_{mis}` with `i_{mis}` the conditional covariance operator of the
  complete score (Mathlib `covarianceOperator`), positive semidefinite (Little–Rubin, (8.26)–(8.29),
  p. 198, and Louis's formula (8.30), p. 199). Route: differentiate Fisher's identity once more; the
  derivative of the conditional density contributes `E[S Sᵀ] - E[S] E[S]ᵀ`.

*Needs:* 7.1; Mathlib `hasFDerivAt_integral_of_dominated_of_fderiv_le`, `gradient`,
`covarianceOperator`.

### 7.4 The derivative of the EM map, fractions of missing information and the rate

- `comp_fderiv_emMap_eq`: under `EMRegular` on `U ∋ θ*`, if `M θ* = θ*`, for `θ'` near `θ*` the
  value `M θ'` maximizes `Q(· | θ')` over `U`, and `M` is differentiable at `θ*`, then
  `i_{com} ∘ DM(θ*) = i_{mis}`. Route: `∇₁Q(M θ' | θ') = 0` near `θ*`; differentiate in `θ'` at
  `θ*`, with `D₁₂Q(θ* | θ*) = i_{mis}` from the derivative of the missing-data density.
- `spectrum_subset_Ico_of_comp_eq`: if `i_{com}` is self-adjoint, `i_{mis} ≥ 0` and
  `i_{obs} = i_{com} - i_{mis} ≥ c > 0`, then `i_{com} ∘ DM = i_{mis}` forces the spectrum of `DM`
  into `[0, 1)`. These are the fractions of missing information:
  `DM = i_{com}⁻¹ i_{mis} = I - i_{com}⁻¹ i_{obs}` is similar to the self-adjoint
  `i_{com}^{-1/2} i_{mis} i_{com}^{-1/2}`, and Little–Rubin's `i_{mis} i_{com}⁻¹` is its transpose
  (Little–Rubin, §8.4.3, (8.29), p. 198).
- `tendsto_iterate_emMap`: under the same hypotheses, with `M θ* = θ*` and `M` differentiable at
  `θ*`, there is a neighbourhood of `θ*` from which the iterates `M^[t] θ₀` converge to `θ*`, and
  for every `r` above every eigenvalue of `DM` there is `C` with `‖M^[t] θ₀ - θ*‖ ≤ C rᵗ`; that
  is, `limsup ‖θ_t - θ*‖^{1/t} ≤ λ_max`. Route: in the `i_{com}` inner product `DM` is self-adjoint
  with norm `λ_max < 1`. For `r > λ_max`, differentiability at `θ*` gives a ball `B` about `θ*` in
  that norm on which `‖M θ - θ*‖_* ≤ r ‖θ - θ*‖_*`; for `r < 1` this radial estimate maps `B`
  into itself, and induction gives `‖M^[t] θ₀ - θ*‖_* ≤ rᵗ ‖θ₀ - θ*‖_*` for `θ₀ ∈ B`. Take `V` the
  ball for one `r₀ ∈ (λ_max, 1)`; for smaller `r` the iterates from `V` enter the smaller ball
  after finitely many steps, which fixes `C`, and norm equivalence returns to `‖·‖`. Only this
  radial estimate is used, not a Lipschitz bound between pairs of points of `B`.

*Needs:* 7.3; Mathlib `spectrum`, `ContinuousLinearMap.IsPositive`.

**Checks.**

- Genetic linkage (Little–Rubin, Example 8.5, pp. 199–200), computed: at `θ̂ = 0.626821`,
  `i_{com} = 435.318`, `i_{obs} = 377.517`, `i_{mis} = 57.801`, and the fraction of missing
  information is `0.13278`; the EM error ratios `|θ_{t+1} - θ̂|/|θ_t - θ̂|` are `0.132779` from
  `t = 6` on. Little–Rubin print `435.8 - 57.8 = 377.5`; the computation gives `435.3`.
- `spectrum_subset_Ico_of_comp_eq`: with no missing data `i_{mis} = 0`, `DM = 0` and EM converges in
  one step; the bound `λ < 1` fails only if `i_{obs}` is singular.

### Dependencies

Layer 1 (for the inner products); Mathlib.

## Layer 8: multiple imputation

### 8.1 Laws of total variance

- `variance_bind`: for a Markov kernel `κ : Kernel M ℝ`, a probability `ν` and `x²` integrable
  under `κ ∘ₘ ν`, `Var(κ ∘ₘ ν) = ∫ Var(κ z) dν(z) + Var_ν(z ↦ mean of κ z)`.
- `condVar_ae_eq_condExp_condVar_add_condVar_condExp`: for `m₁ ≤ m₂ ≤ m₀` and `Θ ∈ L²`,
  `Var[Θ | m₁] = E[Var[Θ | m₂] | m₁] + Var[E[Θ | m₂] | m₁]` a.e. Route: Mathlib
  `condVar_ae_eq_condExp_sq_sub_sq_condExp` and the tower property `condExp_condExp_of_le`; the
  unconditional case `m₁ = ⊥` is Mathlib's `integral_condVar_add_variance_condExp`.

With `m₁ = σ(Y_obs)`, `m₂ = σ(Y_obs, Y_mis)` these are the two identities of Little–Rubin,
(10.7)–(10.9), p. 233.

*Needs:* Mathlib `condVar`, `Measure.bind`.

### 8.2 The posterior as a mixture over imputations

- `condDistrib_ae_eq_comp`: for a joint law `J` of `(θ, Y_obs, Y_mis)` with standard Borel `M`,
  `condDistrib θ Y_obs = condDistrib θ (Y_obs, Y_mis) ∘ₖ (Kernel.id ×ₖ condDistrib Y_mis Y_obs)`,
  `J.map Y_obs`-a.e.: the observed-data posterior is the complete-data posterior averaged over
  the posterior predictive law of the missing data (Little–Rubin, (10.8), p. 233).

At fixed observed data this identifies `κ ∘ₘ ν` of the Conventions with the observed-data
posterior.

*Needs:* Mathlib `condDistrib`, `Kernel.comp`, `Kernel.prod`.

### 8.3 Rubin's combining rules, exact form

- `miMean κ z = D⁻¹ Σ_d mean(κ z_d)` (`θ̄`), `miWithin κ z = D⁻¹ Σ_d Var(κ z_d)` (`V̄`),
  `miBetween κ z = (D - 1)⁻¹ Σ_d (mean(κ z_d) - θ̄)²` (`B`), and
  `rubinTotalVariance = V̄ + (1 + D⁻¹) B` (`T`) (Little–Rubin, (10.11)–(10.15), p. 234).
- `integral_rubinTotalVariance`: for imputations `z₁, …, z_D` i.i.d. from `ν`, `D ≥ 2`, `x²`
  integrable under `κ ∘ₘ ν`, and `θ` drawn from `κ ∘ₘ ν` independently of the imputations:
  - `E θ̄ = E(θ | Y_obs)`;
  - `E T = Var(θ | Y_obs) + D⁻¹ B_∞`, with `B_∞ = Var_ν(mean of κ z)`;
  - `E(θ - θ̄)² = Var(θ | Y_obs) + D⁻¹ B_∞`.
  Route, exact: `E V̄ = V_∞` and `E B = B_∞` (unbiasedness with divisor `D - 1`, Tau Ceti
  `integral_finiteMean_sub_sq`), `Var(κ ∘ₘ ν) = V_∞ + B_∞` by 8.1, and independence of `θ` and
  `θ̄` with `Var θ̄ = B_∞/D`.
- **Vector estimands.** For `κ : Kernel M (EuclideanSpace ℝ (Fin k))` the same three statements
  hold with squares replaced by outer products and variances by `covarianceBilin` matrices.
- **What is not claimed.** The statements are exact moment identities given the observed data.
  The Student-`t` reference distribution of Little–Rubin (10.15) and the frequentist validity of
  `T` are approximations in the source and are not targets.

*Needs:* 8.1, 8.2; Mathlib `Measure.pi`, `variance`, `covarianceBilin`; Tau Ceti
`integral_finiteMean_sub_sq`.

**Checks.**

- `integral_rubinTotalVariance`: `κ z = N(z, 1)`, `ν = N(0, 1)`: `κ ∘ₘ ν = N(0, 2)`,
  `V_∞ = B_∞ = 1`, and `E T = 2 + 1/D`; for `D = 5`, `2.2` (Monte Carlo with `4 · 10⁵`
  replications: `2.1995`, and `E(θ - θ̄)² ≈ 2.2016`).
- `miBetween`: with divisor `D` instead of `D - 1`, `E T = 1 + 1.2 · 0.8 = 1.96` for `D = 5`,
  not `2.2` (Monte Carlo `1.9596`).
- `variance_bind`: `κ z = δ_z` gives `Var(ν) = 0 + Var(ν)`; `κ` constant gives
  `Var(κ) = Var(κ) + 0`.

### Dependencies

Mathlib; Tau Ceti sample means.

## Beyond this roadmap (a roadmap for a roadmap; do not implement)

The following material is recorded only to fix the boundary. Contributors should not attempt it
under this roadmap.

- **Tangent sets that are not linear spaces.** The convolution and minimax theorems for convex
  tangent cones and the regular case for nonconvex cones (van der Vaart, pp. 366–367). They need
  cone versions of the limit-experiment propositions, which MathematicalStatisticsAsymptotic does
  not provide.
- **Infinite-dimensional parameters**: efficiency in `ℓ^∞(T)` and product spaces (van der Vaart,
  Theorems 25.47 and 25.50; Kosorok, Chapter 18), and the efficiency of the empirical distribution
  function as a process.
- **Semiparametric tests** (van der Vaart, §25.6).
- **Efficient score equations under Donsker conditions** (van der Vaart, Theorems 25.54 and
  25.59), maximum likelihood in semiparametric models, profile likelihood, and the NPMLE.
- **Examples requiring empirical-process or counting-process theory**: the Cox model, censoring,
  current status data, mixtures and frailty (van der Vaart, Chapter 25).
- **Heteroscedastic partially linear models** and efficient estimation of `β` (the partially
  linear efficient score of 3.4 is at a homoscedastic law), and double machine learning beyond the
  missing mean.
- **Targeted maximum likelihood**, estimation of treatment effects, and coarsening at random
  beyond a single missing response (van der Laan–Robins; Tsiatis).
- **Nonignorable missingness**, selection and pattern-mixture models.
- **Rubin's Student-`t` approximation**, its degrees of freedom, and the frequentist validity of
  multiple imputation (Little–Rubin, §10.2; Rubin 1987): these are approximations in the sources.
- **EM variants and accelerations**: ECM, the supplemented EM algorithm for the observed
  information, and global convergence of EM.

## Prior formalization

The headlines of Layers 3–6 are formalized in `CKSD/Asymptotics/` of
[lean-CKSD](https://github.com/bjbraams/lean-CKSD), the Core Knowledge of Statistics and Data
Science project:
- `Statistics.lean` defines the nuisance tangent space as a closed submodule, the efficient score,
  sample splits and cross-fitted averages, and the missing-mean estimating function;
- `Semiparametric.lean` proves the orthogonality of the symmetric-location score to the even
  nuisance scores, and states with admitted proofs the convolution bound (its synopsis item 34),
  the characterization of efficiency, and the adaptive estimator of a centre of symmetry (item
  41);
- `CrossFitting.lean` proves the cross-fitted missing-mean theorem (item 39) without a fold-size
  condition, which this roadmap adopts in 5.1 and 6.5;
- `QMDReference.lean` treats quadratic-mean differentiability relative to a reference measure.

Items 35–37, 40, 42 and 43 (ignorability, EM, double robustness, partially linear regression,
missing information, combining rules) are not formalized there; its structure notes record that
the unconditional law of total variance is Mathlib's and nothing else of Layers 7–8 exists.
Its synopsis statement of ignorability omits positivity of the propensity factor, which 6.2
adds. The map, which is not prescriptive:

| Layer | lean-CKSD files |
|---|---|
| 1 | Asymptotics: Statistics |
| 2 | Asymptotics: QMDReference |
| 3–4 | Asymptotics: Semiparametric, Statistics |
| 5 | Asymptotics: CrossFitting, Semiparametric |
| 6 | Asymptotics: CrossFitting, Statistics |
| 7–8 | none |

Related libraries:
- [Statlib](https://github.com/stat-lib/statlib) develops contiguity and quadratic-mean
  differentiability on Mathlib's kernel vocabulary; it has no tangent spaces or missing-data
  structures.
- The open Mathlib pull request
  [#44536](https://github.com/leanprover-community/mathlib4/pull/44536) adds the conditional
  variance of a Bernoulli variable, adjacent to the `condVar` vocabulary of 8.1. No open Mathlib
  pull request treats tangent spaces, quadratic-mean differentiability or EM.

## References

The locators refer to these editions; page numbers are printed page numbers.

- A. W. van der Vaart, *Asymptotic Statistics*, Cambridge University Press, 1998.
- P. J. Bickel, C. A. J. Klaassen, Y. Ritov and J. A. Wellner, *Efficient and Adaptive
  Estimation for Semiparametric Models*, Johns Hopkins University Press, 1993 (Springer reprint,
  1998).
- M. R. Kosorok, *Introduction to Empirical Processes and Semiparametric Inference*, Springer,
  2008.
- R. J. A. Little and D. B. Rubin, *Statistical Analysis with Missing Data*, 3rd ed., Wiley,
  2020.

Also cited, without locators:

- A. P. Dempster, N. M. Laird and D. B. Rubin, Maximum likelihood from incomplete data via the
  EM algorithm, *J. Roy. Statist. Soc. Ser. B* 39 (1977), 1–38.
- C. A. J. Klaassen, Consistent estimation of the influence function of locally asymptotically
  linear estimators, *Ann. Statist.* 15 (1987), 1548–1562.
- T. A. Louis, Finding the observed information matrix when using the EM algorithm, *J. Roy.
  Statist. Soc. Ser. B* 44 (1982), 226–233.
- D. B. Rubin, *Multiple Imputation for Nonresponse in Surveys*, Wiley, 1987.
- A. A. Tsiatis, *Semiparametric Theory and Missing Data*, Springer, 2006.
- M. J. van der Laan and J. M. Robins, *Unified Methods for Censored Longitudinal Data and
  Causality*, Springer, 2003.
