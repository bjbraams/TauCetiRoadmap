# Roadmap: high-dimensional statistics

**Summary.** This roadmap builds the finite-sample theory of estimation, testing and recovery when
the number of parameters is comparable to or larger than the number of observations:
- exact and stable sparse recovery: restricted nullspace, basis pursuit and the restricted
  isometry property, including the restricted isometry property of sub-Gaussian designs;
- the lasso: optimality conditions, the cone condition, slow and fast rates under compatibility
  and restricted eigenvalue conditions, orthogonal designs, support recovery under mutual
  incoherence, and debiased inference;
- penalized model selection in the Gaussian regression model, and Akaike's and Schwarz's
  criteria;
- minimax rates for sparse estimation in the Gaussian sequence model and in sparse regression;
- false discovery rate control by the Benjamini–Hochberg and Benjamini–Yekutieli procedures;
- low-rank and structured matrices: nuclear-norm trace regression, thresholded covariance
  estimation, neighbourhood selection and the graphical lasso;
- principal components: the Davis–Kahan bound for the leading eigenvector, the spiked
  sub-Gaussian ensemble, and the statistical reading of the Marchenko–Pastur, Bai–Yin and spiked
  covariance limits.

Every probabilistic theorem is split in two: a **deterministic theorem on an event** (the noise
event of the lasso, the restricted eigenvalue event of a random design, the max-norm event of a
sample covariance), and a **probability bound for the event**. The deterministic theorems are
convex analysis and linear algebra; the probability bounds rest on a small toolkit of
sub-Gaussian, chi-squared and net arguments (Layer 1) and on the matrix concentration owned by
[RandomMatrices](../RandomMatrices/README.md).

The material is the standard content of Wainwright, Giraud, Foucart–Rauhut, Bühlmann–van de Geer
and Johnstone (see [References](#references)). Each headline carries a locator in a text listed
under References.

`Suggested.lean` states the headline of every layer against the pinned Mathlib and Tau Ceti, with
the definitions those statements need.

Suggested home: `TauCeti/Statistics/HighDimensional/`, with one subdirectory per layer.

## Scope and ownership

The roadmap is complete when Tau Ceti proves all of the following.

1. **Probabilistic toolkit.** Gaussian variables are sub-Gaussian; tail and maximal inequalities
   for finitely many sub-Gaussian variables; sub-Gaussian random vectors; two-sided chi-squared
   tails and exponential moments of Gaussian projections; sub-exponential products and the
   entrywise concentration of sample covariances; entrywise domination and the Schur test for
   operator norms; trace duality and orthogonal additivity of the nuclear norm; nets of low-rank
   matrices; the binomial bound; the sparse Varshamov–Gilbert packing; and the Kullback–Leibler
   divergence between Gaussian laws with a common covariance.
2. **Sparse recovery.** The restricted nullspace property and its equivalence with exact recovery
   by basis pursuit; the restricted isometry route to it; the robust nullspace property and
   stable recovery under `δ₂ₛ < 4/√41`; and the restricted isometry property of designs with
   independent sub-Gaussian entries.
3. **The lasso.** Existence, optimality conditions and uniqueness of the fit; the basic
   inequality and the cone condition; the slow rate; fast rates under the compatibility and
   restricted eigenvalue conditions; the probability of the noise event; restricted eigenvalues
   from the restricted isometry property and for random designs; orthogonal designs, soft
   thresholding and ridge; support recovery by the primal–dual witness; and debiased inference.
4. **Model selection.** The oracle inequality for penalized model selection over a countable
   family of linear models; the optimism identity behind Akaike's criterion, the overfitting of
   the Akaike selector and the consistency of the Schwarz (BIC) selector in nested models.
5. **Sparse minimax rates.** The risk of soft thresholding at a general threshold; the minimax
   rate `σ² s log(p/s)` in the Gaussian sequence model with the matching soft-threshold
   estimator and the universal threshold; and the minimax rate of sparse regression.
6. **Multiple testing.** False discovery proportion and rate, valid p-values, step-up
   procedures, positive regression dependence; false discovery rate control by
   Benjamini–Hochberg under independence and under positive regression dependence, exactness
   under independent uniform nulls, and the Benjamini–Yekutieli procedure under arbitrary
   dependence.
7. **Low-rank and structured matrices.** Nuclear-norm penalized trace regression; hard
   thresholding of a sample covariance; neighbourhood selection and the graphical lasso for
   Gaussian graphical models.
8. **Principal components.** Perturbation of the leading eigenvector; the leading sample
   eigenvector in the spiked sub-Gaussian ensemble; and the high-dimensional limits of sample
   eigenvalues and eigenvectors in the form statistics uses them: the translation to the
   conventions of RandomMatrices, the centring and scaling of the largest eigenvalue, and the
   inconsistency of the leading sample eigenvector in the spiked model.

The numbers are those of the layers below, and `k.n` names subsection `n` of Layer `k`.

**Not owned here.** The following are used, not built:
- the vocabulary of
  [MathematicalStatisticsFoundations](../MathematicalStatisticsFoundations/README.md): the
  number of nonzero coordinates as `hammingNorm`, the restricted `ℓ¹` norm, the best `s`-sparse
  `ℓ¹` error and the restricted isometry property (9.3); the Benjamini–Hochberg count (9.3);
  the algebra of convergence in probability (8.3) and Slutsky's lemma (8.4);
- the minimax lower-bound toolkit of
  [MathematicalStatisticsNonparametric](../MathematicalStatisticsNonparametric/README.md): Le
  Cam's two-point method, Fano's method and Assouad's lemma. Layer 5 applies them to Gaussian
  location families; the sparse packing it needs (1.5) is not the packing of the full hypercube
  owned there;
- the soft-threshold map, whose definition and oracle inequality at the universal threshold
  belong to MathematicalStatisticsNonparametric (the soft-threshold oracle inequality). 5.1 owns
  the risk bounds at a general threshold;
- random matrix theory, from [RandomMatrices](../RandomMatrices/README.md): the sub-exponential
  definition and Bernstein's inequality for sub-exponential sums (§2.1), nets, norms and
  singular values of matrices with independent sub-Gaussian entries or rows (§2.4), the
  Marchenko–Pastur law (§§3.4, 4.4), the Bai–Yin limits of extreme eigenvalues (§4.5), and the
  spiked sample covariance limits (§7.3).

Every result that is not listed in a layer belongs to the
[boundary list](#beyond-this-roadmap-a-roadmap-for-a-roadmap-do-not-implement).

## Conventions

These are fixed for every target. A statement that departs from them is a different target.

- **Namespace.** The implementation is in `TauCeti`, with Mathlib's `ProbabilityTheory` and
  `MeasureTheory` opened throughout. `Suggested.lean` states the prototypes in the namespace
  `TauCetiRoadmap.MathematicalStatisticsHighDimensional`.
- **Vectors and designs.** Parameters are `β : EuclideanSpace ℝ (Fin p)`, observations
  `y : EuclideanSpace ℝ (Fin n)`, and a design is `X : Matrix (Fin n) (Fin p) ℝ` acting by
  `Matrix.toEuclideanLin X`, written `Xβ`. The norm `‖·‖` of `EuclideanSpace` is the `ℓ²` norm.
  `‖β‖₁` is the restricted `ℓ¹` norm of Foundations 9.3 on `Finset.univ`, and `β_S` is the
  vector equal to `β` on `S` and `0` off `S`; `‖β_S‖₁` is the restricted norm on `S`. The
  `ℓ^∞` norm is never used as a norm: a bound `‖v‖∞ ≤ b` is written `∀ j, |v j| ≤ b`.
  The `j`-th column is `X_j`, and `X_S = X.submatrix id (Subtype.val : S → Fin p)`. The Gram
  matrix is `Σ̂ = XᵀX/n`.
- **Design normalization.** Column normalization is the hypothesis `‖X_j‖²/n ≤ 1` for every `j`,
  stated where used and never built into a definition. Restricted isometry statements are
  stated for the rescaled design `n^{-1/2} X`.
- **Noise.** Sub-Gaussian noise with variance proxy `σ²` means independent coordinates with
  Mathlib's `HasSubgaussianMGF (εᵢ) (σ²) μ`, the proxy an `ℝ≥0`. Gaussian noise `N(0, σ² Iₙ)` is
  the law `(stdGaussian _).map (σ • ·)`, and it is sub-Gaussian with proxy `σ²` by 1.1. A
  sub-Gaussian random vector with proxy `c` (1.1) is one whose every linear form `⟪u, x⟫` has
  `HasSubgaussianMGF` with proxy `c‖u‖²`; this is the row hypothesis of RandomMatrices §2.4.
- **The lasso.** For `λ > 0`, the lasso objective is
  `L(β) = ‖y - Xβ‖²/(2n) + λ‖β‖₁`, and a lasso solution is any `β̂` with
  `IsMinOn L univ β̂`. No measurable selection of a solution is assumed: probabilistic lasso
  theorems are a deterministic statement for every solution on an event, together with a bound
  for the probability of that event.
- **Cones and design constants.** For `S ⊆ Fin p` and `L > 0` the cone is
  `C_L(S) = {δ | ‖δ_{Sᶜ}‖₁ ≤ L‖δ_S‖₁}`. The compatibility constant is the infimum
  `φ(S, L) = inf {|S| ‖Xδ‖²/(n‖δ_S‖₁²) | δ ∈ C_L(S), δ ≠ 0}`, written `κ²(S, L)` in the
  sources; for nonempty `S`, `δ ≠ 0` in the cone forces `δ_S ≠ 0`, so every ratio is defined.
  The restricted eigenvalue condition with constant `κ > 0` is `κ‖δ‖² ≤ ‖Xδ‖²/n` for every
  `δ ∈ C_3(S)`. Both are defined in 3.2; theorems assume `φ(S, 3) > 0` or the restricted
  eigenvalue condition.
- **Matrix norms.** For matrices, `‖·‖` is the Euclidean operator norm of the
  `Matrix.Norms.L2Operator` scope, opened locally. The Frobenius norm is
  `‖A‖_F = (∑ᵢⱼ Aᵢⱼ²)^{1/2}`, the max norm `‖A‖_max = maxᵢⱼ |Aᵢⱼ|` and the `∞ → ∞` norm
  `maxᵢ ∑ⱼ |Aᵢⱼ|`; the last two appear only as explicit hypotheses `∀ i j, |A i j| ≤ b` and
  `∀ i, ∑ j, |A i j| ≤ b`. The nuclear norm of `Θ : Matrix (Fin d₁) (Fin d₂) ℝ` is Tau Ceti's
  `TauCeti.UnitarilyInvariantSeminorm.nuclear` applied to `Matrix.toEuclideanLin Θ`, the sum of
  its singular values. The Frobenius inner product is `⟪A, B⟫_F = ∑ᵢⱼ Aᵢⱼ Bᵢⱼ = tr(AᵀB)`.
- **Eigenvalues** are Mathlib's decreasing `Matrix.IsHermitian.eigenvalues₀`, as in
  RandomMatrices. A leading unit eigenvector of a symmetric `M` is a unit `u` with
  `M u = λ_max(M) u`.
- **Gaussian regression model.** `Y = f + σξ` in `EuclideanSpace ℝ (Fin n)`, with `ξ` of law
  `stdGaussian` and `σ > 0`. Probabilities and expectations are taken under
  `stdGaussian` for `ξ`, so that no ambient probability space is needed. The empirical norm is
  `‖v‖ₙ² = ‖v‖²/n`. Projections are Mathlib's `Submodule.starProjection`.
- **Gaussian sequence model.** `Y = θ + σξ` in `EuclideanSpace ℝ (Fin p)`. Its experiment is the
  Markov kernel `θ ↦ (stdGaussian _).map (fun z ↦ θ + σ • z)`, restricted to a parameter subtype
  by `Kernel.comap`. The minimax risk is Mathlib's `minimaxRisk` with the loss
  `ENNReal.ofReal ‖a - θ‖²`, an infimum over Markov kernels, so randomized estimators are
  included.
- **Multiple testing.** There are `m` hypotheses indexed by `Fin m`, a set `I₀ : Finset (Fin m)`
  of true nulls of size `m₀`, and p-values `p : Ω → Fin m → ℝ`, measurable. A null p-value is
  valid when `μ {pᵢ ≤ t} ≤ t` for every `t ∈ [0, 1]`. For a rejection set `R`, `V = |R ∩ I₀|`
  and the false discovery proportion is `V / max(|R|, 1)`; it is `0` when nothing is rejected,
  which is the convention `0/0 = 0`. The false discovery rate is its expectation.
- **Constants.** "Universal constants" are real numbers chosen before every other quantity:
  the statement is `∃ c C > 0, ∀ …`. Constants "depending only on `K`" are chosen after `K`
  and before everything else.
- **Asymptotic regimes.** A high-dimensional limit is along `n → ∞` with a dimension sequence
  `p : ℕ → ℕ`, `p n ≥ 1` and `p n / n → y`. Almost-sure statements use the corners of one
  infinite i.i.d. array, as in RandomMatrices.
- **Locators** are `(Author, Theorem, printed page)` in the editions listed under
  [References](#references). A locator marked *by the same argument* names the theorem whose
  proof the target follows when the target's hypotheses or constants differ from those printed.

## Exact supplier contracts

### From Mathlib

- **Probability:** `HasSubgaussianMGF` with `HasSubgaussianMGF.measure_ge_le`, `const_mul` and
  `sum_of_iIndepFun` (`Mathlib/Probability/Moments/SubGaussian.lean`); `mgf`; `gaussianReal`,
  `mgf_id_gaussianReal`; `stdGaussian`, `multivariateGaussian`; `iIndepFun`, `IndepFun`,
  `HasLaw`, `condDistrib`, `cdf`, `TendstoInMeasure`.
- **Decision theory and divergences:** `minimaxRisk`, `Kernel.deterministic`, `Kernel.map`,
  `Kernel.comap`, `klDiv` (`Mathlib/InformationTheory/KullbackLeibler/Basic.lean`), `tvDist`.
- **Sparsity:** `hammingNorm`, `hammingDist` (`Mathlib/InformationTheory/Hamming.lean`).
- **Linear algebra:** `Matrix.toEuclideanLin`, the `Matrix.Norms.L2Operator` scope with
  `Matrix.l2_opNorm_def` and `Matrix.l2_opNorm_mulVec`, `Matrix.IsHermitian.eigenvalues₀`,
  `LinearMap.singularValues`
  (`Mathlib/Analysis/InnerProductSpace/SingularValues.lean`), `Matrix.PosDef`,
  `Matrix.PosSemidef`, `Submodule.starProjection`, `Matrix.det`.
- **Optimization:** `IsMinOn`, `ConvexOn`, `StrictConvexOn`.

### From Tau Ceti

- **Gaussian laws:** `TauCeti.Probability.chiSquaredMeasure` with
  `isProbabilityMeasure_chiSquaredMeasure`; `gaussianReal_map_sq`, `mgf_sq_gaussianReal_one`,
  `mgf_sum_mul_sq_pi_gaussianReal` and `iIndepFun.hasLaw_sum_sq_gaussian`
  (`TauCeti/Probability/Distributions/Gaussian/ChiSquared.lean`);
  `map_norm_sq_starProjection_stdGaussian` and
  `HasLaw.norm_sq_orthogonalProjectionOnto_stdGaussian`
  (`TauCeti/Probability/Distributions/Gaussian/Projection.lean`);
  `gaussianCondMean` and `condDistrib_multivariateGaussian`
  (`TauCeti/Probability/Distributions/Gaussian/Conditional/Basic.lean`);
  the lower bound `sqrt_log_card_div_le_integral_sup'_abs` on the expected Gaussian maximum
  (`TauCeti/Probability/Distributions/Gaussian/Maximum.lean`).
- **Information theory:** Pinsker's inequality `TauCeti.etvDist_sq_le_two_mul_klDiv`
  (`TauCeti/InformationTheory/KullbackLeibler/Pinsker.lean`) and the product rule
  `TauCeti.klDiv_prod_prod` (`ChainRule.lean`).
- **Matrices and operators:** `TauCeti.sampleSecondMoment`
  (`TauCeti/Analysis/Matrix/SampleSecondMoment.lean`); the uniform entry bound
  `Matrix.norm_toEuclideanLin_le_of_entry_le` (`TauCeti/Analysis/Matrix/EntrywiseOpNorm.lean`);
  Weyl's inequality `abs_eigenvalue_sub_eigenvalue_le_norm`
  (`TauCeti/Analysis/InnerProductSpace/CourantFischer.lean`); the nuclear seminorm
  `TauCeti.UnitarilyInvariantSeminorm.nuclear` with `nuclear_apply` and
  `nuclear_apply_le_sqrt_finrank_range_mul_frobenius_apply`
  (`TauCeti/Analysis/InnerProductSpace/UnitarilyInvariantSeminorm/`); the subspace Davis–Kahan
  bounds of `TauCeti/Analysis/InnerProductSpace/Projection/SinTheta.lean`, such as
  `Submodule.mul_norm_starProjection_comp_starProjection_le_norm_sub`.
- **Convex analysis and nets:** `TauCeti.subdifferential` with
  `mem_subdifferential_coe_iff_isMinOn_sub` (`TauCeti/Analysis/Convex/Subdifferential.lean`);
  the net bound
  `TauCeti.exists_finset_isCover_sphere`, `(1 + 2/η)^d` points
  (`TauCeti/Analysis/Normed/Module/CoveringNumber.lean`).

### From MathematicalStatisticsFoundations

[MathematicalStatisticsFoundations](../MathematicalStatisticsFoundations/README.md):
- 9.3: `hammingNorm (WithLp.ofLp x)` as the sparsity of `x`; the restricted `ℓ¹` norm
  `∑_{j ∈ S} |xⱼ|`; the best `s`-sparse `ℓ¹` error `σₛ(x)₁` with its attainment on a set of `s`
  largest coordinates; the restricted isometry property of order `s` and constant `δ` with its
  monotonicity; the Benjamini–Hochberg count with its rejection set.
- 8.3: sums, constant multiples and products with bounded sequences of sequences tending to `0`
  in probability.
- 8.4: Slutsky's lemma without separability.

`Suggested.lean` carries local copies of the restricted `ℓ¹` norm, the restricted isometry
property and the Benjamini–Hochberg count, each with a docstring naming 9.3.

### From MathematicalStatisticsNonparametric

[MathematicalStatisticsNonparametric](../MathematicalStatisticsNonparametric/README.md):
- the minimax lower-bound toolkit: Le Cam's two-point method (the bound
  `max_j P_j(d(θ̂, θⱼ) ≥ s) ≥ (1 - TV(P₀, P₁))/2` for `2s`-separated parameters and its risk
  form), Fano's method (`sup_j P_j(d(θ̂, θⱼ) ≥ s) ≥ 1 - (I + log 2)/log M` with the mutual
  information bounded by the average divergence to any reference law), and Assouad's lemma
  with its Kullback–Leibler form;
- the soft-threshold map `η_λ(y) = sign(y)(|y| - λ)₊`, its one-coordinate risk and the two
  one-coordinate risk bounds (6.4);
- the Kullback–Leibler divergences between Gaussian laws (1.3).

### From RandomMatrices

[RandomMatrices](../RandomMatrices/README.md):
- §2.1: the sub-exponential definition (`E exp(λ(Z - EZ)) ≤ exp(K²λ²)` for `|λ| ≤ 1/K`) and
  Bernstein's inequality for independent sums of sub-exponential variables (V Theorem 2.8.1).
- §2.4: the bilinear and quadratic net reductions; the bound
  `P(‖X‖ > CK(√p + √n + t)) ≤ 2exp(-ct²)` for a `p × n` matrix with independent centred
  sub-Gaussian entries of proxy at most `K²` (V Theorem 4.4.5); and, for a matrix with independent centred
  isotropic rows whose linear forms in direction `u` have sub-Gaussian proxy at most `K²‖u‖²`,
  `√N - CK²(√d + t) ≤ s_min ≤ s_max ≤ √N + CK²(√d + t)` with probability at least
  `1 - 2exp(-ct²)` (`N` rows, `d` columns).
- §§3.4, 4.1, 4.4: the Marchenko–Pastur law `MP_y`, the sample covariance
  `sampleCovariance X = XX*/n` of a `p × n` matrix, and `marchenkoPastur_ae`.
- §4.5: `sampleCovariance_extreme_eigenvalues_ae`, `λ_max(S) → (1 + √y)²` almost surely.
- §7.3: the spiked Gaussian sample covariance with `0 < y < 1` and `T_p = diag(ℓ, 1, …, 1)`:
  the threshold `1 + √y`, the outlier limit `ℓ(1 + y/(ℓ - 1))`, the squared overlap limit
  `(1 - y/(ℓ - 1)²)/(1 + y/(ℓ - 1))`, and the subcritical limits.

## How to read the build

Layer 1 is the toolkit: everything probabilistic in Layers 2–8 is a union bound over
sub-Gaussian or sub-exponential tails, a chi-squared tail, or a net argument, and Layer 1 states
each in the exact form used. Layer 2 is the geometry of the `ℓ¹` ball: a matrix recovers every
vector supported on `S` by basis pursuit exactly when its kernel avoids the cone `C_1(S)`, and
the restricted isometry property is a checkable sufficient condition that random designs
satisfy.

Layer 3 is one inequality used many times. Optimality of the lasso gives the basic inequality
`‖XΔ‖²/n ≤ ⟪ε, XΔ⟫/n + λ(‖β‖₁ - ‖β̂‖₁)` for the error `Δ = β̂ - β`. On the noise event
`λ ≥ 2 maxⱼ |⟪X_j, ε⟫|/n` this places `Δ` in the cone `C_3(S)` and bounds the prediction error
by `(3λ/2)‖Δ_S‖₁`; every rate follows by comparing `‖Δ_S‖₁` with `‖XΔ‖` through a design
constant. Layer 7 runs the same argument for the nuclear norm and for the graphical lasso.
Layer 4 is the Gaussian regression model with projections, Layer 5 combines the soft-threshold
risk with the lower-bound toolkit, and Layer 6 is the combinatorics of step-up procedures
together with one monotonicity property of the joint law of the p-values. Layer 8 is
perturbation theory for the leading eigenvector, and the translation of the random matrix
limits into statements about sample covariances.

The layers are in build order. Layers 2, 4 and 6 need only Layer 1 and the suppliers; Layer 3
needs Layer 2 for random designs; Layer 5 needs Layers 1 and 4; Layer 7 needs Layers 1 and 3;
Layer 8 needs Layer 1.

## Layer 1: probabilistic and linear-algebra toolkit

### 1.1 Sub-Gaussian variables and vectors

- `hasSubgaussianMGF_gaussianReal`: a variable with law `gaussianReal 0 v` satisfies
  `HasSubgaussianMGF X v μ`, with equality in the moment generating function, from
  `mgf_id_gaussianReal`. Mathlib has no such lemma.
- Weighted sums: if `ε₁, …, εₙ` are independent with proxies `cᵢ`, then `∑ aᵢ εᵢ` has proxy
  `∑ aᵢ² cᵢ` (`sum_of_iIndepFun` and `const_mul`). In particular `⟪u, ε⟫` has proxy `σ²‖u‖²`
  for sub-Gaussian noise with proxy `σ²`, and `⟪X_j, ε⟫/n` has proxy `σ²‖X_j‖²/n²`.
- Two-sided tail: `μ {t ≤ |Z|} ≤ 2 exp(-t²/(2c))` for `t ≥ 0` and proxy `c`, from
  `measure_ge_le` applied to `Z` and `-Z`.
- **Maximal inequality** (`measure_max_abs_gt_le`): for `Z₁, …, Z_N`, `N ≥ 1`, each with proxy
  `c`, and with no independence assumed,
  `μ {√(2c(log N + t)) < maxⱼ |Zⱼ|} ≤ 2e^{-t}` for `t ≥ 0`, by the union bound. The exceedance
  is strict: with `c = 0` every `Zⱼ` is `0` a.e., and the non-strict event would have
  probability `1`.
- **Expected maximum** (`integral_max_le`): under the same hypotheses
  `E maxⱼ Zⱼ ≤ √(2c log N)` and `E maxⱼ |Zⱼ| ≤ √(2c log(2N))` (Boucheron–Lugosi–Massart,
  Thm 2.5, p. 32, with `ψ(λ) = cλ²/2`). Tau Ceti's `sqrt_log_card_div_le_integral_sup'_abs` is
  the matching lower bound for independent standard Gaussians.
- `IsSubgaussianVector μ x c`, for `x : Ω → E` in a finite-dimensional real inner product
  space: for every `u : E`, `HasSubgaussianMGF (fun ω ↦ ⟪u, x ω⟫) (c * ‖u‖₊²) μ`. A vector with
  independent coordinates of proxy `c` is a sub-Gaussian vector with proxy `c`; a centred
  Gaussian vector `multivariateGaussian 0 Σ` is one with proxy `‖Σ‖`; the image of a
  sub-Gaussian vector under a linear map `A` has proxy `c‖A‖²`.

*Needs:* Mathlib `HasSubgaussianMGF`, `mgf_id_gaussianReal`, `multivariateGaussian`.

**Checks.**

- Gaussian proxy: for `X ~ N(0, 1)`, `E exp(tX) = exp(t²/2)`, so the proxy `1` is attained
  and no proxy `c < 1` works (at `t = 1`, `e^{1/2} > e^{c/2}`).
- Maximal inequality: for `N = 1` and `t = 0` the threshold is `0` and the bound `2` is
  trivially true; for `N = 1`, `c = 0`, `Z₁ = 0` the strict event is empty, while
  `{0 ≤ |Z₁|}` has probability `1 > 2e^{-t}` for `t > log 2`; for `N = 2`, `c = 1`, `t = 1` the threshold is `√(2(log 2 + 1)) ≈ 1.840`.
- Expected maximum: for `N = 1` the bound is `0 ≥ E Z₁`, which is the centring
  `E Z = 0` forced by `HasSubgaussianMGF`.
- `IsSubgaussianVector`: a Rademacher vector in `ℝ²` with independent signs has proxy `1`;
  the vector `(g, g)` with `g ~ N(0, 1)` has proxy `2 = ‖Σ‖` with `Σ = [[1, 1], [1, 1]]`.

### 1.2 Chi-squared tails and Gaussian projections

- For a subspace `K` of `EuclideanSpace ℝ (Fin n)` of dimension `k` and `ξ ~ stdGaussian`,
  `‖P_K ξ‖²` has the law `chiSquaredMeasure k` (Tau Ceti
  `HasLaw.norm_sq_orthogonalProjectionOnto_stdGaussian`).
- **Chi-squared tails** (`chiSquared_tail_upper`, `chiSquared_tail_lower`): for `Z` of law
  `chiSquaredMeasure k` and `t ≥ 0`, `P(Z - k ≥ 2√(kt) + 2t) ≤ e^{-t}` and
  `P(k - Z > 2√(kt)) ≤ e^{-t}` (Boucheron–Lugosi–Massart, §2.4, pp. 28–29: `χ²_k` is a gamma
  variable with `a = k/2`, `b = 2`, so it is sub-gamma on the right with `v = 2k`, `c = 2`, and
  on the left with `v = 2k`, `c = 0`). The proof is the Cramér–Chernoff bound with the
  moment generating function `(1 - 2s)^{-k/2}` from Tau Ceti's `mgf_sum_mul_sq_pi_gaussianReal`.
- **Exponential moment**: `E exp(s‖P_K ξ‖²) = (1 - 2s)^{-k/2}` for `s < 1/2`; in particular
  `E exp(‖P_K ξ‖²/4) = 2^{k/2}`.
- For orthogonal subspaces `K ⊥ K'` the variables `‖P_K ξ‖²` and `‖P_{K'} ξ‖²` are independent.

*Needs:* Tau Ceti `chiSquaredMeasure`, `HasLaw.norm_sq_orthogonalProjectionOnto_stdGaussian`,
`mgf_sum_mul_sq_pi_gaussianReal`.

**Checks.**

- Upper tail, `k = 1`, `t = 1`: the bound is `P(Z ≥ 5) ≤ e^{-1} ≈ 0.368`, while
  `P(χ²₁ ≥ 5) ≈ 0.0253`.
- Lower tail, `k = 4`, `t = 1`: `P(Z < 0) = 0 ≤ e^{-1}`, consistent since `4 - 2√4 = 0`.
- Lower tail, `k = 0`, `t > 0`: `chiSquaredMeasure 0 = dirac 0`, so `P(Z < 0) = 0`; the
  non-strict event `{Z ≤ 0}` would have probability `1 > e^{-t}`, which is why the lower tail is
  strict. The upper tail needs no change: for `k = 0` its event is `{Z ≥ 2t}`, of probability
  `1 = e^0` at `t = 0` and `0` for `t > 0`.
- Exponential moment, `k = 2`: `E exp(Z/4) = (1/2)^{-1} = 2`.

### 1.3 Sub-exponential products and sample covariances

- **Products** (`isSubexponential_mul_sub`): if `U` and `V` (not necessarily independent) have
  `HasSubgaussianMGF` with proxy `σ²`, then `UV - E[UV]` is sub-exponential in the sense of
  RandomMatrices §2.1 with parameter `Cσ²` for a universal `C`. The proof writes
  `4UV = (U + V)² - (U - V)²`, bounds the moment generating function of the square of a
  sub-Gaussian variable by the Gaussian comparison
  `E exp(sW²) ≤ (1 - 2sc)^{-1/2}` for proxy `c` and `0 ≤ s < 1/(2c)`, and recentres. The range
  `s ≥ 0` is needed: for `W = 0`, `c = 1`, `s = -1` the claim would read `1 ≤ 1/√3`. The
  argument only uses it at `s ≥ 0`: for either sign of `λ`, `E exp(λUV)` is bounded by
  Cauchy–Schwarz through `E exp(|λ|(U ± V)²/2)`.
- **Entrywise covariance concentration** (`measure_max_abs_sampleCovariance_sub_gt_le`): for
  independent `x₁, …, xₙ` in `EuclideanSpace ℝ (Fin p)` with common covariance `Σ`, each
  coordinate of each `xᵢ` sub-Gaussian with proxy `σ²`, and `Σ̂ = n⁻¹ ∑ xᵢ xᵢᵀ`, there are
  universal constants `c₀, c₁, c₂ > 0` such that for `n > log p` and `δ > 0`,
  `P(maxⱼₖ |Σ̂ⱼₖ - Σⱼₖ| > σ²(c₀√((log p)/n) + δ)) ≤ c₁ exp(-c₂ n min(δ, δ²))`. The exceedance
  is strict: with `σ = 0` all observations vanish a.e. and `Σ = 0`, and the non-strict event
  would have probability `1` for every `n`.
  The proof is Bernstein's inequality for sub-exponential sums (RandomMatrices §2.1) for each
  entry and the union bound over `p²` entries; the term `c₀√((log p)/n)` absorbs `2 log p`,
  using `n > log p` when `c₀√((log p)/n) > 1`.
- **Operator-norm concentration of a sample covariance** (`norm_sampleCovariance_sub_le`): for
  independent centred isotropic sub-Gaussian vectors `w₁, …, wₙ` in `ℝ^p` with proxy `K²`, with
  probability at least `1 - 2exp(-ct²)`,
  `‖n⁻¹ ∑ wᵢwᵢᵀ - I‖ ≤ 3 max(ε, ε²)` with `ε = CK²(√p + t)/√n`. This is the singular value
  bound of RandomMatrices §2.4 for the `n × p` matrix with rows `wᵢ`, through
  `|s² - 1| ≤ 3 max(|s - 1|, |s - 1|²)`.

*Needs:* 1.1; RandomMatrices §2.1 (sub-exponential variables and Bernstein's inequality), §2.4.

**Checks.**

- Products: for independent `U, V ~ N(0, 1)`, `E exp(sUV) = (1 - s²)^{-1/2}` for `|s| < 1`,
  finite near `0` and infinite at `s = 1`: `UV` is sub-exponential and not sub-Gaussian.
- Products: for `U = V ~ N(0, 1)`, `UV - 1 = U² - 1` has `E exp(s(U² - 1)) = e^{-s}(1 - 2s)^{-1/2}`
  for `s < 1/2`.
- Operator norm: for `p = 1` and Rademacher `wᵢ`, `n⁻¹ ∑ wᵢ² - 1 = 0` exactly.

### 1.4 Operator and nuclear norms

- **Entrywise domination** (`norm_le_norm_of_abs_le`): if `|Mᵢⱼ| ≤ Bᵢⱼ` for every entry, then
  `‖M‖ ≤ ‖B‖`, by `|Mv| ≤ B|v|` coordinatewise. Tau Ceti's
  `Matrix.norm_toEuclideanLin_le_of_entry_le` is the uniform-entry special case only.
- **Schur test** (`norm_le_sqrt_maxRowSum_mul_maxColSum`; symmetric form `norm_le_of_rowSum_le`): `‖A‖² ≤ (maxᵢ ∑ⱼ |Aᵢⱼ|)(maxⱼ ∑ᵢ |Aᵢⱼ|)`.
  For a symmetric `A` this gives `‖A‖ ≤ b` whenever `0 ≤ b` and every row sum `∑ⱼ |Aᵢⱼ|` is at
  most `b` (the sign condition matters only for the empty index type, where `‖A‖ = 0`), and for a symmetric `0–1` matrix with at
  most `s` ones per row, `‖A‖ ≤ s`.
- **`∞ → ∞` bounds**: for `A` with `∀ i, ∑ⱼ |Aᵢⱼ| ≤ b`, `|(Av)ᵢ| ≤ b maxⱼ |vⱼ|`; for a `k × k`
  positive definite `M` with `λ_min(M) ≥ c > 0`, `∑ⱼ |(M⁻¹)ᵢⱼ| ≤ √k/c`.
- **Trace duality** (`abs_frobInner_le_norm_mul_nuclearNorm`):
  `|⟪A, B⟫_F| ≤ ‖A‖ · nuclear(B)` for `A, B : Matrix (Fin d₁) (Fin d₂) ℝ`, by the singular
  value decomposition of `B`.
- **Orthogonal additivity** (`nuclearNorm_add_of_orthogonal`): if `AᵀB = 0` and `ABᵀ = 0` then
  `nuclear(A + B) = nuclear(A) + nuclear(B)`.
- **Low-rank decomposition** (`exists_lowRank_decomposition`): for `Θ*` of rank at most `r` and
  any `Δ`, there are `Δ' + Δ'' = Δ` with `rank Δ' ≤ 2r`, `Θ*ᵀΔ'' = 0`, `Θ*Δ''ᵀ = 0` and
  `⟪Δ', Δ''⟫_F = 0`, so that
  `nuclear(Θ* + Δ) ≥ nuclear(Θ*) + nuclear(Δ'') - nuclear(Δ')`. With Tau Ceti's
  `nuclear_apply_le_sqrt_finrank_range_mul_frobenius_apply`,
  `nuclear(Δ') ≤ √(2r) ‖Δ'‖_F ≤ √(2r) ‖Δ‖_F`.

*Needs:* Mathlib `LinearMap.singularValues`, `Matrix.Norms.L2Operator`; Tau Ceti `nuclear`,
`nuclear_apply`, `nuclear_apply_le_sqrt_finrank_range_mul_frobenius_apply`.

**Checks.**

- Entrywise domination: `M = [[1, -1], [1, 1]]` and `B = [[1, 1], [1, 1]]`: `‖M‖ = √2 ≤ 2 = ‖B‖`.
  The absolute values are needed: `M = -I₂ ≤ 0 = B` entrywise, while `‖M‖ = 1 > 0`.
- Schur test: the `2 × 2` all-ones matrix has row sums `2` and norm `2`, so the bound is
  attained.
- Trace duality: `A = B = diag(1, 0)`: `⟪A, B⟫_F = 1 = ‖A‖ · nuclear(B)`; `A = I₂`, `B = diag(1, -1)`:
  `0 ≤ 2`.
- Orthogonal additivity: `A = diag(1, 0)`, `B = diag(0, 2)`: `nuclear(A + B) = 3 = 1 + 2`; for
  `A = B = diag(1, 0)` the hypothesis fails and `nuclear(2A) = 2` still equals `1 + 1`, while
  `A = diag(1, 0)`, `B = -A` gives `0 ≠ 2`.

### 1.5 Counting, packing and divergences

- **Binomial bound** (`choose_le_exp_mul_div_pow`): `C(p, k) ≤ (ep/k)^k` for `1 ≤ k ≤ p`, so
  `log C(p, k) ≤ k log(ep/k)`.
- **Sparse Varshamov–Gilbert packing** (`exists_sparse_packing`): for `1 ≤ D < p/5` there is a
  set `C` of vectors in `{0, 1}^p` with exactly `D` ones, pairwise Hamming distance greater than
  `D`, and `log |C| ≥ (D/2) log(p/(5D))` (Giraud, Lemma 3.7, p. 65). The proof is the greedy
  construction: a ball of Hamming radius `D` in the exactly-`D`-sparse vectors has at most
  `∑_{j ≤ D/2} C(D, j) C(p - D, j)` points.
- **Nets of low-rank matrices** (`exists_net_lowRank`): for `0 < ε ≤ 1` the set of
  `d₁ × d₂` matrices of rank at most `r` and Frobenius norm `1` has an `ε`-net in the Frobenius
  norm with at most `(9/ε)^{(d₁ + d₂ + 1) r}` points (Candès–Plan 2011), from the
  factorization `UΣVᵀ` and Tau Ceti's `exists_finset_isCover_sphere`.
- **Gaussian divergence** (consumed, not a target here): `klDiv (N(a, σ²I)) (N(b, σ²I)) =
  ENNReal.ofReal (‖a - b‖²/(2σ²))` is MathematicalStatisticsNonparametric 1.3,
  `klDiv_multivariateGaussian`, stated there for `multivariateGaussian a (v • 1)` with `v = σ²`.
  This roadmap writes `N(a, σ²I)` as `(stdGaussian _).map (fun z ↦ a + σ • z)`. The two agree
  because Mathlib defines `multivariateGaussian a S` as the image of `stdGaussian` under
  `x ↦ a + √S x`, and `CFC.sqrt (σ² • 1) = σ • 1` for `σ > 0`.

*Needs:* Mathlib `hammingDist`, `stdGaussian`; Tau Ceti `exists_finset_isCover_sphere`;
MathematicalStatisticsNonparametric 1.3 (Gaussian divergence).

**Checks.**

- Binomial bound: `C(5, 2) = 10 ≤ (5e/2)² ≈ 46.2`; `C(p, p) = 1 ≤ e^p`.
- Sparse packing: `D = 1`, `p = 6`: the six unit vectors are pairwise at distance `2 > 1`, and
  `log 6 ≥ (1/2) log(6/5)`.
- Gaussian divergence: `d = 1`, `a = 1`, `b = 0`, `σ = 1`: `1/2`; the divergence is symmetric
  in `a, b` and vanishes iff `a = b`.

### Examples

- For `p` independent `N(0, σ²)` coordinates the maximal inequality with `t = log p` gives
  `maxⱼ |Zⱼ| ≤ 2σ√(log p)` with probability at least `1 - 2/p`.
- For `n = 100` and `k = 5`, the chi-squared upper tail at `t = 3` gives
  `‖P_K ξ‖² ≤ 5 + 2√15 + 6 ≈ 18.75` with probability at least `1 - e^{-3} ≈ 0.95`.

### Dependencies

Mathlib; Tau Ceti's chi-squared and Gaussian projection laws, nets and nuclear norm;
RandomMatrices §§2.1, 2.4.

## Layer 2: exact and stable sparse recovery

### 2.1 The restricted nullspace property

- `HasRestrictedNullspace X S`: the kernel of `X` meets the cone `C_1(S)` only at `0`, that is
  `Xδ = 0` and `‖δ_{Sᶜ}‖₁ ≤ ‖δ_S‖₁` imply `δ = 0`.
- `IsBasisPursuitSolution X y b`: `b` minimizes `‖·‖₁` on `{b' | Xb' = y}`.
- **Exact recovery** (`hasRestrictedNullspace_iff_basisPursuit`): every `β` supported in `S` is
  the unique basis pursuit solution for `y = Xβ` iff `HasRestrictedNullspace X S` (Wainwright,
  Thm 7.8, p. 202; Foucart–Rauhut, Thm 4.4 and Thm 4.5, p. 79, with the uniform version over
  all `S` with `|S| ≤ s`).

*Needs:* Foundations 9.3 (the restricted `ℓ¹` norm).

### 2.2 From restricted isometry to restricted nullspace

- **`δ₂ₛ < 1/3`** (`hasRestrictedNullspace_of_rip`): if `n^{-1/2}X` has the restricted isometry
  property of order `2s` with a constant `δ < 1/3`, then `HasRestrictedNullspace X S` for every
  `S` with `|S| ≤ s` (Wainwright, Prop 7.11, p. 204). The proof splits `δ_{Sᶜ}` into blocks of
  `s` coordinates in decreasing order of magnitude and uses
  `|⟪Xu, Xv⟫|/n ≤ δ‖u‖‖v‖` for `u, v` with disjoint supports of size at most `s`, the
  polarization form of the restricted isometry property.

*Needs:* 2.1; Foundations 9.3 (the restricted isometry property, the best `s`-sparse error).

### 2.3 Robust nullspace property and stable recovery

Throughout this section `s ≥ 1`. At `s = 0` the restricted isometry hypothesis is empty and the
`ℓ²` bound would divide by `√0`, which Lean reads as `0`: for `A = 0 ∈ ℝ^{1×1}`, `β = 1`,
`y = 0`, `η = 0` the minimizer is `β♯ = 0` and the bound would read `1 ≤ 0`.

- `HasRobustNullspace A s ρ τ`: for every `v` and every `S` with `|S| ≤ s`,
  `‖v_S‖ ≤ ρ‖v_{Sᶜ}‖₁/√s + τ‖Av‖` (the `ℓ²`-robust nullspace property, Foucart–Rauhut, Def 4.21,
  p. 87).
- **Robust nullspace from restricted isometry** (`hasRobustNullspace_of_rip`): if `A` has the
  restricted isometry property of order `2s` with `δ < 4/√41`, then `A` has the `ℓ²`-robust
  nullspace property of order `s` with `0 < ρ < 1` and `τ > 0` depending only on `δ`
  (Foucart–Rauhut, Thm 6.13 and Lemma 6.14, p. 144).
- **Stable recovery** (`stable_recovery`): under the `ℓ²`-robust nullspace property with
  `ρ < 1`, for every `β` and `y` with `‖Aβ - y‖ ≤ η`, every minimizer `β♯` of `‖b‖₁` subject to
  `‖Ab - y‖ ≤ η` satisfies `‖β♯ - β‖₁ ≤ C σₛ(β)₁ + D√s η` and
  `‖β♯ - β‖ ≤ C σₛ(β)₁/√s + Dη`, with `C = 2(1 + ρ)²/(1 - ρ)` and `D = 2(3 + ρ)τ/(1 - ρ)`
  (Foucart–Rauhut, Thm 4.22, p. 88, with the constants of Thm 4.25, p. 89, since
  `‖β♯‖₁ ≤ ‖β‖₁` and `‖A(β♯ - β)‖ ≤ 2η`). Combined with the previous item, for `δ₂ₛ(A) < 4/√41` the
  constants depend only on `δ₂ₛ(A)` (Foucart–Rauhut, Thm 6.12, p. 144). For `η = 0` and `s`-sparse
  `β`, `β♯ = β`.

*Needs:* 2.1, 2.2; Foundations 9.3.

### 2.4 Restricted isometry of sub-Gaussian designs

- **Sub-Gaussian designs** (`rip_of_subgaussian`): there are constants `C, c > 0` depending only
  on `K` such that, if `X` has independent centred entries of variance `1`, each with
  `HasSubgaussianMGF` of proxy `K²`, and `0 < δ < 1`, `1 ≤ s ≤ p`,
  `n ≥ Cδ⁻²s log(ep/s)`, then `n^{-1/2}X` has the restricted isometry property of order `s` and
  constant `δ` with probability at least `1 - 2exp(-cδ²n)` (Foucart–Rauhut, Thm 9.2, p. 273, *by
  the same argument*). The proof applies the singular value bound of RandomMatrices §2.4 to each
  `n × s` column submatrix `X_T`, whose rows are independent isotropic vectors with independent
  coordinates and hence sub-Gaussian vectors with proxy `K²` (1.1), with `t` chosen so that
  `CK²(√s + t)/√n ≤ δ/3`, and takes the union bound over the `C(p, s) ≤ (ep/s)^s` supports (1.5).
- **Consequence for exact recovery**: with `δ = 1/4` and order `2s`, every `s`-sparse vector
  is the unique basis pursuit solution for its measurements, with probability at least
  `1 - 2exp(-c'n)` when `n ≥ C's log(ep/s)`.

*Needs:* 2.2; 1.1, 1.5; RandomMatrices §2.4.

### Examples

- `X = [[1, 1]]` (`n = 1`, `p = 2`) and `S = {0}`: the kernel is spanned by `(1, -1)`, which lies
  in `C_1(S)`, so the restricted nullspace property fails, and indeed `(1, 0)` and `(0, 1)` both
  solve basis pursuit for `y = 1`.
- `X = [[2, 1]]` and `S = {0}`: the kernel is spanned by `(1, -2)`, with
  `‖δ_{Sᶜ}‖₁ = 2 > 1 = ‖δ_S‖₁`, so the property holds, and `(1/2, 0)` is the unique basis
  pursuit solution for `y = 1`.
- Stable recovery constants: `δ = 4/√41 ≈ 0.6247` is the threshold. The identity matrix has
  `‖v_S‖ ≤ ‖v‖`, the robust nullspace property for every `ρ > 0` with `τ = 1`, and
  `C = 2(1 + ρ)²/(1 - ρ) → 2` as `ρ → 0`.

### Dependencies

Layer 1 (1.1, 1.5 for 2.4); Foundations 9.3; RandomMatrices §2.4.

## Layer 3: the lasso

Throughout, `y = Xβ + ε` with `β, ε` arbitrary unless a probability statement is made, `λ > 0`,
`β̂` is any lasso solution and `Δ = β̂ - β`. The **noise event** is
`∀ j, 2|⟪X_j, ε⟫|/n ≤ λ`.

### 3.1 Existence and optimality

- `lassoObjective X y λ β = ‖y - Xβ‖²/(2n) + λ‖β‖₁`; `IsLassoSolution X y λ β̂` is
  `IsMinOn (lassoObjective X y λ) univ β̂`.
- **Existence** (`exists_isLassoSolution`): for `λ > 0` a solution exists, since the objective is
  continuous and coercive.
- **Optimality conditions** (`isLassoSolution_iff`): `β̂` is a solution iff for every `j`,
  `⟪X_j, y - Xβ̂⟫/n = λ sign(β̂ⱼ)` when `β̂ⱼ ≠ 0` and `|⟪X_j, y - Xβ̂⟫/n| ≤ λ` when `β̂ⱼ = 0`.
  The proof is Tau Ceti's `mem_subdifferential_coe_iff_isMinOn_sub` with the subdifferential of
  the `ℓ¹` norm computed coordinatewise. In particular `0` is a solution iff
  `λ ≥ maxⱼ |⟪X_j, y⟫|/n`.
- **Uniqueness of the fit** (`IsLassoSolution.fit_eq`): any two solutions `β̂, β̂'` have
  `Xβ̂ = Xβ̂'` and `‖β̂‖₁ = ‖β̂'‖₁`, by strict convexity of `u ↦ ‖y - u‖²`.
- **Variational inequality** (`IsLassoSolution.variational`): for every solution and every `b`,
  `‖X(β̂ - b)‖²/n ≤ ⟪y - Xb, X(β̂ - b)⟫/n + λ(‖b‖₁ - ‖β̂‖₁)`. This is the first-order condition
  `⟪∇g(β̂), b - β̂⟫ + λ(‖b‖₁ - ‖β̂‖₁) ≥ 0` for the smooth part `g`, with
  `y - Xβ̂ = (y - Xb) - X(β̂ - b)`. It is sharper by a factor `2` than the comparison of objective
  values, which gives only `‖X(β̂ - b)‖²/(2n)` on the left.

*Needs:* Foundations 9.3 (the restricted `ℓ¹` norm); Tau Ceti `subdifferential`.

### 3.2 The cone condition and rates on the noise event

- **Slow rate** (`lasso_slow_rate`): on the noise event, for every `β`,
  `‖XΔ‖²/n ≤ (3λ/2)‖β‖₁ - (λ/2)‖β̂‖₁ ≤ (3λ/2)‖β‖₁`. No sparsity or design condition is used. The
  proof is the variational inequality with `b = β`, `⟪ε, XΔ⟫/n ≤ (λ/2)‖Δ‖₁` on the noise event,
  and `‖Δ‖₁ ≤ ‖β‖₁ + ‖β̂‖₁` (Wainwright, Thm 7.20, p. 217, *by the same argument*; the printed
  constant is `12`).
- **Cone condition** (`lasso_cone`): if `β` is supported in `S` then on the noise event
  `‖XΔ‖²/n + (λ/2)‖Δ_{Sᶜ}‖₁ ≤ (3λ/2)‖Δ_S‖₁`, so `Δ ∈ C_3(S)`. The proof uses
  `‖β‖₁ - ‖β̂‖₁ ≤ ‖Δ_S‖₁ - ‖Δ_{Sᶜ}‖₁`.
- `compatibilityConstant X S L`: the infimum `φ(S, L)` of the Conventions, as `⨅` over the
  nonzero vectors of `C_L(S)`. `HasRestrictedEigenvalue X S L κ`: `κ‖δ‖² ≤ ‖Xδ‖²/n` for every
  `δ ∈ C_L(S)` (van de Geer, Def 2.1, p. 11; Wainwright, (7.22) in §7.3.1).
- **Compatibility rates** (`lasso_compatibility`): for `S` nonempty, `β` supported in `S` and
  `φ = φ(S, 3) > 0`, on the noise event
  `‖XΔ‖²/n ≤ 9λ²|S|/(4φ)` and `‖Δ‖₁ ≤ 2λ|S|/φ`. The first follows from the cone condition and
  `‖Δ_S‖₁² ≤ |S| ‖XΔ‖²/(nφ)`; the second from
  `‖XΔ‖²/n + (λ/2)‖Δ‖₁ ≤ 2λ‖Δ_S‖₁ ≤ ‖XΔ‖²/n + λ²|S|/φ`. The second bound implies the bound
  `6λ|S|/φ` usually stated.
- **Restricted eigenvalue rate** (`lasso_restrictedEigenvalue`): under
  `HasRestrictedEigenvalue X S 3 κ` with `κ > 0`, on the noise event `‖Δ‖ ≤ 3λ√|S|/(2κ)`, and
  `φ(S, 3) ≥ κ` since `‖δ_S‖₁² ≤ |S| ‖δ‖²` (Wainwright, Thm 7.13(a), p. 210, *by the same
  argument*; the printed constant is `3√s λ/κ`).

*Needs:* 3.1.

### 3.3 The probability of the noise event

- **Sub-Gaussian noise** (`measure_lassoNoiseEvent_ge`): if the `εᵢ` are independent with proxy
  `σ²`, `‖X_j‖²/n ≤ b` for every `j`, `t ≥ 0`, and `λ = 2σ√(2b(log p + t)/n)`, then the noise
  event has probability at least `1 - 2e^{-t}`. Each `⟪X_j, ε⟫/n` has proxy at most `bσ²/n`
  (1.1), so `P(2|⟪X_j, ε⟫|/n > λ) ≤ 2e^{-t}/p`, and the union bound over `p` columns concludes.
  Column normalization is `b = 1`.
- **Gaussian noise**: the same holds for `ε ~ N(0, σ²Iₙ)`, through 1.1.

*Needs:* 1.1.

### 3.4 Restricted eigenvalues from restricted isometry

- **Block argument** (`hasRestrictedEigenvalue_of_rip`): if `S` is nonempty and `n^{-1/2}X` has
  the restricted isometry property of order `37|S|` with constant `1/2`, then
  `HasRestrictedEigenvalue X S 3 κ₀` with `κ₀ = ((2/3)(1/√2 - √6/4))² ≈ 0.003989`. The proof
  sorts `Δ_{Sᶜ}` into blocks `T₁, T₂, …` of `36|S|` coordinates in decreasing order of magnitude,
  sets `T₀ = S ∪ T₁`, and uses `∑_{k ≥ 2} ‖δ_{T_k}‖ ≤ ‖δ_{Sᶜ}‖₁/√(36|S|) ≤ ‖δ_S‖/2` on
  `C_3(S)`, so that `‖δ‖ ≤ (3/2)‖δ_{T₀}‖` and
  `‖Xδ‖/√n ≥ (√(1/2) - √(3/2)/2)‖δ_{T₀}‖` (Foucart–Rauhut, Thm 6.9, p. 141, for the block
  decomposition).

*Needs:* 3.2; Foundations 9.3 (the restricted isometry property).

### 3.5 Random designs

- **Sub-Gaussian designs** (`hasRestrictedEigenvalue_of_subgaussian`): there are constants
  `C, c > 0` depending only on `K` such that, for `X` with independent centred entries of
  variance `1` and proxy `K²` and `n ≥ Cs log(ep/s)`, with probability at least `1 - 2e^{-cn}`,
  `HasRestrictedEigenvalue X S 3 κ₀` holds simultaneously for every nonempty `S` with
  `|S| ≤ s`. The proof is 2.4 with `δ = 1/2` at order `min(37s, p)` and 3.4; the restricted
  isometry property of order `p` covers every vector.
- For a random design the deterministic theorems of 3.2 apply to each realization: on the
  intersection of the restricted eigenvalue event and the noise event, every lasso solution
  satisfies `‖Δ‖ ≤ 3λ√|S|/(2κ₀)`. For a design independent of the noise, the noise event is
  bounded conditionally on the design by 3.3 with `b = maxⱼ ‖X_j‖²/n`.

*Needs:* 2.4, 3.2–3.4.

### 3.6 Orthogonal designs, soft thresholding and ridge

- **Orthogonal design** (`isLassoSolution_iff_softThreshold`): if `XᵀX/n = I_p`, the lasso
  solution is unique and is `β̂ⱼ = η_λ(zⱼ) = sign(zⱼ)(|zⱼ| - λ)₊` with `z = Xᵀy/n`. The objective
  is `‖y‖²/(2n) + ∑ⱼ (βⱼ²/2 - zⱼβⱼ + λ|βⱼ|)`, a sum of strictly convex one-dimensional problems.
- **Ridge** (`ridge_eq_of_orthogonal`): under the same design, for `λ ≥ 0`,
  `(XᵀX + λI)⁻¹Xᵀy = nz/(n + λ)`.

*Needs:* 3.1; MathematicalStatisticsNonparametric (the soft-threshold map).

### 3.7 Support recovery by the primal–dual witness

Let `β` be supported in `S` with `|S| = s ≥ 1`, `Σ̂_SS = X_SᵀX_S/n`, and let `Π` be the orthogonal
projection onto the orthogonal complement of the column span of `X_S`.

- **Deterministic theorem** (`lasso_support_recovery`): assume `λ_min(Σ̂_SS) ≥ c_min > 0`, the
  mutual incoherence `max_{j ∉ S} ∑_{k ∈ S} |((X_SᵀX_S)⁻¹X_SᵀX_j)ₖ| ≤ α` with `0 ≤ α < 1`, and
  `λ ≥ (2/(1 - α)) max_{j ∉ S} |⟪X_j, Πε⟫|/n`. Then the lasso solution is unique, it is
  supported in `S`, and `maxⱼ∈S |β̂ⱼ - βⱼ| ≤ B` with
  `B = maxⱼ∈S |(Σ̂_SS⁻¹ X_Sᵀε/n)ⱼ| + λ maxⱼ∈S ∑ₖ∈S |(Σ̂_SS⁻¹)ⱼₖ|`. Every `j ∈ S` with `|βⱼ| > B` has
  `β̂ⱼ ≠ 0` and `sign β̂ⱼ = sign βⱼ` (Wainwright, Thm 7.21, p. 220). The proof constructs the
  restricted solution on `S`, its dual vector `ẑ_{Sᶜ}`, checks strict dual feasibility
  `|ẑⱼ| < 1` for `j ∉ S` from incoherence, and deduces uniqueness from the uniqueness of the fit
  (3.1) and the invertibility of `Σ̂_SS`.
- **Sub-Gaussian noise** (`lasso_support_recovery_prob`): if moreover `p > s`, the `εᵢ` are
  independent with proxy `σ²`, `‖X_j‖ ≤ C√n` for every `j`, `δ > 0`, and
  `λ = (2Cσ/(1 - α))(√(2 log(p - s)/n) + δ)`, then with probability at least `1 - 4e^{-nδ²/2}`
  the conclusions hold and the first term of `B` is at most
  `c_min^{-1/2} σ(√(2(log s)/n) + δ)` (Wainwright, Cor 7.22, p. 220). Each half of the
  probability is a union bound over at most `p - s`, respectively `s`, sub-Gaussian variables
  with proxy `σ²C²/n`, respectively `σ²/(c_min n)` (1.1).

*Needs:* 3.1; 1.1, 1.4 (the `∞ → ∞` bounds).

### 3.8 Debiased estimation

Let `X : Ω → Matrix (Fin n) (Fin p) ℝ` and `ε : Ω → EuclideanSpace ℝ (Fin n)` be independent,
`ε ~ N(0, σ²Iₙ)`, `y = Xβ + ε`, `β̂` any estimator, `Θ̂ = Θ̂(X)` a measurable function of the design
only, `Σ̂ = XᵀX/n` and `β̃ = β̂ + Θ̂Xᵀ(y - Xβ̂)/n`.

- **Exact decomposition** (`debiased_decomposition`):
  `√n(β̃ - β) = Θ̂Xᵀε/√n + √n(I - Θ̂Σ̂)(β̂ - β)`, and each coordinate of the second term is at
  most `√n (maxⱼₖ |(Θ̂Σ̂ - I)ⱼₖ|) ‖β̂ - β‖₁` in absolute value.
- **Conditional law** (`condDistrib_debiased_main`): the conditional law of `Θ̂Xᵀε/√n` given
  `X` is `multivariateGaussian 0 (σ² Θ̂Σ̂Θ̂ᵀ)` almost everywhere, as the image of `N(0, σ²Iₙ)`
  under the linear map `Θ̂(x)xᵀ/√n`.
- **Coverage** (`tendsto_debiased_coverage`): along `n → ∞` with `p = p(n)`, fix a coordinate
  `j` and `α ∈ (0, 1)` and let `z` satisfy `cdf (gaussianReal 0 1) z = 1 - α/2`. Write
  `vⱼ = (Θ̂Σ̂Θ̂ᵀ)ⱼⱼ`. If `√n maxⱼₖ |(Θ̂Σ̂ - I)ⱼₖ| ‖β̂ - β‖₁ → 0` in probability, `σ̂ → σ` in
  probability and `P(vⱼ ≥ c) → 1` for some `c > 0`, then
  `P(|β̃ⱼ - βⱼ| ≤ zσ̂√(vⱼ/n)) → 1 - α`. The proof writes the studentized coordinate as
  `(σ/σ̂)Gₙ + Rₙ`, with `Gₙ` exactly standard Gaussian on `{vⱼ > 0}` by the conditional law and
  `Rₙ → 0` in probability; Slutsky's lemma (Foundations 8.4) and the continuity of the Gaussian
  distribution function at `±z` conclude. On `{vⱼ = 0}` the main term vanishes, and `Gₙ` is
  completed there by an independent standard Gaussian on a product extension of the space, so
  that `Gₙ` is standard Gaussian (`tendsto_debiased_coverage` takes this form).

*Needs:* 3.1; Foundations 8.3, 8.4; Mathlib `condDistrib`, `multivariateGaussian`.

### Examples

- `n = p = 1`, `X = (1)`: the lasso is `η_λ(y)`. For `β = 1`, `ε = -1/4` and `λ = 1/2` the noise
  event holds, `β̂ = η_{1/2}(3/4) = 1/4`, `‖XΔ‖² = 9/16 = 9λ²/4`: the compatibility rate (with
  `φ = 1`) and the restricted eigenvalue rate `|Δ| ≤ 3λ/2` (with `κ = 1`) are attained.
- `X = [[1, 1]]` (`n = 1`, `p = 2`), `S = {0}`: `δ = (1, -1) ∈ C_3(S)` has `Xδ = 0`, so
  `φ(S, 3) = 0` and no restricted eigenvalue condition holds, while the slow rate still applies.
  The solutions for `y = 3`, `λ = 1` are the `β̂ ≥ 0` with `β̂₀ + β̂₁ = 2`, all with the same fit
  `2` and the same `‖β̂‖₁ = 2`.
- `X = √2 I₂` (`n = p = 2`), `S = {0}`: `Σ̂ = I`, `φ(S, 3) = 1` and the restricted eigenvalue
  condition holds with `κ = 1`; the lasso is soft thresholding of `z = Xᵀy/2`.
- Primal–dual witness for the orthogonal design: `α = 0`, `c_min = 1`, and
  `|β̂ⱼ - βⱼ| ≤ |⟪X_j, ε⟫|/n + λ` for `j ∈ S`, which is `B` and is attained when
  `|zⱼ| > λ`.
- Debiasing with `p ≤ n`, `Σ̂` invertible and `Θ̂ = Σ̂⁻¹`: `β̃` is the least-squares estimator
  for every `β̂`, the second term vanishes, and `vⱼ = (Σ̂⁻¹)ⱼⱼ`.
- Ridge for `n = 1`, `X = (1)`, `y = 3`, `λ = 2`: `3/(1 + 2) = 1`.

### Dependencies

Layers 1 and 2 (2.4 for 3.5); Foundations 8.3, 8.4, 9.3; MathematicalStatisticsNonparametric
(the soft-threshold map).

## Layer 4: model selection in the Gaussian regression model

Throughout, `Y = f + σξ` in `EuclideanSpace ℝ (Fin n)` with `ξ ~ stdGaussian`, and `P_K` is the
orthogonal projection onto a subspace `K`.

### 4.1 Penalized model selection

Let `M` be a nonempty countable type, `(S_m)` subspaces of dimensions `d_m`, and `π : M → ℝ` with
`π_m > 0` and `∑ π_m ≤ 1` (summable). For a penalty `pen : M → ℝ` the criterion is
`crit(m, Y) = ‖Y - P_{S_m} Y‖ₙ² + pen(m)`.

- **Selectors** (`exists_measurable_penalizedSelector`): if
  `pen(m) ≥ κσ²(d_m + log(1/π_m))/n` with `κ > 0`, a minimizer of `crit(·, Y)` exists for every
  `Y`, and there is a measurable selector `m̂` with `m̂(Y)` a minimizer. Nonemptiness is needed
  here (for `M` empty there is no map into `M`); the oracle inequality below takes `m̂` as given.
  For fixed `Y` and any `m₀ ∈ M`,
  only finitely many `m` have `pen(m) ≤ crit(m₀, Y)`, since `π_m ≥ exp(-n crit(m₀, Y)/(κσ²))`
  for them and `∑ π_m ≤ 1`. The smallest minimizer in an enumeration of `M` is measurable.
- **Oracle inequality** (`penalized_model_selection`): there is a universal `κ₀` such that for
  every `κ > κ₀` there is `C(κ)` with the following property. For every `n`, `σ > 0`, `f`, family
  `(S_m, π_m)`, penalty with `pen(m) ≥ κσ²(d_m + log(1/π_m))/n`, and measurable selector `m̂`,
  `E‖P_{S_{m̂}} Y - f‖ₙ² ≤ C(κ)(inf_m (‖f - P_{S_m} f‖ₙ² + pen(m)) + σ²/n)`
  (Giraud, Thm 2.2, p. 37; Massart, Thm 4.2, p. 90). Giraud's penalty is
  `Kσ²(√d_m + √(2 log(1/π_m)))²` with `K > 1`, which is at most `4Kσ²(d_m + log(1/π_m))`, so
  `κ₀ = 4` follows from his proof. The proof assigned here replaces his Gaussian concentration
  step by the exponential moment of 1.2: compare the criterion at `m̂` and at a fixed `m`,
  reduce to `σ²‖P_{m'}ξ‖²` with `P_{m'}` the projection onto `S_{m'} + span(f - P_{S_m} f)` of
  dimension at most `d_{m'} + 1`, and bound
  `E sup_{m'} (‖P_{m'}ξ‖² - κ₁(d_{m'} + 1 + log(1/π_{m'})))₊` by a universal constant through
  `E exp(‖P_{m'}ξ‖²/4) = 2^{(d_{m'} + 1)/2}` and `∑ π_{m'} ≤ 1`. This route gives `κ₀ = 8`.

*Needs:* 1.2.

### 4.2 Akaike's and Schwarz's criteria

The Gaussian log-likelihood with known `σ²` is
`ℓ(g; Y) = -(n/2) log(2πσ²) - ‖Y - g‖²/(2σ²)`, maximized over `g ∈ S` at `P_S Y`.

- **Optimism** (`aic_optimism`): for a subspace `S` of dimension `k` and any `f`, with `Y'` an
  independent copy of `Y`, `E[ℓ(P_S Y; Y) - ℓ(P_S Y; Y')] = k`, whether or not `f ∈ S`
  (Akaike 1973). It is the identity
  `E‖Y' - P_S Y‖² - E‖Y - P_S Y‖² = 2kσ²`, from `E‖P_S ξ‖² = k`.
- Fix `J` and integers `k₁ < ⋯ < k_J`, and for each `n ≥ k_J` nested subspaces
  `S₁ ⊂ ⋯ ⊂ S_J` of `EuclideanSpace ℝ (Fin n)` with `dim S_j = k_j`, and `fₙ`. Akaike's criterion
  is `AIC_j = ‖Y - P_{S_j} Y‖²/σ² + 2k_j` and Schwarz's is
  `BIC_j = ‖Y - P_{S_j} Y‖²/σ² + k_j log n`, each `-2ℓ` plus the penalty, up to the constant
  `n log(2πσ²)`. The selectors return the smallest minimizing index.
- **Akaike overfits** (`aic_overfit`): let `j₀ < J` be fixed, `fₙ ∈ S_{j₀}` for every `n`, and,
  if `j₀ > 1`, `‖fₙ - P_{S_{j₀ - 1}} fₙ‖²/log n → ∞`. Then
  `liminf P(Ĵ_AIC > j₀) ≥ P(χ²_d > 2d) > 0` with `d = k_{j₀ + 1} - k_{j₀}`. For every `n`,
  `P(AIC_{j₀ + 1} < AIC_{j₀}) = P(χ²_d > 2d)` exactly, since the difference is
  `2d - ‖(P_{S_{j₀+1}} - P_{S_{j₀}})ξ‖²` and the projection difference has rank `d` (1.2); the
  probability of selecting an index below `j₀` tends to `0` as in the next item.
- **Schwarz is consistent** (`bic_consistent`): under the same hypotheses
  `P(Ĵ_BIC = j₀) → 1`. For `j > j₀`, `P(BIC_j < BIC_{j₀}) = P(χ²_{k_j - k_{j₀}} > (k_j - k_{j₀}) log n) → 0`.
  For `j < j₀`, `BIC_j - BIC_{j₀} = ‖(P_{S_{j₀}} - P_{S_j})Y‖²/σ² - (k_{j₀} - k_j) log n` with
  `‖(P_{S_{j₀}} - P_{S_j}) fₙ‖ ≥ ‖fₙ - P_{S_{j₀-1}} fₙ‖ = aₙ`, and
  `‖a + σg‖² ≥ ‖a‖² - 2σ|⟪a, g⟫|` with `⟪a, g⟫/‖a‖` standard Gaussian, so the probability that
  it is at most `0` tends to `0` because `aₙ²/log n → ∞`. The number of indices is fixed, so the
  union bound concludes.

*Needs:* 1.1, 1.2.

### 4.3 The upper bound for sparse regression

Let `X` be a fixed `n × p` design, `f = Xβ`, and for `m ⊆ Fin p` let `S_m` be the span of the
columns indexed by `m`, `π_m = 2^{-|m|-1} C(p, |m|)^{-1}`.

- The weights satisfy `∑_m π_m = 1 - 2^{-p-1} ≤ 1` and
  `log(1/π_m) ≤ (|m| + 1) log 2 + |m| log(ep/|m|)` for `m` nonempty (1.5).
- **Upper bound** (`sparse_regression_upper`): for every `κ > κ₀` there is `C`, depending only
  on `κ`, such that the penalized estimator of 4.1 with these subspaces and
  `pen(m) = κσ²(d_m + log(1/π_m))/n` satisfies
  `sup {E_f ‖f̂ - f‖² | f ∈ V_D(X)} ≤ Cσ² D log(ep/D)` for `1 ≤ D ≤ p`, where `V_D(X)` is the set
  of `Xβ` with `β` having exactly `D` nonzero coordinates. The oracle term at `m = supp β`
  vanishes, `d_m ≤ D`, and `log(ep/D) ≥ 1` absorbs the remaining terms (Giraud, Thm 2.2, p. 37,
  *by the same argument*).

*Needs:* 4.1; 1.5.

### Examples

- Optimism, `n = k = 1`, `S = ℝ`: `P_S Y = Y`, `E‖Y' - Y‖² = 2σ²`, and the optimism is `1`.
- Akaike's overfitting probability: `P(χ²₁ > 2) ≈ 0.1573` for `d = 1`, `P(χ²₂ > 4) = e^{-2} ≈ 0.1353`
  for `d = 2`.
- Schwarz's criterion against one superfluous dimension: `P(χ²₁ > log n)` is `≈ 0.0319` at
  `n = 100` and `≈ 0.0086` at `n = 1000`.
- Weights for `p = 4`: `∑_m π_m = ∑_{k ≤ 4} 2^{-k-1} = 31/32`.

### Dependencies

Layer 1 (1.1, 1.2, 1.5).

## Layer 5: sparse minimax rates

Throughout, `Θ_s = {θ ∈ EuclideanSpace ℝ (Fin p) | hammingNorm θ ≤ s}`, the Gaussian sequence
experiment is `P_θ = N(θ, σ²I)` and minimax risks are Mathlib's `minimaxRisk` for the squared
loss, as in the Conventions.

### 5.1 The risk of soft thresholding

- `softThresholdRisk λ μ = E(η_λ(μ + Z) - μ)²` for `Z ~ N(0, 1)`.
- **One-coordinate bounds** (consumed, not targets here): for `λ ≥ 0`,
  `softThresholdRisk λ 0 ≤ e^{-λ²/2}` and
  `softThresholdRisk λ μ ≤ softThresholdRisk λ 0 + min(1 + λ², μ²)`
  (Johnstone, (8.7), p. 220, and Lemma 8.3, p. 220). These are
  MathematicalStatisticsNonparametric 6.4, `softThresholdRisk_zero_le` and `softThresholdRisk_le`,
  which also own `softThreshold` and `softThresholdRisk`; this roadmap carries local copies of the
  two definitions only.
- **Scaled vector form**: for `Y ~ N(θ, σ²I)`,
  `E‖η_{σλ}(Y) - θ‖² ≤ σ² ∑ⱼ (e^{-λ²/2} + min(1 + λ², θⱼ²/σ²))`, coordinatewise.
- **Known sparsity** (`softThreshold_sparse_risk_le`): for `1 ≤ s`, `2s ≤ p`, `θ ∈ Θ_s` and the
  threshold `σ√(2 log(p/s))`, the risk is at most `2σ²s(1 + log(p/s))`, hence at most
  `(2 + 2/log 2) σ² s log(p/s)`.
- **Universal threshold** (`softThreshold_universal_risk_le`): for `θ ∈ Θ_s` and the threshold
  `σ√(2 log p)`, the risk is at most `σ²(1 + s(1 + 2 log p)) ≤ (2 log p + 1)(s + 1)σ²`. This is
  the soft-threshold oracle inequality of MathematicalStatisticsNonparametric at the universal
  threshold, recovered from the one-coordinate bounds.

*Needs:* MathematicalStatisticsNonparametric 6.4 (the soft-threshold map and its one-coordinate
risk bounds); Mathlib `gaussianReal`.

### 5.2 The lower bound for sparse regression

Let `X` be an `n × p` design, `1 ≤ D_max`, `5D_max ≤ p`, and let `c̲` and `c̄` be the infimum and
supremum of `‖Xβ‖/‖β‖` over nonzero `β` with `hammingNorm β ≤ 2D_max`, with `c̲ > 0`. The model is
`Y = f + σξ` with `f ∈ V_D(X)` (4.3).

- **Lower bound** (`sparse_regression_lower`): there is a universal `c > 0` such that for every
  such design and `1 ≤ D ≤ D_max`,
  `minimaxRisk ≥ c (c̲/c̄)² σ² D log(p/(5D))`, the minimax risk over `V_D(X)` for the loss
  `‖f̂ - f‖²` (Giraud, Thm 3.5, p. 64, with a universal constant in place of the printed
  `e/(4(2e + 1)²)`). Two regimes:
  - if `(D/2) log(p/(5D)) ≥ 4 log 2`, Fano's method with the packing of 1.5: for `ω ∈ C` put
    `f_ω = X(aω)` with `a² = σ² log(p/(5D))/(4c̄²)`. Then `‖f_ω - f_ω'‖² ≥ c̲²a²D`, and the divergence
    to the reference `N(0, σ²I)` is `‖f_ω‖²/(2σ²) ≤ (1/4) log |C|` (1.5, the Gaussian divergence),
    so every estimator errs with probability at least `1/2`;
  - otherwise `D log(p/(5D)) < 8 log 2`, and Le Cam's two-point method with `f₀ = Xβ₀`,
    `f₁ = X(β₀ + (σ/c̄)e_j)` for a `β₀` with exactly `D` positive coordinates and `j` in its
    support gives risk at least `(c̲/c̄)²σ²/16`, through Pinsker's inequality (Tau Ceti `etvDist_sq_le_two_mul_klDiv`).
- **Matching rate**: with 4.3, for `D ≤ p/25` the upper and lower bounds differ by a factor
  depending only on `c̲/c̄`, since `log(ep/D) ≤ (1 + (1 + log 5)/log 5) log(p/(5D))` when
  `p/(5D) ≥ 5`.

*Needs:* 1.5, 4.3; MathematicalStatisticsNonparametric (Le Cam's two-point method, Fano's
method); Tau Ceti `etvDist_sq_le_two_mul_klDiv`.

### 5.3 The minimax rate in the Gaussian sequence model

- **Sparse minimax rate** (`sparse_minimax_rate`): there are universal `0 < c ≤ C` such that
  for `σ > 0`, `1 ≤ s` and `2s ≤ p`,
  `cσ²s log(p/s) ≤ minimaxRisk ≤ Cσ²s log(p/s)` over `Θ_s` (Johnstone, Prop 8.20, p. 243, in the
  form `σ²s(1 + log(p/s))`, comparable since `log(p/s) ≥ log 2`). The upper bound is the
  deterministic kernel of soft thresholding at `σ√(2 log(p/s))` (5.1). For the lower bound:
  - if `25s ≤ p`, 5.2 with `X = I_p` (`c̲ = c̄ = 1`) and `D = s`, since `V_s(I) ⊆ Θ_s` and
    `log(p/(5s)) ≥ log(p/s)/2`;
  - if `25s > p`, then `log(p/s) < log 25`, and Assouad's lemma on the cube
    `{σω | ω ∈ {0, 1}^S}` for a fixed `S` with `|S| = s`, whose neighbours have divergence `1/2`,
    gives risk at least `σ²s/16`.
- **Universal threshold**: if moreover `s ≤ p^a` with `0 ≤ a < 1` and `p ≥ 3`, the risk bound of
  5.1 at `σ√(2 log p)` is within a factor depending only on `a` of the minimax risk. When
  `2s ≤ p` this is `log(p/s) ≥ (1 - a) log p`; when `2s > p`, `p < 2^{1/(1 - a)}` bounds `log p`.

*Needs:* 5.1, 5.2; MathematicalStatisticsNonparametric (Assouad's lemma); Mathlib
`minimaxRisk`, `Kernel.deterministic`.

### Examples

- `softThresholdRisk 0 0 = 1`, the risk of `Y` itself; `softThresholdRisk 1 0 ≈ 0.1507 ≤ e^{-1/2}`;
  `softThresholdRisk 2 5 ≈ 4.996 ≤ 1 + 2² = 5`.
- Known sparsity, `p = 100`, `s = 5`: the threshold is `σ√(2 log 20) ≈ 2.448σ` and the risk bound
  `10σ²(1 + log 20) ≈ 39.96σ²`.
- Universal threshold, `p = 100`, `s = 5`: `σ²(1 + 5(1 + 2 log 100)) ≈ 52.05σ²`.

### Dependencies

Layers 1 and 4 (4.3); MathematicalStatisticsNonparametric (Le Cam, Fano, Assouad, the
soft-threshold map); Tau Ceti's Pinsker inequality.

## Layer 6: multiple testing

Throughout, the hypotheses, the null set `I₀` with `m₀ = |I₀|`, the p-values `p : Ω → Fin m → ℝ`
and the false discovery proportion are as in the Conventions, and `μ` is a probability measure.

### 6.1 Procedures and dependence

- `falseDiscoveryProportion I₀ R = |R ∩ I₀| / max(|R|, 1)` for `R : Finset (Fin m)`; it lies in
  `[0, 1]` and is `0` for `R = ∅`. The false discovery rate of a measurable rejection rule
  `R(ω)` is `∫ falseDiscoveryProportion I₀ (R ω) ∂μ`.
- `IsValidPValue μ q`: `μ {q ≤ t} ≤ t` for every `t ∈ [0, 1]`.
- **Step-up procedures**: for a nondecreasing `β : ℕ → ℝ` with `β ≥ 0` and `α > 0`, the
  thresholds are `t_k = αβ(k)/m`; the step-up count `k̂` is the largest `k ≤ m` with at least `k`
  p-values at most `t_k` (`0` if there is none), and the rejection set is `{i | pᵢ ≤ t_{k̂}}` when
  `k̂ ≥ 1` and `∅` otherwise. For `k̂ ≥ 1` the rejection set has exactly `k̂` elements.
- **Benjamini–Hochberg** is `β(k) = k`, and its step-up count is the Benjamini–Hochberg count of
  Foundations 9.3 (`stepUpCount_id_eq_bhCount`). Equivalently, with ordered p-values
  `p_(1) ≤ ⋯ ≤ p_(m)`, `k̂ = max {i | p_(i) ≤ iα/m}`, and the procedure rejects the hypotheses
  of `p_(1), …, p_(k̂)`.
- **Benjamini–Yekutieli** is `β(k) = k/H_m` with `H_m = ∑_{j ≤ m} 1/j`.
- A set `D ⊆ Fin m → ℝ` is increasing when `x ∈ D` and `x ≤ y` coordinatewise imply `y ∈ D`.
- `IsWPRD μ p I₀` (weak positive regression dependence): for every `i ∈ I₀` and every
  measurable increasing `D`, `u ↦ μ({p ∈ D} ∩ {pᵢ ≤ u}) / μ{pᵢ ≤ u}` is nondecreasing on
  `{u | 0 < μ{pᵢ ≤ u}}` (the hypothesis of Giraud, Thm 10.5, p. 213).
- `IsPRDS μ p I₀` (positive regression dependence on the subset `I₀`): for every `i ∈ I₀` there
  is a version `κ` of `condDistrib p (pᵢ) μ` such that `t ↦ κ t D` is nondecreasing for every
  measurable increasing `D` (Dickhaus, Def 5.1, p. 72). Conditional probabilities given
  `pᵢ = t` are defined only almost everywhere, and this is the form that makes "nondecreasing in
  `t`" meaningful.
- **Independence gives PRDS** (`isPRDS_of_indepFun`): if for every `i ∈ I₀` the variable `pᵢ` is
  independent of `(pⱼ)_{j ≠ i}`, then `IsPRDS μ p I₀`, with the version
  `κ t = (law of the rest) placed at pᵢ = t`, monotone because `D` is increasing in coordinate `i`.
  Null p-values independent of each other and of the non-null p-values satisfy this hypothesis.
- **PRDS gives WPRD** (`isWPRD_of_isPRDS`): the ratio is the average of `t ↦ κ t D` over the law
  of `pᵢ` restricted to `(-∞, u]`, and averages of a nondecreasing function over initial
  segments are nondecreasing in `u`.

*Needs:* Foundations 9.3 (the Benjamini–Hochberg count); Mathlib `condDistrib`, `IndepFun`.

### 6.2 Benjamini–Hochberg

- **FDR control** (`bh_fdr_le`): for `α ∈ (0, 1)`, valid null p-values and `IsWPRD μ p I₀`,
  the false discovery rate of Benjamini–Hochberg is at most `αm₀/m ≤ α` (Giraud, Thm 10.5,
  p. 213, whose proof gives the factor `m₀/m`; Dickhaus, Thm 5.3, p. 80). The proof writes the rate as
  `∑_{i ∈ I₀} ∑_{k ≥ 1} k⁻¹ μ({pᵢ ≤ αk/m} ∩ {k̂ = k})`, observes that `{k̂ ≥ k}` is a decreasing
  event in `p`, and combines WPRD for the increasing complements with validity
  `μ{pᵢ ≤ αk/m} ≤ αk/m` by Abel summation in `k`.
- Under independence of each null p-value from the others, and under `IsPRDS`, the bound holds
  by 6.1.
- **Exactness** (`bh_fdr_eq`): if each null `pᵢ` is uniform on `[0, 1]` (`μ{pᵢ ≤ t} = t` for
  `t ∈ [0, 1]`) and independent of `(pⱼ)_{j ≠ i}`, the false discovery rate equals `αm₀/m`
  (Dickhaus, Thm 5.3, p. 80). The proof conditions on the other p-values: `k̂ = k` with
  `pᵢ ≤ αk/m` holds for `pᵢ` in an interval `[0, αk/m]` determined by the others.

*Needs:* 6.1.

### 6.3 Arbitrary dependence

- **General step-up bound** (`stepUp_fdr_le`): for any joint law with valid null p-values and a
  nondecreasing `β ≥ 0`, the step-up procedure with thresholds `αβ(k)/m` has false discovery
  rate at most `α(m₀/m) (∑_{j=1}^{m-1} β(j)/(j(j + 1)) + β(m)/m)` (Giraud, Thm 10.2, p. 209,
  whose sum `∑_{j ≥ 1} β(min(j, m))/(j(j + 1))` has this finite form). The proof uses
  `1/k = ∑_{j ≥ k} 1/(j(j + 1))` to write the rate as a sum over `j` of probabilities
  `μ{pᵢ ≤ αβ(min(j, m))/m}`, each at most `αβ(min(j, m))/m` by validity.
- **Benjamini–Yekutieli** (`by_fdr_le`): with `β(k) = k/H_m` the sum equals `1`, so the false
  discovery rate is at most `αm₀/m` for every joint law of valid null p-values (Dickhaus,
  Thm 5.5, p. 81; Giraud, Cor 10.3, p. 211).

*Needs:* 6.1.

### Examples

- Benjamini–Hochberg, `p = (0.01, 0.04, 0.5)`, `α = 0.1`: the thresholds are
  `(0.0333, 0.0667, 0.1)`, `k̂ = 2`, and the first two hypotheses are rejected; this is the
  count of Foundations 9.3.
- Benjamini–Yekutieli on the same p-values: `H₃ = 11/6`, thresholds
  `(0.0182, 0.0364, 0.0545)`, `k̂ = 1`, and only the first hypothesis is rejected.
- Exactness for `m = m₀ = 2`, independent uniform p-values: `R ≥ 1` iff `min pᵢ ≤ α/2` or
  `max pᵢ ≤ α`, with probability `(α - α²/4) + α²/4 = α`, and the proportion is `1` whenever
  `R ≥ 1`; so the rate is `α = αm₀/m`.
- `IsValidPValue`: a uniform `q` is valid; `q = U/2` with `U` uniform is not, since
  `μ{q ≤ 1/4} = 1/2`.
- Benjamini–Yekutieli sum for `m = 3`: `(1/2 + 1/3)/H₃ + (3/H₃)/3 = (5/6 + 1)·(6/11) = 1`.

### Dependencies

Foundations 9.3; Mathlib `condDistrib`.

## Layer 7: low-rank and structured matrices

### 7.1 Nuclear-norm trace regression

One observes `yᵢ = ⟪Xᵢ, Θ*⟫_F + wᵢ`, `i < n`, for `Θ* : Matrix (Fin d₁) (Fin d₂) ℝ`; write
`𝔛Θ = (⟪Xᵢ, Θ⟫_F)ᵢ ∈ ℝⁿ` and `G = n⁻¹ ∑ wᵢXᵢ`. The estimator `Θ̂` is any minimizer of
`‖y - 𝔛Θ‖²/(2n) + λ nuclear(Θ)`, which exists for `λ > 0`. For `Θ*` with column space `U` and
row space `V`, the decomposition of 1.4 is `Δ'' = P_{U⊥} Δ P_{V⊥}`, `Δ' = Δ - Δ''`, and the
nuclear cone is `C(Θ*) = {Δ | nuclear(Δ'') ≤ 3 nuclear(Δ')}`.

- **Deterministic theorem** (`nuclear_trace_regression_det`): if `rank Θ* ≤ r`,
  `λ ≥ 2‖G‖` and `‖𝔛Δ‖²/n ≥ κ‖Δ‖_F²` for every `Δ ∈ C(Θ*)` with `κ > 0`, then
  `Θ̂ - Θ* ∈ C(Θ*)` and `‖Θ̂ - Θ*‖_F ≤ 3λ√(2r)/(2κ)`. The proof is the variational inequality of
  3.1, which holds for any norm penalty with the same proof, then trace duality
  `⟪w, 𝔛Δ⟫/n = ⟪G, Δ⟫_F ≤ ‖G‖ nuclear(Δ)`, the decomposition inequality of 1.4, and
  `nuclear(Δ') ≤ √(2r)‖Δ‖_F` (Wainwright, Prop 10.6, p. 319, *by the same argument*).
- **Restricted isometry of the Gaussian ensemble** (`rankRIP_gaussian`): there are universal
  `C, c > 0` such that if the `Xᵢ` have independent standard normal entries and
  `n ≥ CR(d₁ + d₂)`, then with probability at least `1 - 2e^{-cn}`,
  `‖Δ‖_F²/2 ≤ ‖𝔛Δ‖²/n ≤ 3‖Δ‖_F²/2` for every `Δ` of rank at most `R`. For fixed `Δ`,
  `‖𝔛Δ‖²/‖Δ‖_F²` has the law `χ²ₙ` (1.2); the net of 1.5 and the standard extension from a net to
  all low-rank matrices conclude (Candès–Plan 2011).
- **Restricted strong convexity from restricted isometry** (`rsc_of_rankRIP`): if `rank Θ* ≤ r`
  and the restricted isometry of order `74r` holds with `δ = 1/2`, then
  `‖𝔛Δ‖²/n ≥ κ₀‖Δ‖_F²` on `C(Θ*)` with the `κ₀` of 3.4. The proof is the block argument of 3.4
  applied to the singular value decomposition of `Δ''` in blocks of rank `72r`, with
  `T₀ = Δ' + (first block)` of rank at most `74r`.
- **Gaussian ensemble** (`nuclear_trace_regression_gaussian`): there are universal
  `c₀, c, C, c₁, c₂ > 0` such that if the `Xᵢ` have independent standard normal entries, the `wᵢ`
  are independent `N(0, σ²)` and independent of the design, `rank Θ* ≤ r`, `n > cr(d₁ + d₂)`,
  `0 < δ ≤ 1` and `λ = c₀σ(√((d₁ + d₂)/n) + δ)`, then with probability at least
  `1 - c₁ exp(-c₂nδ²)`, `‖Θ̂ - Θ*‖_F² ≤ Cσ²(r(d₁ + d₂)/n + rδ²)` (Wainwright, Cor 10.10, p. 323,
  *by the same argument*). The noise event: conditionally on `w`, `G` has independent
  `N(0, ‖w‖²/n²)` entries, so the norm bound of RandomMatrices §2.4 and the chi-squared tail
  `‖w‖² ≤ 5nσ²` (1.2, `t = n`) give `‖G‖ ≤ λ/2` with probability at least
  `1 - 2exp(-cnδ²) - e^{-n}`.

*Needs:* 3.1, 1.2, 1.4, 1.5; RandomMatrices §2.4.

### 7.2 Thresholded covariance estimation

Let `x₁, …, xₙ` be independent centred vectors in `EuclideanSpace ℝ (Fin p)` with covariance
`Σ`, `Σ̂ = n⁻¹ ∑ xᵢxᵢᵀ`, `T_λ(M)ⱼₖ = Mⱼₖ 1{|Mⱼₖ| > λ}` the hard-threshold operator, and `A` the
`0–1` matrix with `Aⱼₖ = 1` iff `Σⱼₖ ≠ 0`; `s` is the largest number of nonzero entries in a row
of `Σ`.

- **Deterministic theorem** (`norm_hardThreshold_sub_le`): if `|Σ̂ⱼₖ - Σⱼₖ| ≤ λ` for all `j, k`,
  then `‖T_λ(Σ̂) - Σ‖ ≤ 2λ‖A‖ ≤ 2sλ` (Wainwright, Thm 6.23, p. 181; Bickel–Levina 2008). Each
  entry satisfies `|T_λ(Σ̂)ⱼₖ - Σⱼₖ| ≤ 2λAⱼₖ`: where `Σⱼₖ = 0` the entry `Σ̂ⱼₖ` is thresholded
  to `0`, and elsewhere either it is kept, with error at most `λ`, or it is removed, with
  `|Σⱼₖ| ≤ |Σ̂ⱼₖ| + λ ≤ 2λ`. Entrywise domination and the Schur test (1.4) conclude.
- **Sub-Gaussian vectors** (`hardThreshold_covariance_prob`): if each coordinate of each `xᵢ`
  has proxy `σ²`, there are universal `c₀, c₁, c₂ > 0` such that for `n > log p`, `δ > 0` and
  `λ = σ²(c₀√((log p)/n) + δ)`, the hypothesis of the deterministic theorem holds with
  probability at least `1 - c₁ exp(-c₂n min(δ, δ²))` (1.3). With `δ = √((log p)/n)`,
  `‖T_λ(Σ̂) - Σ‖ ≤ 2(c₀ + 1)sσ²√((log p)/n)` with probability at least `1 - c₁p^{-c₂}`. The
  printed constants of Wainwright (`8` and `8e^{-n min(δ, δ²)/16}`, Lemma 6.26, p. 183) are not
  used.

*Needs:* 1.3, 1.4.

### 7.3 Neighbourhood selection

Let the observations be `n` independent `N(0, Σ)` vectors in `ℝ^p` with `Σ` positive definite,
`Θ = Σ⁻¹`, `Σⱼⱼ ≤ 1`, and `N(j) = {k ≠ j | Θⱼₖ ≠ 0}` with `|N(j)| ≤ m`.

- **Gaussian regression** (`gaussian_regression_coeff`): the conditional mean of coordinate
  `j` given the others is `∑_{k ≠ j} (-Θⱼₖ/Θⱼⱼ) xₖ`, and the residual is `N(0, 1/Θⱼⱼ)`, independent
  of the other coordinates, with `1/Θⱼⱼ ≤ Σⱼⱼ ≤ 1`. The support of the coefficients is `N(j)`.
  This is the block form of Tau Ceti's `gaussianCondMean` and `condDistrib_multivariateGaussian`.
- **Neighbourhood selection** (`neighbourhood_selection`): there are universal
  `c₀, c₁, c₂, c₃ > 0` such that the following holds. Assume `n ≥ c₁ m log p`; for each `j`, with
  `Γ` the covariance of the coordinates other than `j`,
  `max_{k ∉ N(j)} ∑_{l ∈ N(j)} |(Γ_{k,N(j)} Γ_{N(j),N(j)}⁻¹)ₗ| ≤ 1 - α` for some `α ∈ (0, 1]`, and
  `max_{k ∈ N(j)} ∑_{l ∈ N(j)} |(Σ_{N(j),N(j)}⁻¹)ₖₗ| ≤ b` with `b ≥ 1`. Run the lasso of each
  coordinate on the others with `λ = c₀α⁻¹(√((log p)/n) + δ)`, `0 < δ ≤ 1`, and join the
  estimated neighbourhoods by the "and" or the "or" rule. Then with probability at least
  `1 - c₂ exp(-c₃n min(δ², 1/m))` both rules include no false edge and include every edge with
  `|Θⱼₖ| ≥ 7bλ max(Θⱼⱼ, Θₖₖ)`, that is, every edge whose two regression coefficients are at
  least `7bλ` in absolute value (Wainwright, Thm 11.12, p. 361, whose statement has the weaker
  condition `|Θⱼₖ| ≥ 7bλ`; its proof bounds the regression coefficients and gives the condition
  stated here). The proof applies 3.7 to each node regression, with the sample incoherence,
  minimum eigenvalue and `∞ → ∞` bounds of the `N(j)`-blocks of `Σ̂` derived from the population
  ones through 1.3 and RandomMatrices §2.4, and the noise term bounded conditionally on the
  design (1.1).

*Needs:* 3.7, 1.1, 1.3; RandomMatrices §2.4; Tau Ceti `gaussianCondMean`.

### 7.4 The graphical lasso

The graphical lasso objective is
`F(Θ) = tr(ΘΣ̂) - log det Θ + λ ∑_{j ≠ k} |Θⱼₖ|` on positive definite `Θ`.

- **Existence and uniqueness** (`existsUnique_graphicalLasso`): for `λ > 0` and `Σ̂ⱼⱼ > 0` for
  every `j`, `F` has a unique minimizer on the positive definite matrices, by strict convexity of
  `-log det` and coercivity: off-diagonal entries are penalized and diagonal entries are
  controlled by `tr(ΘΣ̂)` and `-log det Θ`.
- **Deterministic theorem** (`graphicalLasso_frobenius_det`): let `Θ*` be positive definite with
  at most `m` nonzero entries per row, the diagonal included, `Σ = Θ*⁻¹`, `λ > 0`,
  `|Σ̂ⱼₖ - Σⱼₖ| ≤ λ/2` for all `j, k`, and `3(‖Θ*‖ + 1)²λ√(mp) < 1`. Then
  `‖Θ̂ - Θ*‖_F² ≤ 9(‖Θ*‖ + 1)⁴mpλ²` (Wainwright, Prop 11.9, p. 355, whose hypothesis
  `6(‖Θ*‖ + 1)²λ√(mp) < 1` implies the one here). The proof: on the segment from `Θ*` to `Θ̂` all
  matrices are positive definite and `F` is at most `F(Θ*)`; for `D` on it with `‖D‖_F ≤ 1`, the
  Hessian `Θ⁻¹ ⊗ Θ⁻¹` gives curvature `κ = (‖Θ*‖ + 1)^{-2}`, the score `Σ̂ - Σ` gives
  `|⟪Σ̂ - Σ, D⟫_F| ≤ (λ/2)‖D‖₁`, and the support `S` of `Θ*` (with `|S| ≤ mp`) gives
  `0 ≥ F(Θ* + D) - F(Θ*) ≥ (κ/2)‖D‖_F² - (3λ/2)√(mp)‖D‖_F`, so `‖D‖_F ≤ 3λ√(mp)/κ < 1`, which
  excludes `‖Θ̂ - Θ*‖_F` above this value.
- **Covariance-error event** (`graphicalLasso_covarianceEvent_prob`): if each coordinate of the
  observations has proxy `σ²`, there are universal `c₀, c₁, c₂ > 0` such that for `n > log p`,
  `0 < δ ≤ 1` and `λ = c₀σ²(√((log p)/n) + δ)`, the event `maxⱼₖ |Σ̂ⱼₖ - Σⱼₖ| ≤ λ/2` has
  probability at least `1 - c₁ exp(-c₂nδ²)` (1.3). This is only the covariance hypothesis of the
  deterministic theorem. Its smallness hypothesis `3(‖Θ*‖ + 1)²λ√(mp) < 1` is deterministic and
  is not implied: for `p = m = 1`, `δ = 1`, `σ = 1` and observations of variance `ε ≤ 1`, one has
  `Θ* = 1/ε` and `λ ≥ c₀`, so the condition fails for small `ε` at every `n`. Combining the two
  therefore needs the explicit restriction `3(‖Θ*‖ + 1)²c₀σ²(√((log p)/n) + δ)√(mp) < 1`, which
  holds for instance when `n > 36c₀²(‖Θ*‖ + 1)⁴σ⁴mp log p` and
  `δ < (6c₀(‖Θ*‖ + 1)²σ²√(mp))⁻¹` (Wainwright,
  Prop 11.9, p. 355, also keeps the smallness condition as a separate assumption). Under both,
  the estimator exists: `Σ̂` is positive semidefinite by construction, and `Σⱼⱼ ≥ λ_min(Σ) =
  ‖Θ*‖⁻¹ > λ/2` (the smallness condition with `m, p ≥ 1` gives `λ < 1/(3(‖Θ*‖ + 1)²)`), so
  `Σ̂ⱼⱼ > 0` on the event and `existsUnique_graphicalLasso` applies.

*Needs:* 1.3; Mathlib `Matrix.det`, `Matrix.PosDef`, `StrictConvexOn`.

### Examples

- Thresholding: `Σ = I₂`, `Σ̂ = [[1.1, 0.05], [0.05, 0.95]]`, `λ = 0.1`: the max-norm hypothesis
  holds, `T_λ(Σ̂) = diag(1.1, 0.95)`, and `‖T_λ(Σ̂) - Σ‖ = 0.1 ≤ 2λ‖I‖ = 0.2`.
- Trace regression with `d₁ = d₂ = 1`: the nuclear norm is `|θ|` and the estimator is the
  one-dimensional lasso.
- Graphical lasso with `p = 1`: no penalty applies and `Θ̂ = 1/Σ̂`.
- Neighbourhood regression for `Σ = [[1, ρ], [ρ, 1]]`, `|ρ| < 1`:
  `Θ = (1 - ρ²)⁻¹[[1, -ρ], [-ρ, 1]]`, the coefficient `-Θ₁₂/Θ₁₁ = ρ` and the residual variance
  `1/Θ₁₁ = 1 - ρ²`.

### Dependencies

Layers 1 and 3 (3.1, 3.7); RandomMatrices §2.4; Tau Ceti's Gaussian conditioning.

## Layer 8: principal components

### 8.1 Perturbation of the leading eigenvector

Let `E` be a finite-dimensional real inner product space, `Σ, P : E →L[ℝ] E` self-adjoint,
`θ*` a unit vector with `Σθ* = γθ*`, and `ν > 0` with `⟪u, Σu⟫ ≤ (γ - ν)‖u‖²` for every
`u ⟂ θ*`; for a symmetric matrix this says that `γ = γ₁` is the largest eigenvalue and
`γ₁ - γ₂ ≥ ν`.

- **Davis–Kahan for the leading eigenvector** (`leading_eigenvector_perturbation`): if
  `‖P‖ < ν/2`, then the largest eigenvalue of `Σ + P` is simple, `Σ + P` has a leading unit
  eigenvector `θ̂`, unique up to sign, and with the sign chosen so that `⟪θ̂, θ*⟫ ≥ 0`,
  `‖θ̂ - θ*‖ ≤ 2‖(I - θ*θ*ᵀ)Pθ*‖/(ν - 2‖P‖)` (Wainwright, Thm 8.5, p. 243). Simplicity is Weyl's
  inequality (Tau Ceti `abs_eigenvalue_sub_eigenvalue_le_norm`): the gap of `Σ + P` is at least
  `ν - 2‖P‖ > 0`. For the bound, write `θ̂ = √(1 - t²) θ* + t z` with `z ⟂ θ*` a unit vector and
  `t ∈ [0, 1]`, compare `⟪θ̂, (Σ + P)θ̂⟫ ≥ ⟪θ*, (Σ + P)θ*⟫`, and use
  `‖θ̂ - θ*‖ ≤ √2 t` together with the gap.
- Positive semidefiniteness of `Σ` is not needed. The subspace bounds of Tau Ceti's `SinTheta` file bound the
  angle by `‖P‖/(ν - ‖P‖)`; the residual `‖(I - θ*θ*ᵀ)Pθ*‖` of this target is smaller, and it is
  what the spiked ensemble needs.

*Needs:* Tau Ceti `abs_eigenvalue_sub_eigenvalue_le_norm`.

### 8.2 The spiked sub-Gaussian ensemble

Let `θ*` be a unit vector in `ℝ^p`, `ν > 0`, and `xᵢ = √ν ξᵢ θ* + wᵢ`, `i < n`, with all `ξᵢ`, `wᵢ`
independent, `ξᵢ` centred of variance `1` with proxy `1`, and `wᵢ` centred with covariance `I_p`
and `IsSubgaussianVector` with proxy `1`. Then `Σ = νθ*θ*ᵀ + I_p`, with gap `ν` and leading
eigenvector `θ*`, and `Σ̂ = n⁻¹ ∑ xᵢxᵢᵀ`.

- **Spiked ensemble** (`spiked_leading_eigenvector`): there are universal `c₀, c₁, c₂ > 0` such
  that, if `n > p`, `((ν + 1)/ν²)(p/n) ≤ 1/128` and `δ > 0`, then with probability at least
  `1 - c₁ exp(-c₂n min(√ν δ, νδ²))`, every leading unit eigenvector `θ̂` of `Σ̂` with
  `⟪θ̂, θ*⟫ ≥ 0` satisfies `‖θ̂ - θ*‖ ≤ c₀√(((ν + 1)/ν²)(p/n)) + δ` (Wainwright, Cor 8.7, p. 245).
  The proof applies 8.1 with `P = Σ̂ - Σ`, split as
  `ν(n⁻¹∑ ξᵢ² - 1)θ*θ*ᵀ + √ν(θ*vᵀ + vθ*ᵀ) + (n⁻¹∑ wᵢwᵢᵀ - I)` with `v = n⁻¹∑ ξᵢwᵢ`: the first term
  by Bernstein's inequality for the sub-exponential `ξᵢ² - 1` (1.3), the second by a `1/2`-net of
  the sphere (Tau Ceti `exists_finset_isCover_sphere`) and the sub-exponential products
  `ξᵢ⟪u, wᵢ⟫`, and the third by the operator-norm bound of 1.3.

*Needs:* 8.1; 1.1, 1.3; Tau Ceti `exists_finset_isCover_sphere`.

### 8.3 High-dimensional limits of sample covariances

Here `X : Matrix (Fin n) (Fin p) ℝ` has rows the observations, and the sample covariance is
`XᵀX/n`, a `p × p` matrix.

- **Translation** (`transpose_mul_self_div_eq_sampleCovariance`): `XᵀX/n` is RandomMatrices'
  `sampleCovariance Xᵀ = XᵀX/n` for the `p × n` matrix `Xᵀ` (§4.1), equal to Tau Ceti's
  `sampleSecondMoment` of the rows of `X`, with aspect ratio `y = p/n`. The corners of an infinite
  i.i.d. array transpose to corners of the transposed array.
- **Global law and largest eigenvalue**: for the `n × p(n)` corners of an infinite real i.i.d.
  array with mean `0` and variance `1`, `p(n) ≥ 1` and `p(n)/n → y ∈ (0, ∞)`, almost surely the
  empirical spectral measures of `XᵀX/n` converge weakly to `MP_y`, and under a finite fourth
  moment `λ_max(XᵀX/n) → (1 + √y)²` almost surely. These are `marchenkoPastur_ae` (§4.4) and
  `sampleCovariance_extreme_eigenvalues_ae` (§4.5) through the translation; the target is the
  instantiation (`marchenkoPastur_sampleCov_ae`, `largest_eigenvalue_sampleCov_ae`).
- **Edge centring and scaling** (`tendsto_tracyWidom_centering`): with
  `μ_{n,p} = (√(n - 1) + √p)²/n` and
  `σ_{n,p} = (√(n - 1) + √p)((n - 1)^{-1/2} + p^{-1/2})^{1/3}/n`, if `p/n → y ∈ (0, ∞)` then
  `μ_{n,p} → (1 + √y)²` and `n^{2/3} σ_{n,p} → (1 + √y)(1 + 1/√y)^{1/3}` (Yao–Zheng–Bai, (11.3),
  p. 217). These are the centring and scaling of the Tracy–Widom limit of the boundary list.
- **Spiked covariance** (`spiked_sampleCov_ae`): let the rows of `X` be independent
  `N(0, diag(ℓ, 1, …, 1))`, `ℓ > 1`, and `p(n)/n → y ∈ (0, 1)`. Almost surely,
  `λ_max(XᵀX/n) → ℓ(1 + y/(ℓ - 1)) = ℓ + yℓ/(ℓ - 1)` when `ℓ > 1 + √y` and `→ (1 + √y)²` when
  `ℓ ≤ 1 + √y`; and for unit leading eigenvectors `û`,
  `⟪û, e₁⟫² → ((ℓ - 1)² - y)/((ℓ - 1)(ℓ - 1 + y))` when `ℓ > 1 + √y` and `→ 0` otherwise. This is
  RandomMatrices §7.3 through the translation, with `T_p = diag(ℓ, 1, …, 1)` and
  `XᵀX/n = T_p^{1/2}(ZZᵀ/n)T_p^{1/2}` for `Z` with standard Gaussian entries, together with the
  identity `(1 - y/(ℓ - 1)²)/(1 + y/(ℓ - 1)) = ((ℓ - 1)² - y)/((ℓ - 1)(ℓ - 1 + y))`
  (`spikeOverlap_eq`) (Yao–Zheng–Bai, Thm 11.3, p. 220, and Thm 11.5, p. 223).
- **Inconsistency of the leading sample eigenvector** (`spikeOverlap_mem_Ioo`,
  `tendsto_spikeOverlap`): for `y > 0` and `ℓ > 1 + √y` the limit
  `((ℓ - 1)² - y)/((ℓ - 1)(ℓ - 1 + y))` lies in `(0, 1)`; it tends to `0` as `ℓ ↓ 1 + √y` and to
  `1` as `ℓ → ∞`. Hence, almost surely, `|⟪û, e₁⟫|` does not tend to `1`, and `û` is not a
  consistent estimator of `±e₁` (Yao–Zheng–Bai, Cor 11.6, p. 225).

*Needs:* RandomMatrices §§4.1, 4.4, 4.5, 7.3; Tau Ceti `sampleSecondMoment`.

### Examples

- Davis–Kahan: `Σ = diag(2, 1)` (`ν = 1`, `θ* = e₁`) and `P = [[0, 1/4], [1/4, 0]]`: the bound is
  `2 · (1/4)/(1 - 1/2) = 1`, and the leading eigenvector `(0.9732, 0.2298)` of `Σ + P` is at
  distance `0.2313` from `e₁`. With `P = diag(-1/2, 1/2)`, `‖P‖ = ν/2` and `Σ + P = (3/2)I` has no
  unique leading eigenvector: the strict inequality is needed.
- Spiked covariance with `y = 1/4`: the threshold is `ℓ = 3/2` with bulk edge `9/4`; for `ℓ = 2`
  the outlier is `5/2` with squared overlap `3/5`, and for `ℓ = 3` it is `27/8` with `5/6`.
- Edge centring, `y = 1`: `μ_{n,n} → 4` and `n^{2/3}σ_{n,n} → 2 · 2^{1/3} ≈ 2.520`.

### Dependencies

Layer 1 (1.1, 1.3 for 8.2); Tau Ceti's Weyl inequality and nets; RandomMatrices §§4.1, 4.4,
4.5, 7.3.

## Beyond this roadmap (a roadmap for a roadmap; do not implement)

The following material is recorded only to fix the boundary. Contributors should not attempt it
under this roadmap.

- **Edge fluctuations of sample covariances**: the Tracy–Widom limit
  `(λ_max(XᵀX/n) - μ_{n,p})/σ_{n,p} ⇒ F₁` for Gaussian `X` with `p/n → y ∈ (0, ∞)`
  (Johnstone 2001; Yao–Zheng–Bai, Thm 11.1, p. 216, and (11.3), p. 217), and its complex
  analogue with `F₂`. It needs the edge asymptotics of the Laguerre ensembles, which
  RandomMatrices (§§5.3, 8.4, 8.5) does not reach: it proves the Tracy–Widom laws for the
  Gaussian unitary and orthogonal ensembles only. 8.3 owns the centring and scaling.
- **Spiked models outside RandomMatrices §7.3**: the spike limits and eigenvector overlaps for
  `y ≥ 1`, for non-Gaussian entries, and for several spikes of equal size (Yao–Zheng–Bai,
  Cor 11.6, p. 225, covers all `y > 0`); fluctuations of spiked eigenvalues (the
  Baik–Ben Arous–Péché transition).
- **Constants that rest on other tools**: the explicit constant `e/(4(2e + 1)²)` of the sparse
  regression lower bound (Giraud, Thm 3.5, p. 64), which uses Birgé's lemma; the constants `10`
  and `2e^{-2nδ²}` of Wainwright's trace-regression corollary, which use the Gordon–Slepian
  comparison inequality; the printed constants of Wainwright's covariance-thresholding and
  graphical-lasso statements (Thm 6.23, p. 181; Prop 11.9, p. 355). 5.2, 7.1, 7.2 and 7.4 state
  universal constants.
- **Gaussian comparison**: Slepian's and Gordon's inequalities, Gaussian widths, and the
  phase transitions of basis pursuit.
- **Further estimators**: the square-root and scaled lasso, estimation of the noise level, the
  elastic net, the group lasso, SLOPE, nonconvex penalties, the Dantzig selector, matrix
  completion, sparse principal components and their minimax rates.
- **Construction of debiasing matrices**: the nodewise lasso and the conditions under which
  `√n maxⱼₖ |(Θ̂Σ̂ - I)ⱼₖ| ‖β̂ - β‖₁ → 0` for random designs; 3.8 takes them as hypotheses.
- **Further multiple testing**: adaptive procedures (Storey), knockoffs, online false
  discovery rate control, and family-wise error rate procedures.
- **Sharp asymptotics**: the asymptotic minimax constant `2σ²s log(p/s)` (Johnstone, Thm 8.21,
  p. 243), information-theoretic lower bounds for graphical model selection, and the exact
  asymptotics of the lasso risk.
- Every result not listed in a layer.

## Prior formalization

The layers are formalized in `CKSD/Nonparametric/` of
[lean-CKSD](https://github.com/bjbraams/lean-CKSD), the Core Knowledge of Statistics and Data
Science project. There:
- the lasso basic inequality and compatibility bounds, the Benjamini–Hochberg bound under
  independence, the soft-threshold minimax bounds (with `c = 1/512`, `C = 17`), exact and stable
  sparse recovery, thresholded covariance with the Schur test, and the penalized model selection
  oracle inequality (with `κ₀ = 8`, `C = 23`) are proved;
- the graphical-model and Tracy–Widom statements are stated with admitted proofs.

The completions this roadmap adds are not there: the slow rate and the restricted eigenvalue
route of 3.2 and 3.4–3.5, support recovery, debiasing, the
PRDS theory and the Benjamini–Yekutieli bound, trace regression, the Davis–Kahan residual bound
and the spiked ensemble. The map below follows lean-CKSD's numbering of its synopsis items
(SYNOPSIS103, items 33–38, 41–44, 47–55) and is not prescriptive:

| Layer | Synopsis items | lean-CKSD files |
|---|---|---|
| 1 | supporting | Nonparametric: GaussianProjection, LowerBounds |
| 2 | 48, 49 | Nonparametric/SparseRecovery: Basic, Nullspace, Robust |
| 3 | 34, 41, 42, 43, 50 | Nonparametric: HighDimensional, Models |
| 4 | 35, 36, 47 (upper bound) | Nonparametric: ShapeAndSelection, GaussianProjection |
| 5 | 33, 47 (lower bound) | Nonparametric: Models, LowerBounds |
| 6 | 37, 44 | Nonparametric: HighDimensional |
| 7 | 51, 52, 53 | Nonparametric: CovarianceThresholding, GraphicalModels |
| 8 | 38, 54, 55 | Nonparametric: EmpiricalCovariance, TracyWidom |

Related libraries:
- [Statlib](https://github.com/stat-lib/statlib) proves the testing identity
  `inf_ψ (P₀(ψ = 1) + P₁(ψ = 0)) = 1 - tvDist/2`, the Bretagnolle–Huber inequality, tensorization
  of the divergence and Fano-type bounds for Bayes risks; these sit under the lower-bound toolkit
  that Layer 5 consumes.
- The Mathlib pull request
  [#39168](https://github.com/leanprover-community/mathlib4/pull/39168) (subgradients of the
  absolute value and of the `ℓ¹` norm) is prior art for the optimality conditions of 3.1. The
  open pull requests [#44525](https://github.com/leanprover-community/mathlib4/pull/44525)
  (Schatten classes on Hilbert spaces), [#41477](https://github.com/leanprover-community/mathlib4/pull/41477)
  (Hilbert–Schmidt operators) and [#44994](https://github.com/leanprover-community/mathlib4/pull/44994)
  (the trace of continuous linear maps) concern infinite-dimensional operator ideals; the
  finite-dimensional nuclear norm of 1.4 and 7.1 is Tau Ceti's.

## References

The locators refer to these editions; page numbers are printed page numbers.

- M. J. Wainwright, *High-Dimensional Statistics: A Non-Asymptotic Viewpoint*, Cambridge
  University Press, 2019.
- C. Giraud, *Introduction to High-Dimensional Statistics*, 2nd ed., CRC Press, 2022.
- S. Foucart and H. Rauhut, *A Mathematical Introduction to Compressive Sensing*, Birkhäuser,
  2013.
- S. van de Geer, *Estimation and Testing Under Sparsity*, Lecture Notes in Mathematics 2159,
  Springer, 2016.
- I. M. Johnstone, *Gaussian Estimation: Sequence and Wavelet Models*, book manuscript, version
  of 2019.
- T. Dickhaus, *Simultaneous Statistical Inference*, Springer, 2014.
- P. Massart, *Concentration Inequalities and Model Selection*, Lecture Notes in Mathematics
  1896, Springer, 2007.
- S. Boucheron, G. Lugosi and P. Massart, *Concentration Inequalities*, Oxford University Press,
  2013.
- J. Yao, S. Zheng and Z. Bai, *Large Sample Covariance Matrices and High-Dimensional Data
  Analysis*, Cambridge University Press, 2015.

Also cited:

- H. Akaike, Information theory and an extension of the maximum likelihood principle, *2nd
  International Symposium on Information Theory*, Akadémiai Kiadó, 1973, 267–281.
- P. J. Bickel and E. Levina, Covariance regularization by thresholding, *Ann. Statist.* 36
  (2008), 2577–2604.
- E. J. Candès and Y. Plan, Tight oracle inequalities for low-rank matrix recovery from a
  minimal number of noisy random measurements, *IEEE Trans. Inform. Theory* 57 (2011),
  2342–2359.
- I. M. Johnstone, On the distribution of the largest eigenvalue in principal components
  analysis, *Ann. Statist.* 29 (2001), 295–327.
