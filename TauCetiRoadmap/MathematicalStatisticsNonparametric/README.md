# Roadmap: nonparametric statistics

**Summary.** This roadmap builds the theory of nonparametric inference on Mathlib's measure
theory, Markov kernels, divergences and Hilbert spaces:
- divergences between probability measures (Hellinger, chi-squared, Kullback–Leibler, total
  variation) and the inequalities between them;
- the minimax lower-bound toolkit: reduction to testing, Le Cam's two-point method, Fano's
  method, the Varshamov–Gilbert bound and Assouad's lemma;
- ranks, signed ranks and linear rank statistics, their exact null laws and their asymptotics,
  locally most powerful and asymptotically optimal rank tests, the Hodges–Lehmann estimator;
- goodness of fit: distribution-freeness and the limit laws of the Kolmogorov–Smirnov and
  Cramér–von Mises statistics, the Kolmogorov distribution, a Dvoretzky–Kiefer–Wolfowitz bound;
- smoothing: kernels of order `ℓ`, kernel density estimation, linear smoothers, local
  polynomial regression, Stone's consistency theorem, cross-validation, reproducing kernels and
  smoothing splines, and the minimax rates over Hölder and Sobolev classes;
- the Gaussian sequence model: ellipsoids, Pinsker's theorem, soft thresholding, the
  chi-bar-squared law and the nonparametric detection boundary;
- shape constraints: isotonic regression and its risk, the Grenander estimator and Chernoff's
  limit, log-concave maximum likelihood;
- functional data: covariance operators on a separable Hilbert space, the Karhunen–Loève
  expansion, the Hilbertian central limit theorem, functional principal components and
  functional linear regression.

The material is the graduate content of Tsybakov, Johnstone, van der Vaart (Chapters 13, 15, 19
and 24), Groeneboom–Jongbloed, Samworth–Shah, Fan–Gijbels and Hsing–Eubank (see
[References](#references)). Each headline carries a locator in a text listed under References or
a proof route.

**This roadmap is a supplier.** Layers 1 and 2 and the soft-threshold section 6.4 are
self-contained: they need only Mathlib, Tau Ceti and
[MathematicalStatisticsFoundations](../MathematicalStatisticsFoundations/README.md) (6.4 also uses
the finite form of 6.1), and their headline statements are the contract used by the high-dimensional
statistics roadmap MathematicalStatisticsHighDimensional. The remaining layers also consume the
empirical-process, contiguity and argmax material of the asymptotic statistics roadmap
MathematicalStatisticsAsymptotic (see [Exact supplier contracts](#exact-supplier-contracts)).

`Suggested.lean` states the headlines of every layer against the pinned Mathlib and Tau Ceti,
with the definitions those statements need.

Suggested home: `TauCeti/Statistics/Nonparametric/`, with one subdirectory per layer.

## Scope and ownership

The roadmap is complete when Tau Ceti proves all of the following.

1. **Divergences.** The Hellinger affinity and distance, the chi-squared divergence, the
   Kullback–Leibler complements (finite products, Gaussian laws, binary divergence), and the
   comparison inequalities of Le Cam, Pinsker, Bretagnolle–Huber and the chi-squared bound,
   with the testing affinity `1 - tvDist / 2`.
2. **Minimax lower bounds.** Reduction of estimation to testing, Le Cam's two-point bounds in
   total variation, Hellinger and Kullback–Leibler form, the Varshamov–Gilbert bound, Fano's
   inequality with the mutual-information bound, Assouad's lemma with its metric form, and the
   corollaries for Mathlib's `minimaxRisk`.
3. **Exact rank theory.** Ranks and signed ranks and their null laws, linear rank statistics
   with their means and variances, exact and approximate scores, score-generating functions of
   location and scale families, the sign test, the Wilcoxon signed-rank and Mann–Whitney laws,
   Kendall's tau and Spearman's rho under independence, the Kruskal–Wallis statistic, the
   Hodges–Lehmann estimator, and the distribution-freeness of the one- and two-sample
   Kolmogorov–Smirnov and Cramér–von Mises statistics. The Kolmogorov distribution and the
   Cramér–von Mises limit law.
4. **Rank and goodness-of-fit asymptotics.** Hájek's projection and the rank central limit
   theorem, the limits of the classical rank statistics, locally most powerful rank tests and
   their asymptotic optimality, the Chernoff–Savage inequality, the Hodges–Lehmann limit, the
   Kolmogorov–Smirnov limit and the identification of the Kolmogorov law, a
   Dvoretzky–Kiefer–Wolfowitz bound, the Cramér–von Mises limit, the two-sample
   Kolmogorov–Smirnov limit and its consistency, and the Kolmogorov–Smirnov statistic with
   estimated parameters.
5. **Smoothing.** Hölder and Sobolev classes, kernels of order `ℓ`, bias, variance, asymptotic
   normality and mean integrated squared error of the kernel density estimator, universal `L¹`
   consistency, linear smoothers and the leave-one-out identity, Nadaraya–Watson and local
   polynomial asymptotics in the interior and at the boundary, Stone's theorem,
   cross-validation, the representer theorem, smoothing splines as linear smoothers, and the
   minimax rates of density estimation and of Hölder regression.
6. **The Gaussian sequence model.** Ellipsoids, periodic Sobolev classes as ellipsoids,
   Pinsker's linear minimax theorem and its asymptotic minimaxity, the Sobolev rate and constant,
   the soft-threshold oracle inequality, the chi-bar-squared law for polyhedral cones, and the
   detection boundary.
7. **Shape constraints.** Isotonic least squares and its max–min and convex-minorant
   characterizations, its risk bound and the matching lower bound, the Grenander estimator, the
   switching relation, the local empirical-process limit and the cube-root limit with Chernoff's
   distribution, and log-concave
   maximum likelihood with its Hellinger rates.
8. **Functional data.** The covariance operator of a square-integrable random element of a
   separable Hilbert space, its eigen-expansion, the Karhunen–Loève expansion, Gaussian measures
   with a given trace-class covariance, the Hilbertian central limit theorem, the asymptotics of
   functional principal components and their optimality, and functional linear regression.

The numbers are those of the layers below, and `k.n` names subsection `n` of Layer `k`.

**Not owned here.** The following are used, not built:
- the vocabulary of
  [MathematicalStatisticsFoundations](../MathematicalStatisticsFoundations/README.md): tests,
  the law of the ranks (5.1), U-statistics (2.4), convergence in probability and in law with
  Slutsky's lemma and the delta method (Layer 8), i.i.d. sequences (8.5), contiguity (8.6), the
  empirical distribution function and the sample quantile (9.1), the statistical form of total
  variation and the Kolmogorov–Smirnov statistic (9.2), and the kernel density estimator (9.3).
  This roadmap proves the asymptotic and minimax theory of these objects, not their definitions
  or their finite-sample identities;
- the empirical-process toolkit: weak convergence in `ℓ^∞(T)`, the classical Donsker theorem for
  the empirical distribution function with the Brownian bridge limit, Donsker theorems for
  bracketing and VC classes, maximal inequalities, and the argmax continuous-mapping theorem,
  owned by MathematicalStatisticsAsymptotic. The one triangular-array empirical-process limit
  this roadmap needs, the local empirical process at the cube-root scale (7.4), is owned here;
- the asymptotic theory of experiments: the Lindeberg–Feller and multivariate central limit
  theorems, asymptotic normality of nondegenerate U-statistics with the Hoeffding projection,
  local asymptotic normality of smooth models, Le Cam's third lemma, the asymptotic power
  envelope, and Pitman efficiency with the efficiencies `3/π` of the Wilcoxon test and
  `108/125` of the Hodges–Lehmann bound, all owned by MathematicalStatisticsAsymptotic. Layer 4
  applies them to rank statistics;
- Wiener measure, Brownian motion and Brownian bridges as processes, owned by the
  StochasticCalculus roadmap (its Wiener measure on `C(ℝ≥0, ℝ)` and its Brownian bridges). This
  roadmap uses Mathlib's `IsBrownianReal` predicate and never constructs a process;
- the Kullback–Leibler divergence, its chain rule, its tensorization for two factors, Pinsker's
  inequality and McDiarmid's inequality, already proved in Tau Ceti;
- trace-class operators as an operator ideal, owned by the OperatorTheory roadmaps; Layer 8 uses
  Tau Ceti's approximation numbers `ContinuousLinearMap.singularValue` and
  `ContinuousLinearMap.nuclearENorm` as the trace norm and introduces no second trace-class
  carrier;
- the high-dimensional theory (sparse minimax rates, the Lasso, multiple testing), which consumes
  Layers 1 and 2 and 6.4 and belongs to MathematicalStatisticsHighDimensional.

Every result that is not listed in a layer belongs to the
[boundary list](#beyond-this-roadmap-a-roadmap-for-a-roadmap-do-not-implement).

## Conventions

These are fixed for every target. A statement that departs from them is a different target.

- **Namespace.** The implementation is in the namespace TauCeti, with Mathlib's `ProbabilityTheory`
  and `MeasureTheory` opened throughout. `Suggested.lean` states the prototypes in the namespace
  `TauCetiRoadmap.MathematicalStatisticsNonparametric`.
- **Families, tests and samples** are those of
  [MathematicalStatisticsFoundations](../MathematicalStatisticsFoundations/README.md): a family
  is `P : Θ → Measure X` with `[∀ θ, IsProbabilityMeasure (P θ)]`; a test is a measurable
  `φ : X → ℝ` with values in `[0, 1]`; a sample of size `n` is `x : Fin n → E` with the law
  `Measure.pi (fun _ : Fin n ↦ P)`; i.i.d. sequences are Foundations'
  `IsIndependentIdenticallyDistributed μ X P` (8.5).
- **Estimators are Markov kernels.** An estimator with values in `Y` is a Markov kernel
  `κ : Kernel X Y`, `[IsMarkovKernel κ]`, as in Mathlib's `minimaxRisk`; a deterministic
  estimator `T` enters as `Kernel.deterministic T hT`. The law of the estimate under `P θ` is
  `κ ∘ₘ P θ`. Every lower bound of Layers 2, 5, 6 and 7 is stated for all Markov kernels, so it
  covers randomized estimators. The corollaries for Mathlib's `minimaxRisk ℓ P` take
  `P : Kernel Θ X` and `ℓ : Θ → Y → ℝ≥0∞`.
- **Risks of unbounded losses are extended integrals.** A risk with an unbounded nonnegative
  loss, such as `∫⁻ y, ENNReal.ofReal (d y θ ^ 2) ∂(κ ∘ₘ P θ)`, is a lower Lebesgue integral in
  `ℝ≥0∞`, and suprema and infima of such risks are taken in `ℝ≥0∞`, so that an estimator without
  a finite second moment has infinite risk, not the Bochner junk value `0`. Every lower bound over
  all estimators is stated this way; a real-valued corollary carries an explicit integrability
  hypothesis. Real integrals of losses appear only for bounded losses (Hamming loss, error
  probabilities), in upper bounds for a fixed estimator, and in identities that carry the
  integrability hypotheses making the integrals finite (5.2, 5.7).
- **Log-likelihoods are extended reals.** The log-likelihood `∫ log f dP` of a density is in
  `EReal`, with the value `⊥` unless `f > 0` holds `P`-almost everywhere and `log f` is
  `P`-integrable. A finite-sample likelihood is the product `∏ f (x i)`; its logarithm is used
  only for densities positive at every observation.
- **Total variation** is Mathlib's `tvDist`, with values in `[0, 2]` for probability measures.
  The statistical distance `sup_A |P A - Q A|` is `tvDist P Q / 2` (Foundations 9.2), and Tsybakov's
  `V(P, Q)` is `tvDist P Q / 2`. Every bound of Layers 1 and 2 is written with `tvDist / 2`, never
  with a separate supremum.
- **Hellinger.** The Hellinger affinity is `∫ √(p q) dν` for densities `p`, `q` of `P`, `Q` with
  respect to `ν = P + Q`, and the squared Hellinger distance is
  `sqHellinger P Q = 2 (1 - affinity) = ∫ (√p - √q)² dν`, with values in `[0, 2]` (Tsybakov,
  Def 2.3, p. 83; Samworth–Shah use the same normalization). It is not halved.
- **Chi-squared** is `chiSqDiv P Q = ∫⁻ (dP/dQ)² dQ - 1` in `ℝ≥0∞` when `P ≪ Q`, and `∞`
  otherwise (Tsybakov, p. 86).
- **Kullback–Leibler** is Mathlib's `InformationTheory.klDiv` in `ℝ≥0∞`. Real forms use
  `(klDiv P Q).toReal` under the hypothesis `klDiv P Q ≠ ∞`.
- **Gaussian sequence laws.** The law of `Y = θ + ε ξ` on `ℕ → ℝ` is
  `Measure.infinitePi (fun j ↦ gaussianReal (θ j) (ε²))`, for every `θ : ℕ → ℝ`, without a
  summability condition. Risks are `∫⁻ y, ∑' j, ENNReal.ofReal ((T y j - θ j)²)`, so the junk
  value of a nonsummable error is `∞`. A minimax risk over `Θ ⊆ ℕ → ℝ` is
  `⨅ κ Markov, ⨆ θ ∈ Θ` of the risk, the shape of Mathlib's `minimaxRisk`.
- **Ranks.** For `x : Fin n → ℝ`, `rank x i = #{j | x j ≤ x i}`, a natural number. For distinct
  entries it is the one-based position of `x i` in the sorted sample, and it equals
  `(Tuple.sort x).symm i + 1`. Under an atomless law ties are null, so every distributional
  statement is unaffected by the convention for ties. A score vector is `a : ℕ → ℝ`, read at
  ranks `1, …, N`.
- **Convergence.** Convergence in probability and in law are Mathlib's `TendstoInMeasure` and
  `TendstoInDistribution` (Foundations Layer 8). When a statement would need weak convergence in
  `ℓ^∞(T)`, this roadmap states its real-valued consequence (for example the law of
  `√n · KS`), and consumes the `ℓ^∞(T)` statement from MathematicalStatisticsAsymptotic inside
  the proof.
- **Limit laws are measures.** The Kolmogorov distribution is a Stieltjes measure defined by
  its distribution function, the Cramér–von Mises limit is the law of a series of independent
  squared Gaussians, and the Chernoff variable is the largest maximizer of a two-sided Brownian
  motion with parabolic drift. Brownian motion enters only through Mathlib's `IsBrownianReal`
  and only in the identification theorems 4.6, 4.7 and 7.4.
- **Hilbert spaces.** Functional data live in a real separable Hilbert space `H`
  (`[InnerProductSpace ℝ H] [CompleteSpace H] [SeparableSpace H]`) with its Borel σ-algebra.
  Mathlib's `ProbabilityTheory.covarianceOperator` is uncentered; the centered covariance of 8.1
  is that of the law of `X - E X`.
- **Eigenvalues** of a compact positive operator are listed in decreasing order as its
  approximation numbers `ContinuousLinearMap.singularValue C j`, indexed from `0`, with
  multiplicity, so that the `j`-th eigenvalue of the texts is index `j - 1`.
- **Locators** are `(Author, Theorem, printed page)` in the editions listed under
  [References](#references). A locator marked *by the same argument* names the theorem whose
  proof the target follows when the target's hypotheses differ from those printed. A target
  without a locator carries a proof route.

## Exact supplier contracts

### From Mathlib

- **Divergences:** `InformationTheory.klDiv` with `klDiv_map_le` (data processing,
  `Mathlib/InformationTheory/KullbackLeibler/DataProcessing.lean`) and `klDiv_compProd_eq_add`
  (`ChainRule.lean`), `InformationTheory.klFun`; `MeasureTheory.tvDist`, `etvDist`,
  `tvDist_triangle`, `tvDist_comm`, `tvDist_self`, `tvDist_eq_zero_iff`, `tvDist_le_add`,
  `tvDist_eq_integral_abs_rnDeriv_of_ac`, `tvDist_of_mutuallySingular`
  (`Mathlib/MeasureTheory/Measure/TotalVariation/`).
- **Decision theory:** `ProbabilityTheory.avgRisk`, `bayesRisk`, `minimaxRisk`,
  `bayesRisk_le_minimaxRisk`, `iSup_bayesRisk_le_minimaxRisk`
  (`Mathlib/Probability/Decision/Risk/`).
- **Combinatorics and entropy:** `hammingDist`, `hammingNorm`
  (`Mathlib/InformationTheory/Hamming.lean`), `Metric.packingNumber`
  (`Mathlib/Topology/MetricSpace/CoveringNumbers.lean`), `Tuple.sort`, `Equiv.Perm`,
  `Finset.card`.
- **Measures and kernels:** `Measure.pi`, `Measure.infinitePi`
  (`Mathlib/Probability/ProductMeasure.lean`), `Measure.rnDeriv`, `Measure.withDensity`, `Kernel`,
  `IsMarkovKernel`, `Kernel.deterministic`, `Measure.bind`, `StieltjesFunction.measure`, `cdf`,
  `MeasureTheory.condExp`.
- **Gaussian laws and limit theorems:** `gaussianReal`, `stdGaussian`, `multivariateGaussian`,
  `IsGaussian` (`Mathlib/Probability/Distributions/Gaussian/`), the central limit
  theorem `tendstoInDistribution_inv_sqrt_mul_sum_sub`, the Cramér–Wold device
  `tendstoInDistribution_iff_tendstoInDistribution_inner`, martingale convergence
  `tendsto_ae_condExp` and `tendsto_eLpNorm_condExp`
  (`Mathlib/Probability/Martingale/Convergence.lean`).
- **Brownian motion:** `IsPreBrownianReal`, `IsBrownianReal`
  (`Mathlib/Probability/BrownianMotion/Basic.lean`), processes `ℝ≥0 → Ω → ℝ` with continuous
  paths.
- **Hilbert spaces and operators:** `HilbertBasis`, `Orthonormal`, `OrthonormalBasis`,
  `Submodule.orthogonalProjectionOnto`, `Submodule.starProjection`,
  `exists_norm_eq_iInf_of_complete_convex` and `norm_eq_iInf_iff_real_inner_le_zero`
  (`Mathlib/Analysis/InnerProductSpace/Projection/`), `IsCompactOperator`,
  `ContinuousLinearMap.IsPositive`, `LinearMap.IsSymmetric`, `Module.End.HasEigenvector`; the
  reproducing-kernel Hilbert space class `RKHS` with `RKHS.kerFun` and `RKHS.inner_kerFun`
  (`Mathlib/Analysis/InnerProductSpace/Reproducing.lean`); the uncentered covariance operator
  `ProbabilityTheory.covarianceOperator` with `covarianceOperator_inner` and
  `isPositive_covarianceOperator` (`Mathlib/Probability/Moments/CovarianceBilin.lean`).
- **Analysis:** `HolderWith`, `HolderOnWith`, `iteratedDeriv`, `ContDiff`, `ConcaveOn`,
  `ConvexOn`, `MonotoneOn`, `AntitoneOn`, `Real.cos` and `Real.sin` for the trigonometric
  bases, `intervalIntegral`, `MeasureTheory.Lp`, `HasSum`.

### From Tau Ceti

- **Kullback–Leibler** (`TauCeti/InformationTheory/KullbackLeibler/`): Pinsker
  `TauCeti.etvDist_sq_le_two_mul_klDiv` and `TauCeti.two_mul_sq_measureReal_sub_le_klDiv`
  (`Pinsker.lean`); `TauCeti.klDiv_prod_prod`, `TauCeti.klDiv_prod_prod_eq_add`,
  `TauCeti.klDiv_prod_left`, `TauCeti.klDiv_prod_right`,
  `TauCeti.klDiv_compProd_eq_add_lintegral` (`ChainRule.lean`); convexity
  `TauCeti.klDiv_smul_add_smul_le` (`Convex.lean`); `TauCeti.klDiv_eq_sum_klFun_singleton`
  (`Finite.lean`); `TauCeti.lowerSemicontinuous_klDiv_probabilityMeasure` (`Variational.lean`).
- **Total variation:** `MeasureTheory.etvDist_eq_two_mul_iSup_sub`.
- **Concentration:** McDiarmid's inequality
  `TauCeti.Probability.hasSubgaussianMGF_of_bounded_differences_fin`
  (`TauCeti/Probability/McDiarmid.lean`).
- **Counting laws:** `TauCeti.Probability.hasLaw_card_filter_mem_pi` (Poisson-binomial counts,
  `TauCeti/Probability/Distributions/PoissonBinomial/Count.lean`),
  `TauCeti.Probability.iIndepFun.hasLaw_sum_bernoulli`,
  `TauCeti.Probability.binomial_tail_eq_regularizedIncompleteBeta`.
- **Order statistics and quantiles:** `TauCeti.orderStatistic`
  (`TauCeti/Data/Fin/Tuple/OrderStatistic.lean`), the chamber formula
  `TauCeti.Probability.map_orderStatistics_pi` and
  `TauCeti.Probability.map_orderStatistic_pi_uniformMeasure`
  (`TauCeti/Probability/Distributions/OrderStatistic/`), `MeasureTheory.Measure.quantile`,
  `MeasureTheory.Measure.cdf_map_eq_volume_restrict` and
  `MeasureTheory.Measure.map_quantile_volume_Ioo` (`TauCeti/Probability/Quantile.lean`).
- **Gaussian projections:** `HasLaw.norm_sq_orthogonalProjectionOnto_stdGaussian` and
  `HasLaw.iIndepFun_orthogonalProjectionOnto_stdGaussian`
  (`TauCeti/Probability/Distributions/Gaussian/Projection.lean`); the chi-squared laws
  `TauCeti.Probability.chiSquaredMeasure`.
- **Empirical measures:** `TauCeti.Probability.empiricalFiniteMeasure`.
- **Approximate identities:** `TauCeti.tendsto_eLpNorm_normed_convolution_sub`
  (`TauCeti/MeasureTheory/Function/Lp/ApproximateIdentity.lean`).
- **Log-concavity:** `TauCeti.LogConcave` for `f : E → ℝ≥0∞`
  (`TauCeti/Analysis/Convex/LogConcave.lean`) and the Prékopa–Leindler consequence
  `TauCeti.LogConcave.lintegral_prod_right` (`TauCeti/MeasureTheory/Integral/PrekopaLeindler.lean`).
- **Hilbert–Schmidt operators:** `ContinuousLinearMap.hilbertSchmidtEnergy` and
  `ContinuousLinearMap.hilbertSchmidtNorm`
  (`TauCeti/Analysis/InnerProductSpace/HilbertSchmidt/Basic.lean`),
  `ContinuousLinearMap.tsum_singularValue_sq_eq_hilbertSchmidtEnergy`
  (`OperatorIdeal/ApproximationNumber/HilbertSchmidt.lean`), and the min–max characterization
  `singularValue_eq_iInf_nnnorm_comp_orthogonal` (`ApproximationNumber/MinMax.lean`).
- **Spectral theory and approximation numbers:**
  `ContinuousLinearMap.exists_hilbertBasis_forall_hasEigenvector`
  (`TauCeti/Analysis/InnerProductSpace/Spectrum.lean`): a compact symmetric operator on a Hilbert
  space has a Hilbert basis of eigenvectors; `ContinuousLinearMap.singularValue`
  (`TauCeti/Analysis/OperatorIdeal/ApproximationNumber/Basic.lean`),
  `IsCompactOperator.tendsto_singularValue`, `ContinuousLinearMap.nuclearENorm`
  (`OperatorIdeal/Nuclear/Basic.lean`), `ContinuousLinearMap.kyFanGauge`,
  `ContinuousLinearMap.IsPositive.exists_orthonormal_kyFanGauge_le_sum_re_inner_add`, and the
  finite-dimensional Ky
  Fan principle `LinearMap.IsSymmetric.sum_re_inner_apply_self_le_sum_eigenvalues`.

### From MathematicalStatisticsFoundations

[MathematicalStatisticsFoundations](../MathematicalStatisticsFoundations/README.md) is consumed
as follows, with its names as the contract:
- 2.4: the U-statistic `uStatistic m n h x`;
- 5.1: the law of the ranks: under an atomless law the sorting permutation is uniform and
  independent of the order statistics;
- 6.2: the Neyman–Pearson lemma for tests in `[0, 1]`, used in 3.2 for locally most powerful
  rank tests;
- Layer 8: the adapters to Mathlib's `TendstoInMeasure` and `TendstoInDistribution` (8.1),
  boundedness in probability (8.2), Slutsky's lemma and the delta method (8.4),
  `IsIndependentIdenticallyDistributed` with the weak law of large numbers (8.5), and contiguity
  (8.6);
- 9.1: the empirical distribution function and the sample quantile;
- 9.2: the statistical form of total variation, the distribution-function bound and the
  Kolmogorov–Smirnov statistic `sup_{t ∈ ℚ} |F̂ₙ(t) - cdf P t|`;
- 9.3: the kernel density estimator `(n h)⁻¹ ∑ K((t - xᵢ)/h)` and its integral identities.

### From MathematicalStatisticsAsymptotic

The asymptotic statistics roadmap MathematicalStatisticsAsymptotic owns the following, consumed
by name and material:
- weak convergence in `ℓ^∞(T)` with the continuous-mapping theorem, convergence from
  finite-dimensional laws plus asymptotic equicontinuity, and the uniqueness of a tight law
  given its finite-dimensional marginals (2.3);
- the bracketing maximal inequality (3.3), stated with the extended outer expectation of 2.1,
  and the classical Glivenko–Cantelli theorem (3.4);
- the classical Donsker theorem for the empirical distribution function with the Brownian bridge
  limit, the Brownian bridge law described by its marginals;
- the Donsker theorem for VC and bracketing classes (for 4.7 with estimated parameters);
- the Lindeberg–Feller central limit theorem and the multivariate central limit theorem;
- asymptotic normality of nondegenerate U-statistics with the Hoeffding projection and variance;
- local asymptotic normality of quadratic-mean differentiable models, Le Cam's third lemma, and
  the asymptotic power envelope for one-sided tests;
- the argmax continuous-mapping theorem and the rate theorem for M-estimators;
- Pitman efficiency, with the efficiencies of the sign and Wilcoxon tests relative to the `t`
  test.

### From StochasticCalculus

The StochasticCalculus roadmap owns Wiener measure on `C(ℝ≥0, ℝ)`, Brownian bridges, and the
law of large numbers `B t / t → 0` for Brownian motion. This roadmap consumes the existence of a
process satisfying Mathlib's `IsBrownianReal` and the a.s. growth `B t / t → 0`, in 7.4. The
Brownian bridge enters only through MathematicalStatisticsAsymptotic's Donsker theorem.

### From the OperatorTheory roadmaps

The trace-class ideal is owned by the operator-ideal roadmap of OperatorTheory. Layer 8 uses only
Tau Ceti's `singularValue` and `nuclearENorm` (the trace norm as the sum of approximation
numbers), and proves the identity between `nuclearENorm` of a positive compact operator and the
sum of its diagonal entries in any Hilbert basis that it needs (8.1).

## How to read the build

Layers 1 and 2 are information theory of finitely many experiments. Every lower bound in the
roadmap is one of four arguments, all in Layer 2: two hypotheses (Le Cam), many separated
hypotheses (Fano), a hypercube of hypotheses (Assouad), each fed by a bound on a divergence from
Layer 1 and, for Fano, a packing from the Varshamov–Gilbert bound. Layers 5, 6 and 7 apply them
to specific classes: perturbations of a fixed density or regression function by bumps scaled to
the bandwidth.

Layers 3 and 4 are rank theory. Every exact statement is one fact, the uniform law of the rank
vector (Foundations 5.1), and every limit statement is Hájek's projection of a rank statistic
onto a sum of independent terms, after which the central limit theorems and LAN of
MathematicalStatisticsAsymptotic apply. The goodness-of-fit statistics reduce, by the quantile
transform, to the uniform case, and their limits are real-valued functionals of the Brownian
bridge.

Layer 5 is bias–variance calculus with kernels; its single nonelementary input is the
approximate identity of Tau Ceti for `L¹` consistency. Layer 6 is Gaussian computations in the
sequence model, with the Bayes risk of Gaussian priors as the lower bound. Layer 7 is convex
analysis of least squares under order and concavity constraints, plus the cube-root asymptotics
built on the argmax theorem. Layer 8 is spectral theory of compact positive operators.

Layers 1, 3, 5, 6 and 8 need none of the others except as stated in their `*Needs:*` lines.
Layers 1 and 2 may be built first. They and 6.4 are the only parts that
MathematicalStatisticsHighDimensional consumes.

## Layer 1: divergences

Throughout, `P`, `Q` are probability measures on a measurable space `X`.

### 1.1 The Hellinger affinity and distance

- `hellingerAffinity P Q = ∫ √(dP/dν · dQ/dν) dν` with `ν = P + Q`, a real number, and
  `sqHellinger P Q = 2 (1 - hellingerAffinity P Q)` (Conventions).
- **Independence of the dominating measure.** For every σ-finite `μ` with `P ≪ μ` and `Q ≪ μ`,
  `hellingerAffinity P Q = ∫ √(dP/dμ · dQ/dμ) dμ` and
  `sqHellinger P Q = ∫ (√(dP/dμ) - √(dQ/dμ))² dμ` (Tsybakov, Def 2.3 and property (iii), p. 83).
  Proof: chain rule for `rnDeriv` through `ν ≪ μ`, and `√(f g) · h = √(f h · g h)`.
- **Range.** `0 ≤ hellingerAffinity P Q ≤ 1`, hence `0 ≤ sqHellinger P Q ≤ 2`;
  `sqHellinger P Q = 0 ↔ P = Q` and `sqHellinger P Q = 2 ↔ P ⟂ₘ Q`. The upper bound on the
  affinity is Cauchy–Schwarz in `L²(ν)`.
- **Metric.** `√(sqHellinger P Q)` is symmetric and satisfies the triangle inequality: it is the
  `L²(μ)` distance of `√(dP/dμ)` and `√(dQ/dμ)` for `μ = P + Q + R`.
- **Products.** `hellingerAffinity (P.prod P') (Q.prod Q')` is the product of the affinities, and
  for finite products
  `hellingerAffinity (Measure.pi P) (Measure.pi Q) = ∏ i, hellingerAffinity (P i) (Q i)`. Hence
  `sqHellinger (Measure.pi (fun _ : Fin n ↦ P)) (Measure.pi (fun _ ↦ Q)) = 2 (1 - (1 - sqHellinger P Q / 2)^n)`
  (Tsybakov, Def 2.3, property (iv), p. 83). Proof: densities of products are products of densities,
  and Tonelli.
- **Data processing.** For a Markov kernel `κ : Kernel X Y`,
  `hellingerAffinity P Q ≤ hellingerAffinity (κ ∘ₘ P) (κ ∘ₘ Q)`; in particular for a measurable
  map. Proof: with `p = dP/dν`, `q = dQ/dν` and the joint law `π = ν ⊗ₘ κ` on `X × Y`, whose
  second marginal is `κ ∘ₘ ν`, the densities of `κ ∘ₘ P` and `κ ∘ₘ Q` with respect to `κ ∘ₘ ν`
  are the conditional expectations `p'` and `q'` of `p ∘ Prod.fst` and `q ∘ Prod.fst` under `π`
  given the second coordinate (`MeasureTheory.condExp`). The conditional Cauchy–Schwarz
  inequality `E[√(p q) | Y] ≤ √(p' q')` and integration against `κ ∘ₘ ν` give the claim. No joint
  density with respect to `ν ⊗ (κ ∘ₘ ν)` is used; none need exist (an identity kernel with an
  atomless `ν` has a joint law on the diagonal). Measurable maps are the deterministic kernels.
- **Gaussian laws.**
  `hellingerAffinity (gaussianReal a v) (gaussianReal b v) = exp (-(a - b)² / (8 v))` for `v > 0`;
  for the Gaussian sequence laws of the Conventions with `θ - θ'` finitely supported, the affinity
  is `exp (-‖θ - θ'‖² / (8 ε²))`.

*Needs:* Mathlib `Measure.rnDeriv`, `Measure.pi`, `integral_gaussian`, `condExp`.

**Checks.**

- `sqHellinger (gaussianReal 0 1) (gaussianReal 1 1) = 2 (1 - e^{-1/8}) = 0.2350` (python).
- Bernoulli: `sqHellinger (Ber 1/2) (Ber 1/4) = (√(1/2) - √(1/4))² + (√(1/2) - √(3/4))² = 0.06815`
  (python).
- `sqHellinger δ₀ δ₁ = 2`: the affinity is `0`; a halved convention would give `1`.

### 1.2 The chi-squared divergence

- `chiSqDiv P Q` (Conventions), with values in `[0, ∞]`; `chiSqDiv P Q = 0 ↔ P = Q`.
- **Products.** `1 + chiSqDiv (Measure.pi P) (Measure.pi Q) = ∏ i, (1 + chiSqDiv (P i) (Q i))`
  (Tsybakov, p. 86, property (ii)).
- **Gaussian laws.** `1 + chiSqDiv (gaussianReal a v) (gaussianReal b v) = exp ((a - b)² / v)`.
- **Gaussian mixtures.** For a probability measure `π` on `EuclideanSpace ℝ (Fin d)` and
  `P̄ = ∫ N(θ, ε² I) dπ(θ)` (the bind of `π` with the Gaussian kernel),
  `1 + chiSqDiv P̄ (N(0, ε² I)) = ∫∫ exp (⟪θ, θ'⟫ / ε²) dπ(θ) dπ(θ')`. Proof: the density of `P̄`
  with respect to `N(0, ε² I)` is `∫ exp (⟪θ, y⟫/ε² - ‖θ‖²/(2ε²)) dπ(θ)`; square, apply Tonelli
  and the Gaussian moment generating function. This is the identity of the detection lower
  bound in 6.7 (Ingster–Suslina).

*Needs:* Mathlib `Measure.rnDeriv`, `Measure.pi`, `multivariateGaussian`, `mgf` of `gaussianReal`.

**Checks.**

- `chiSqDiv (gaussianReal 1 1) (gaussianReal 0 1) = e - 1 = 1.7183` (python).
- `chiSqDiv (Ber 1/2) (Ber 1/4) = (1/2)²/(1/4) + (1/2)²/(3/4) - 1 = 1/3`.
- Mixture identity for `π` the uniform law on `{±1}` in `d = 1`, `ε = 1`:
  `1 + χ² = (e + e^{-1})/2 = cosh 1`.

### 1.3 Kullback–Leibler complements

- **Finite products.** `klDiv (Measure.pi P) (Measure.pi Q) = ∑ i, klDiv (P i) (Q i)` for
  `P Q : Fin n → Measure X` probability measures, by induction from Tau Ceti's
  `klDiv_prod_prod_eq_add` through `MeasurableEquiv.piFinSuccAbove`; hence
  `klDiv (P^n) (Q^n) = n · klDiv P Q`.
- **Gaussian laws.**
  `klDiv (gaussianReal a v) (gaussianReal b v) = ENNReal.ofReal ((a - b)² / (2 v))` for `v > 0`
  (Tsybakov, Cor 2.1, p. 87, for `v = 1`), and for the Gaussian sequence laws with `θ - θ'` finitely
  supported, `klDiv = ofReal (‖θ - θ'‖² / (2 ε²))`. Proof for the sequence laws: split `ℕ` into the
  finite support `S` and its complement; `Measure.infinitePi` is the product of the two blocks; the
  complement block is the same law under both parameters.
- **Isotropic Gaussian laws on `ℝ^d`** (`klDiv_multivariateGaussian`): for
  `a, b : EuclideanSpace ℝ (Fin d)` and `v > 0`,
  `klDiv (multivariateGaussian a (v • 1)) (multivariateGaussian b (v • 1)) = ofReal (‖a - b‖² / (2 v))`.
  Proof: both laws are images of `Measure.pi (fun _ ↦ gaussianReal · v)` under the coordinate
  equivalence, which preserves `klDiv`; then the finite-product formula and the scalar form. The
  scalar form is `klDiv_gaussianReal`.
- **Binary divergence.** `klBin a b = a log (a/b) + (1 - a) log ((1 - a)/(1 - b))` for
  `a, b ∈ [0, 1]`, with `0 log 0 = 0`, as a real number for `b ∈ (0, 1)`. It is the divergence of
  `Ber a` from `Ber b`; it is jointly convex; and `klBin a (1/M) ≥ a log M - log 2` for `M ≥ 1` and
  `a ∈ [0, 1]`. Proof of the last:
  `klBin a b = -h(a) - a log b - (1 - a) log (1 - b) ≥ -log 2 + a log (1/b)`, with `h` the binary
  entropy.
- **Data processing to an event.** For a measurable set `A`,
  `ENNReal.ofReal (klBin (P.real A) (Q.real A)) ≤ klDiv P Q`, by `klDiv_map_le` for the
  indicator of `A`.

*Needs:* Tau Ceti `klDiv_prod_prod_eq_add`, `klDiv_smul_add_smul_le`,
`klDiv_eq_sum_klFun_singleton`; Mathlib `klDiv_map_le`, `Measure.infinitePi`.

**Checks.**

- `klDiv (gaussianReal 0 1) (gaussianReal 1 1) = 1/2` (python).
- `klBin (1/2) (1/4) = ½ log 2 + ½ log (2/3) = 0.14384` (python), the divergence of `Ber 1/2`
  from `Ber 1/4`.
- `klBin a (1/M) ≥ a log M - log 2` at `a = 1`, `M = 2`: `log 2 ≥ 0`; at `a = 1/2`, `M = 2`:
  `0 ≥ -½ log 2`.

### 1.4 Comparison inequalities

- **Testing affinity.** For probability measures,
  `⨅ φ test, (∫ φ dP + ∫ (1 - φ) dQ) = 1 - tvDist P Q / 2 = ∫ min (dP/dν) (dQ/dν) dν`, with
  `ν = P + Q`, and the infimum is attained by the indicator of `{dP/dν < dQ/dν}` (Tsybakov,
  Lemma 2.1, p. 84, Scheffé). The infimum over Markov kernels `ψ : Kernel X Bool` of
  `(ψ ∘ₘ P) {true} + (ψ ∘ₘ Q) {false}` is the same number.
- **Le Cam's inequalities** (Tsybakov, Lemma 2.3, p. 86):
  `∫ min (dP/dν) (dQ/dν) dν ≥ ½ (1 - sqHellinger P Q / 2)²` and
  `sqHellinger P Q ≤ tvDist P Q ≤ √(sqHellinger P Q · (4 - sqHellinger P Q))`.
- **Hellinger and Kullback–Leibler** (Tsybakov, Lemma 2.4, p. 87):
  `ENNReal.ofReal (sqHellinger P Q) ≤ klDiv P Q`.
- **Pinsker** (Tsybakov, Lemma 2.5, p. 88): `ENNReal.ofReal (tvDist P Q) ^ 2 ≤ 2 * klDiv P Q`,
  the real form of Tau Ceti's `etvDist_sq_le_two_mul_klDiv`.
- **Bretagnolle–Huber** (Tsybakov, Lemma 2.6, p. 89):
  `1 - tvDist P Q / 2 ≥ ½ exp (-(klDiv P Q).toReal)` when `klDiv P Q ≠ ∞`.
- **Chi-squared bound** (Tsybakov, Lemma 2.7, p. 90):
  `klDiv P Q ≤ ENNReal.ofReal (log (1 + (chiSqDiv P Q).toReal)) ≤ chiSqDiv P Q` when
  `chiSqDiv P Q ≠ ∞`. Proof: Jensen for the concave `log` under `P`, with `dP/dQ` as the
  integrand.

*Needs:* 1.1, 1.2; Mathlib `tvDist_eq_integral_abs_rnDeriv_of_ac`, `klDiv`; Tau Ceti
`etvDist_sq_le_two_mul_klDiv`; Mathlib `ConcaveOn.le_map_integral` for Jensen.

**Checks** (for `P = N(0, 1)`, `Q = N(1, 1)`, python):

- `tvDist = 2 (2 Φ(1/2) - 1) = 0.76585`;
  `sqHellinger = 0.2350 ≤ 0.76585 ≤ √(0.2350 · 3.7650) = 0.9406`.
- `1 - tvDist / 2 = 0.6171 ≥ ½ (1 - 0.1175)² = 0.3894` and `≥ ½ e^{-1/2} = 0.3033`.
- Pinsker: `0.76585² = 0.5865 ≤ 2 · ½ = 1`.
- `klDiv = 0.5 ≤ log (1 + (e - 1)) = 1 ≤ e - 1`.
- Bernoulli `Ber 1/2`, `Ber 1/4`: `tvDist = 1/2`; `sqHellinger = 0.0681 ≤ 1/2`;
  `klDiv = 0.1438 ≥ 0.0681`; Pinsker `1/4 ≤ 0.2877`; `log (4/3) = 0.2877 ≥ 0.1438`.

### Examples

- Two Dirac masses `δ₀`, `δ₁`: `tvDist = 2`, `sqHellinger = 2`, `klDiv = ∞`, `chiSqDiv = ∞`, and
  the testing affinity `1 - 2/2 = 0`: the test `1_{x = 1}` makes no error.

### Dependencies

Mathlib and the Kullback–Leibler files of Tau Ceti only. This layer and Layer 2 are the contract
consumed by MathematicalStatisticsHighDimensional.

## Layer 2: minimax lower bounds

Throughout, `(Y, d)` is a pseudometric space with its Borel σ-algebra, an estimator is a Markov
kernel `κ : Kernel X Y`, and a family `θ : ι → Y` of parameters indexes observation laws
`P : ι → Measure X`.

### 2.1 Reduction to testing

- **Estimation to testing** (`le_max_measure_dist_ge_of_test`): if `ι` is finite and nonempty and
  `d (θ i) (θ j) ≥ 2 s` for `i ≠ j`, then for every estimator `κ` there is a Markov kernel
  `ψ : Kernel X ι` with `(ψ ∘ₘ P i) {i}ᶜ ≤ (κ ∘ₘ P i) {y | s ≤ d y (θ i)}` for every `i`
  (Wainwright, Prop 15.1, p. 487; Tsybakov, §2.2). The test is the composition of `κ` with a
  measurable nearest-parameter map `Y → ι` (minimum of the finitely many continuous functions
  `d · (θ j)` with ties broken by a fixed linear order on `ι`).
- **Risk form.** For a monotone `ℓ : ℝ≥0∞ → ℝ≥0∞`,
  `∫⁻ y, ℓ (edist y (θ i)) ∂(κ ∘ₘ P i) ≥ ℓ (ENNReal.ofReal s) · (κ ∘ₘ P i) {y | s ≤ d y (θ i)}`
  (Markov's inequality).

*Needs:* Mathlib `Kernel.deterministic`, `Kernel.comp`, `measurable_dist`; Layer 1 not needed.

### 2.2 Le Cam's two-point method

For two parameters `θ₀`, `θ₁` with `d θ₀ θ₁ ≥ 2 s` and every estimator `κ`, writing
`e j = (κ ∘ₘ P j).real {y | s ≤ d y (θ j)}`:
- **Total variation form** (`max_measure_ge_of_tvDist`, Tsybakov, Thm 2.2(i), p. 90;
  Wainwright, Lemma 15.9, p. 498): `max (e 0) (e 1) ≥ (1 - tvDist (P 0) (P 1) / 2) / 2`. Proof:
  2.1 and the testing affinity of 1.4, since `max ≥` the average.
- **Hellinger form** (Tsybakov, Thm 2.2(ii), p. 90): if `sqHellinger (P 0) (P 1) ≤ α < 2`, then
  `max (e 0) (e 1) ≥ ½ (1 - √(α (1 - α / 4)))`.
- **Kullback–Leibler form** (Tsybakov, Thm 2.2(iii), p. 90): if `α ≥ 0` and
  `klDiv (P 0) (P 1) ≤ ofReal α`, then `max (e 0) (e 1) ≥ max (¼ exp (-α)) ((1 - √(α / 2)) / 2)`.
  Proof: Bretagnolle–Huber and Pinsker in 1.4.
- **Samples.** For `P j = Q j ^ n` with `klDiv (Q 0) (Q 1) ≠ ∞`, the Kullback–Leibler form
  holds with `α = n (klDiv (Q 0) (Q 1)).toReal` (1.3), and the Hellinger form with
  `α = 2 (1 - (1 - sqHellinger (Q 0) (Q 1) / 2)^n)` (1.1).
- **Minimax risk** (`minimaxRisk_ge_of_tvDist`). For `P : Kernel Θ X` with `Θ ⊇ {θ₀, θ₁}`, a map
  `g : Θ → Y` with `d (g θ₀) (g θ₁) ≥ 2 s` and `s ≥ 0`, and the loss
  `ℓ θ y = ofReal (d y (g θ) ^ 2)`, Mathlib's
  `minimaxRisk ℓ P ≥ ofReal (s² (1 - tvDist (P θ₀) (P θ₁) / 2) / 2)`. The sign condition is
  needed: for `s < 0` the separation hypothesis is vacuous while `s²` is positive.

*Needs:* 1.1–1.4, 2.1; Mathlib `minimaxRisk`.

### 2.3 The Varshamov–Gilbert bound

- **Hamming balls.** For `m ≥ 1` and `0 ≤ r ≤ m/2`, the number of `ω : Fin m → Bool` with
  `hammingDist ω 0 ≤ r` is at most `2^m exp (-2 (m/2 - r)² / m)`. Proof: Hoeffding's inequality
  for a sum of `m` independent fair Bernoulli variables (Tsybakov, Lemma 2.8, p. 104), or its
  counting form.
- **Varshamov–Gilbert** (`exists_varshamovGilbert`, Tsybakov, Lemma 2.9, p. 104): for `m ≥ 8`
  there are `M ≥ 2^{m/8}` and `ω : Fin (M + 1) → (Fin m → Bool)` with `ω 0 = 0` and
  `m / 8 ≤ hammingDist (ω j) (ω k)` for `j ≠ k`. Proof: a maximal `⌈m/8⌉`-separated set
  containing `0` covers the cube by Hamming balls of radius `⌊m/8⌋`; compare with the ball bound.
- The packing form: `2^{m/8} ≤ Metric.packingNumber` of the cube at radius `m / 8` for the
  Hamming metric, stated through Mathlib's `Metric.packingNumber` once `Fin m → Bool` carries the
  Hamming distance as a metric (`Hamming`).

*Needs:* Mathlib `hammingDist`, `Hamming`, `Metric.packingNumber`; the Hoeffding bound from
Mathlib's `HasSubgaussianMGF` for bounded variables.

**Checks** (python): the ratio of `2^m` to the size of the Hamming ball of radius `⌊m/8⌋` is
`28.4`, `478`, `7216` and `103620` for `m = 8, 16, 24, 32`, each at least `2^{m/8} = 2, 4, 8, 16`,
so the greedy packing is at least that large.

### 2.4 Fano's method

For `M ≥ 2` and probability measures `P : Fin M → Measure X`, let
`P̄ = M⁻¹ ∑ j, P j` and `mutualInfoUniform P = M⁻¹ ∑ j, klDiv (P j) P̄`, the mutual information
of a uniform index and the observation.
- **Fano's inequality** (`fano`, Wainwright, Prop 15.12, p. 502): for every Markov kernel
  `ψ : Kernel X (Fin M)`,
  `max_j (ψ ∘ₘ P j).real {j}ᶜ ≥ 1 - ((mutualInfoUniform P).toReal + log 2) / log M` (the mutual
  information is finite, since `P j ≤ M • P̄` gives `klDiv (P j) P̄ ≤ log M`), and the same
  for the average over `j`. Proof: let `a j = (ψ ∘ₘ P j).real {j}`, `ā` their average; data
  processing to the event `{ψ = j}` gives `klBin (a j) ((ψ ∘ₘ P̄).real {j}) ≤ klDiv (P j) P̄`
  (1.3); average using joint convexity of `klBin`, and `∑ j (ψ ∘ₘ P̄).real {j} = 1`, to get
  `klBin ā (1/M) ≤ mutualInfoUniform P`; conclude by `klBin ā (1/M) ≥ ā log M - log 2`.
- **Mixture bound** (Tsybakov, (2.69) and Cor 2.6, p. 114): for every probability measure `Q`,
  `M⁻¹ ∑ j, klDiv (P j) Q = mutualInfoUniform P + klDiv P̄ Q`, hence
  `mutualInfoUniform P ≤ M⁻¹ ∑ j, klDiv (P j) Q`.
- **Estimation form.** If `d (θ i) (θ j) ≥ 2 s` for `i ≠ j`, then for every probability measure
  `Q` with `klDiv (P j) Q ≠ ∞` for every `j`, every estimator `κ` has
  `max_j (κ ∘ₘ P j).real {y | s ≤ d y (θ j)} ≥ 1 - (M⁻¹ ∑ j (klDiv (P j) Q).toReal + log 2) / log M`
  (2.1 with the two bullets above). Without the finiteness hypothesis the `toReal` of an infinite
  divergence is `0` and the bound fails: four mutually singular Dirac laws and a reference law
  singular to all of them would give `1/2` for a problem with exact recovery.
- **Packing form** (Tsybakov, Thm 2.5, p. 99, by the same argument): with the Varshamov–Gilbert
  family of 2.3 indexing `M + 1` parameters and `(M + 1)⁻¹ ∑ j klDiv (P j) (P 0) ≤ ofReal (α log M)`
  with `0 < α < 1/8`, the estimation form gives a positive lower bound independent of `m`.

*Needs:* 1.3, 2.1, 2.3; Tau Ceti `klDiv_smul_add_smul_le`; Mathlib `klDiv_map_le`.

**Checks.**

- Fano with `M = 2` and `P 0 = P 1`: `mutualInfoUniform = 0` and the bound is
  `1 - log 2 / log 2 = 0`, which is sharp in sign: the trivial test errs with probability `1/2 ≥ 0`.
- Mixture identity for `M = 2`, `P 0 = δ₀`, `P 1 = δ₁`, `Q = P̄`: both sides are `log 2`.

### 2.5 Assouad's lemma

For `P : (Fin m → Bool) → Measure X` probability measures:
- **Assouad's lemma** (`assouad`, Tsybakov, Lemma 2.12, p. 117; van der Vaart, Lemma 24.3, p. 347):
  for every Markov kernel `κ : Kernel X (Fin m → Bool)`,
  `max_ω ∫ hammingDist ŵ ω ∂(κ ∘ₘ P ω) ≥ (m / 2) · min_{hammingDist ω ω' = 1} (1 - tvDist (P ω) (P ω') / 2)`.
  Proof: write the Hamming distance as a sum over coordinates, bound the maximum by the average over
  the cube, and for each coordinate pair the cube along that coordinate; each pair is a two-point
  test bounded by the testing affinity of 1.4.
- **Divergence forms** (`assouad_klDiv`, Tsybakov, Thm 2.12, p. 118): if `α ≥ 0` and
  `klDiv (P ω) (P ω') ≤ ofReal α` for neighbours, the right side is at least
  `(m / 2) max (½ exp (-α)) (1 - √(α / 2))`; if `sqHellinger (P ω) (P ω') ≤ α < 2`, it is at least
  `(m / 2) (1 - √(α (1 - α / 4)))`.
- **Metric form** (`assouad_metric`): if `θ : (Fin m → Bool) → Y` satisfies
  `d (θ ω) (θ ω')² ≥ c · hammingDist ω ω'` with `c > 0`, then every estimator `κ : Kernel X Y` has
  `max_ω ∫⁻ y, ofReal (d y (θ ω)²) ∂(κ ∘ₘ P ω) ≥ ofReal ((c / 8) · m · min_{neighbours} (1 - tvDist / 2))`,
  the risks taken in `ℝ≥0∞` (Conventions). Proof: the nearest-index map `ŵ` of 2.1 has
  `d (θ ŵ) (θ ω) ≤ 2 d y (θ ω)`, so `d y (θ ω)² ≥ (c / 4) hammingDist ŵ ω`.

*Needs:* 1.4, 2.1; Mathlib `hammingDist`.

**Checks.**

- `m = 1`: Assouad is the two-point bound `max_ω E ρ ≥ ½ (1 - tvDist / 2)`, the Le Cam bound
  of 2.2 times `1` (the loss `ρ ∈ {0, 1}`).
- `P ω = P` constant: the bound is `m / 2`, attained by the estimator that is uniform on the cube
  (its expected Hamming distance to every `ω` is exactly `m / 2`).

### 2.6 Minimax corollaries

**Contract with MathematicalStatisticsHighDimensional.** The headline names
`max_measure_ge_of_tvDist` and `max_measure_ge_of_klDiv` (Le Cam, 2.2),
`minimaxRisk_ge_of_tvDist` (2.2), `fano` and `mutualInfoUniform_le` (2.4), `assouad` and
`assouad_metric` and `assouad_klDiv` (2.5), `exists_varshamovGilbert` (2.3, the
full hypercube), `klDiv_gaussianReal` and `klDiv_multivariateGaussian` (1.3), and `softThreshold`,
`softThresholdRisk`, `softThresholdRisk_zero_le` and `softThresholdRisk_le` (6.4) are stable. The
sparse Varshamov–Gilbert packing belongs to MathematicalStatisticsHighDimensional. The
Kolmogorov distance between distribution functions is not defined here; it belongs to
MathematicalStatisticsHigherOrderAndResampling, and this roadmap does not use it.


- For `P : Kernel Θ X`, `θ : ι → Θ` injective, the loss `ℓ θ y = ofReal (d y (g θ) ^ 2)` for a
  map `g : Θ → Y`: Mathlib's `minimaxRisk ℓ P` is bounded below by each of the bounds of 2.2,
  2.4 and 2.5 applied to `P ∘ θ`, multiplied by `s²` with `s ≥ 0` (2.2, 2.4) or as stated
  (2.5). Proof: the
  supremum over `Θ` dominates the maximum over `range θ`, and Markov's inequality (2.1).

*Needs:* 2.2–2.5; Mathlib `minimaxRisk`.

### Examples

- Estimating a normal mean from `n` observations of `N(θ, 1)`: Le Cam's method with
  `θ₀ = 0`, `θ₁ = n^{-1/2}`, `s = n^{-1/2}/2` and `klDiv = 1/2` (1.3) gives
  `minimaxRisk ≥ (1/(4n)) · max(¼ e^{-1/2}, (1 - ½)/2) = 1/(16 n)`.

### Dependencies

Layer 1; Mathlib's decision theory and Hamming distance; Tau Ceti's Kullback–Leibler files.

## Layer 3: exact rank theory

Throughout, `P` is an atomless probability measure on `ℝ` (`∀ t, P {t} = 0`), and samples are
`x : Fin N → ℝ` under `Measure.pi (fun _ ↦ P)` unless independent non-identical coordinates are
stated.

### 3.1 Ranks and signed ranks

- `rank x i = #{j | x j ≤ x i}` and `absRank x i = #{j | |x j| ≤ |x i|}` (Conventions). For
  injective `x`, `fun i ↦ rank x i - 1` is a permutation of `Fin N`, the inverse of
  `Tuple.sort x`; ranks are invariant under strictly monotone maps applied coordinatewise and
  equivariant under permutations of the coordinates.
- **The law of the ranks** (`measure_rank_eq_perm`, van der Vaart, Lemma 13.1(i) and (iv), p. 174):
  the rank permutation is uniform on the `N!` permutations and independent of the vector of
  order statistics. This is the law of the ranks of Foundations 5.1 restated for `rank`; the
  target here is only the translation.
- **Signed ranks** (`measure_signs_absRank_eq`, van der Vaart, Lemma 13.17, p. 182): if moreover `P`
  is symmetric (`P.map Neg.neg = P`), the signs `1_{0 < x i}` are independent fair Bernoulli
  variables, independent of the vector `absRank x`, which is uniform on the permutations.
  Proof: `x ↦ (sign x, |x|)` sends `P` to `Ber(1/2) ⊗ P.map abs`, and `P.map abs` is atomless.

*Needs:* Foundations 5.1; Mathlib `Tuple.sort`, `Measure.pi`.

**Checks.**

- `rank (0.3, 0.1, 0.7) = (2, 1, 3)`; with a tie, `rank (0.3, 0.3) = (2, 2)`.
- `absRank (-2, -1, 3) = (2, 1, 3)`.

### 3.2 Linear rank statistics and scores

- `linearRankStatistic c a x = ∑ i, c i * a (rank x i)` for coefficients `c : Fin N → ℝ` and
  scores `a : ℕ → ℝ`.
- **Moments** (`integral_linearRankStatistic`, `variance_linearRankStatistic`, van der Vaart,
  Lemma 13.1(vi), p. 174): `E T = N c̄ ā` and
  `Var T = (N - 1)⁻¹ ∑ i, (c i - c̄)² · ∑ k ∈ [1, N], (a k - ā)²` for `N ≥ 2`, with `c̄`, `ā` the
  averages of `c` and of `a 1, …, a N`. Proof: by 3.1, `rank x i` is uniform on `[1, N]` and
  `(rank x i, rank x j)` is uniform on the ordered pairs of distinct values.
- **Scores.** A score-generating function is a measurable `φ : ℝ → ℝ` with `∫₀¹ φ² < ∞`, not a.e.
  constant on `(0, 1)`. Its exact scores are `exactScore φ N i = E φ(U_{N(i)})`, the integral of
  `φ` against the beta law `Beta(i, N - i + 1)` of the `i`-th uniform order statistic (Tau Ceti
  `map_orderStatistic_pi_uniformMeasure`), and its approximate scores are `φ (i / (N + 1))`.
  `∑_{i=1}^N exactScore φ N i = N ∫₀¹ φ`.
- **Score functions of location and scale families.** For a density `f` absolutely continuous
  with distribution function `F` and finite Fisher information `∫ (f'/f)² f`, the location score
  is `φ_f u = -(f'/f)(F⁻¹ u)` and the scale score is `-1 - F⁻¹(u) (f'/f)(F⁻¹ u)`, with `F⁻¹`
  Mathlib's quantile of the law. Computations: the logistic density gives `φ_f u = 2u - 1`, whose
  exact scores `2i/(N + 1) - 1` are an affine image of the Wilcoxon scores `i`; the standard
  normal gives `φ_f = Φ⁻¹`; the standard exponential scale family gives `-1 - log (1 - u)`, the
  Savage scores.
- **Locally most powerful rank tests** (van der Vaart, §13.1,
  pp. 178–179): if `X i` has density `f (x - θ c i)`, independent, with `f` as above, then for
  every permutation `r`, `θ ↦ P_θ (rank = r)` is differentiable at `0` with derivative
  `(N!)⁻¹ ∑ i, c i · exactScore φ_f N (r i)`. Hence, by the Neyman–Pearson lemma on the finite set
  of rank vectors (Foundations 6.2), the test rejecting for large values of
  `linearRankStatistic c (exactScore φ_f N)`, randomized on the boundary, maximizes the
  derivative at `0` of the power among rank tests of the same size; when its size is
  `#{T > k} / N!` for some `k` (no randomization), it is most powerful among rank tests of its size
  for all `θ ∈ (0, ε)`, for some `ε > 0`. The scale family `e^{-θ c i} f (e^{-θ c i} x)` gives the
  same statements with the scale score (van der Vaart, Example 13.13, p. 179).

*Needs:* 3.1; Foundations 6.2; Tau Ceti `map_orderStatistic_pi_uniformMeasure`; Mathlib
`hasDerivAt_integral_of_dominated_loc_of_deriv_le`, `Measure.quantile` from Tau Ceti.

**Checks.**

- `N = 3`, `c = (1, 0, 0)`, `a k = k`: `T = rank x 0` is uniform on `{1, 2, 3}`; mean
  `2 = 3 · ⅓ · 2`, variance `2/3 = ½ · (4/9 + 1/9 + 1/9) · 2`.
- Exact normal scores for `N = 2`: `E Φ⁻¹(U_{2(1)}) = -1/√π = -0.56419` (python), and the two
  scores sum to `0 = 2 ∫₀¹ Φ⁻¹`.
- Logistic: `log f = -x - 2 log (1 + e^{-x})`, so `-(log f)' = 2F - 1` and `φ_f u = 2u - 1`.

### 3.3 The classical rank statistics and their null laws

- **Sign test** (`measure_card_gt_ge`): for independent `X i` with atomless laws `P i` with
  `P i (Ioi θ₀) = 1/2` (not necessarily identical or symmetric), `#{i | θ₀ < X i}` has the law
  `Bin(n, 1/2)`; the test rejecting when the count is at least `k` has size
  `P(Bin(n, 1/2) ≥ k)` under every such law. Proof: Tau Ceti's `hasLaw_card_filter_mem_pi` with
  equal success probabilities.
- **Wilcoxon signed-rank** (van der Vaart, Example 13.19, p. 183):
  `W⁺ x = ∑_{i : 0 < x i} absRank x i` has, under a symmetric `P`, the law of `∑_{j=1}^n j B_j`
  for independent `Ber(1/2)` variables `B_j`, with mean `n(n + 1)/4` and variance
  `n(n + 1)(2n + 1)/24`.
- **Mann–Whitney** (van der Vaart, Example 12.7, p. 166): for samples `x : Fin m → ℝ`,
  `y : Fin n → ℝ` from a common atomless law, `U = #{(i, j) | x i < y j}` equals the rank sum of
  the `y` in the pooled sample minus `n(n + 1)/2`, so it is a linear rank statistic; its mean is
  `mn/2` and its variance `mn(m + n + 1)/12` (Hollander–Wolfe–Chicken, (4.19)), by 3.2.
- **Kendall and Spearman.** Kendall's `τ̂` is Foundations' `uStatistic 2 n h` with
  `h (p, q) = sign ((p.1 - q.1) (p.2 - q.2))` on pairs, and Spearman's
  `r_s = 1 - 6 ∑ (R i - S i)² / (n (n² - 1))` with `R`, `S` the ranks of the two coordinates; for
  injective coordinates `r_s` is the sample correlation of the rank vectors. Under independence
  (`P = P₁ ⊗ P₂` with atomless marginals) both are distribution-free, with
  `E τ̂ = 0`, `Var τ̂ = 2(2n + 5) / (9 n (n - 1))` (Hollander–Wolfe–Chicken, (8.12), for
  `n(n - 1)/2 · τ̂`) and `E r_s = 0`, `Var r_s = 1/(n - 1)` (van der Vaart, Example 13.22, p. 184).
- **Kruskal–Wallis.** For `k ≥ 1` groups of sizes `n_j > 0`, `N = ∑ n_j` (so `N ≥ 1`; the
  prototype takes a surjective group map `Fin N → Fin k` and `0 < N`, since for `N = 0` the
  formula gives `-3`), and rank sums `R_j` in the
  pooled sample, `H = 12/(N(N + 1)) ∑ R_j² / n_j - 3(N + 1)` is distribution-free under a common
  atomless law, and `E H = k - 1` (van der Vaart, Example 13.16, p. 180, for the statistic).
  Proof: `R_j` is a linear rank statistic with `c = 1_{group j}`, and 3.2 gives `E R_j²`.

*Needs:* 3.1, 3.2; Foundations 2.4; Tau Ceti `hasLaw_card_filter_mem_pi`,
`binomial_tail_eq_regularizedIncompleteBeta`.

**Checks.**

- Sign test: `P(Bin(10, 1/2) ≥ 9) = 11/1024 = 0.01074`.
- Signed rank, `n = 3`: the law of `B₁ + 2B₂ + 3B₃` is `(1, 1, 1, 2, 1, 1, 1)/8` on `0, …, 6`,
  with mean `3 = 3·4/4` and variance `3.5 = 3·4·7/24`.
- Mann–Whitney, `m = n = 2`: the law of `U` is `(1, 1, 2, 1, 1)/6` on `0, …, 4`, mean `2`,
  variance `5/3 = 4·5/12`.
- Kendall: `Var τ̂ = 11/27`, `13/54`, `1/6` for `n = 3, 4, 5`, by enumeration of permutations
  (python), matching `2(2n + 5)/(9n(n - 1))`. Spearman: `Var r_s = 1/2`, `1/3`, `1/4` (python).
- Kruskal–Wallis: `E H = 2` for sizes `(2, 2, 1)`, `1` for `(2, 3)`, `3` for `(1, 1, 1, 2)`, by
  enumeration (python).

### 3.4 The Hodges–Lehmann estimator

- The Walsh averages of `x : Fin n → ℝ` are `(x i + x j)/2` for `i ≤ j`, a multiset of
  `M = n(n + 1)/2` numbers. `hodgesLehmann x` is the midpoint of their lower and upper medians:
  the lower median is `sInf {t | M/2 ≤ #{Walsh ≤ t}}` and the upper one
  `sInf {t | M/2 < #{Walsh ≤ t}}`.
- **Equivariance.** For `n ≥ 1`, `hodgesLehmann (x + c) = hodgesLehmann x + c` and
  `hodgesLehmann (a • x) = a · hodgesLehmann x` for every real `a`. For `n ≥ 1` both sets are
  nonempty and bounded below, so the infima are the true medians; for `n = 0` the estimator is
  `0` by an explicit convention, which is not translation equivariant.
- **Tukey's identity** (`signedRankStatistic_sub_eq`): for `x` with distinct entries and `θ` not
  a Walsh average, `W⁺ (x - θ) = #{(i, j) | i ≤ j, θ < (x i + x j)/2}`. The two hypotheses make
  the values `|x i - θ|` distinct and nonzero; with ties the identity fails (`x = (1, 1)`,
  `θ = 0`: `W⁺ = 4` under the tie convention of `absRank`, and three Walsh averages exceed `0`).
  Under an atomless law the entries of a sample are distinct almost surely, and for each sample
  only finitely many `θ` are Walsh averages. Hence `hodgesLehmann` is the point where
  `θ ↦ W⁺ (x - θ)`, a nonincreasing step function, crosses `M/2`, its null mean. Proof: for
  `i ≤ j` ordered by `|x i - θ| ≤ |x j - θ|`, the Walsh average of the pair exceeds `θ` iff
  `x j > θ`; summing over `i` for fixed `j` counts `absRank (x - θ) j`.

*Needs:* 3.3.

**Checks.**

- `x = (1, 2, 6)`: the Walsh averages are `1, 1.5, 2, 3.5, 4, 6`; the medians are `2` and `3.5`, so
  `hodgesLehmann x = 2.75`. At `θ = 3`, `x - θ = (-2, -1, 3)`, `W⁺ = absRank 2 = 3`, and three Walsh
  averages exceed `3`.
- `n = 0` (negative control): `M = 0` and `walshCount x t = 0`, so the first set
  `{t | 0 ≤ walshCount x t}` is all of `ℝ`, unbounded below, and the second is empty; `sInf`
  would return Lean's junk `0` for both, which is why the prototype states the value `0` as a
  convention and claims equivariance only for `n ≥ 1`.

### 3.5 Distribution-free goodness-of-fit statistics

For `P` with continuous distribution function `F = cdf P`, `F̂ₙ` the empirical distribution
function of Foundations 9.1, and the order statistics `x₍₁₎ ≤ … ≤ x₍ₙ₎`:
- **Kolmogorov–Smirnov.** Foundations' statistic `ksStatistic` satisfies
  `ksStatistic x = max_i max (i/n - F x₍ᵢ₎) (F x₍ᵢ₎ - (i - 1)/n)` for `n > 0`, and its law under
  `P^n` equals its law under the uniform law on `[0, 1]` with `F = id` (`map_ksStatistic_pi`,
  van der Vaart, Cor 19.21, p. 277, the distribution-free part). Proof: `F̂ₙ(t)` at `t = F⁻¹(u)`
  is the empirical distribution function of `F(x i)` at `u`, and `F(x i)` are i.i.d. uniform for
  continuous `F` (Tau Ceti `cdf_map_eq_volume_restrict`, `map_quantile_volume_Ioo`).
- **Cramér–von Mises.** `cvmStatistic x = n ∫ (F̂ₙ - F)² dP` satisfies
  `cvmStatistic x = 1/(12 n) + ∑_i (F x₍ᵢ₎ - (2i - 1)/(2n))²` and is distribution-free in the
  same sense (van der Vaart, Example 12.13, p. 170, for the statistic).
- **Two-sample Kolmogorov–Smirnov.** `D_{m,n} = sup_t |F̂_m(t) - Ĝ_n(t)|` for samples `x`, `y`
  is a function of the rank vector of the pooled sample, hence distribution-free under a common
  atomless law, with law given by uniform lattice paths: the pooled ordering is a uniformly
  random arrangement of `m` steps `+1/m` and `n` steps `-1/n`, and `D_{m,n}` is the maximal
  absolute partial sum.
- **The Gnedenko–Korolyuk formula.** For `m = n` and integers `1 ≤ k ≤ n`,
  `P(n D_{n,n} < k) = C(2n, n)⁻¹ ∑_{j ∈ ℤ} (-1)^j C(2n, n - j k)`, by the reflection principle for
  lattice paths.

*Needs:* 3.1; Foundations 9.1, 9.2; Tau Ceti `cdf_map_eq_volume_restrict`,
`map_quantile_volume_Ioo`.

**Checks.**

- KS, `n = 1`, uniform: `max (1 - u, u)`, which is `1/2` at `u = 1/2` (Foundations 9.2's check).
- CvM, `n = 1`, uniform at `u`: `∫₀¹ (1_{t ≥ u} - t)² dt = u³/3 + (1 - u)³/3 = 1/12 + (u - ½)²`;
  at `u = 0` both are `1/3`.
- Gnedenko–Korolyuk against enumeration of all `C(2n, n)` paths (python): `n = 3`: `0, 0.4, 0.9`
  for `k = 1, 2, 3`; `n = 4, k = 2`: `0.22857`; `n = 5, k = 3`: `0.64286`.

### 3.6 The Kolmogorov and Cramér–von Mises laws

- **Lattice-path limit** (`tendsto_gnedenkoKorolyuk`): for `x > 0` and `k_n = ⌈x √(2n)⌉`,
  `C(2n, n)⁻¹ ∑_{j ∈ ℤ} (-1)^j C(2n, n - j k_n) → kolmogorovCdf x`. This is a statement about
  the explicit finite sums of 3.5, with no limit law involved. Proof:
  `C(2n, n - j k)/C(2n, n) → exp (-2 j² x²)` for each `j`, dominated in `j` by `exp (-c j²)`.
  Since `n D_{n,n}` is an integer, `n D_{n,n} < k_n ↔ √(n/2) D_{n,n} < x`, so by the
  Gnedenko–Korolyuk formula the left side is the distribution function
  `x ↦ P(√(n/2) D_{n,n} < x)` of the uniform lattice-path law of 3.5, for `n` large enough that
  `k_n ≤ n`. Hence `kolmogorovCdf` is nondecreasing on `(0, ∞)`, as a pointwise limit of
  nondecreasing functions.
- **Kolmogorov.** `kolmogorovCdf x = 1 - 2 ∑_{k ≥ 1} (-1)^{k-1} exp (-2 k² x²)` for `x > 0` and
  `0` for `x ≤ 0`; `kolmogorovDensity x = 8 x ∑_{k ≥ 1} (-1)^{k-1} k² exp (-2 k² x²)` for
  `x > 0`; `kolmogorovMeasure = volume.withDensity (ofReal ∘ kolmogorovDensity)`. Targets: the
  density is nonnegative, `kolmogorovMeasure` is a probability measure, and
  `cdf kolmogorovMeasure = kolmogorovCdf`. Proof: the theta transformation
  `kolmogorovCdf x = (√(2π)/x) ∑_{k ≥ 1} exp (-(2k - 1)² π² / (8 x²))` from Mathlib's
  `Real.tsum_exp_neg_mul_int_sq` (applied to `ℤ` and to `2ℤ`) gives `kolmogorovCdf x → 0` as
  `x → 0⁺`; termwise differentiation for `x ≥ δ > 0` gives the density; nonnegativity is the
  monotonicity of `kolmogorovCdf` from the lattice-path limit above.
- **Cramér–von Mises limit.** `cvmLimitLaw` is the law of
  `∑_{j ≥ 1} Z_j² / (j π)²` under `Measure.infinitePi (fun _ ↦ gaussianReal 0 1)`, the series
  taken in `ℝ≥0∞` and then in `ℝ`. It is a probability measure of mean `1/6` and variance `1/45`.

*Needs:* 3.5 (the Gnedenko–Korolyuk formula); Mathlib `Real.tsum_exp_neg_mul_int_sq`,
`Measure.withDensity`, `Measure.infinitePi`, `Measurable.tsum`.

**Checks** (python).

- `kolmogorovCdf 1 = 0.73000`, `kolmogorovCdf 1.224 = 0.90007`, `kolmogorovCdf 1.358 = 0.94997`,
  `kolmogorovCdf 1.628 = 0.99002`, each equal to `scipy.stats.kstwobign.cdf` to five digits.
- `∑ 1/(jπ)² = 1/6` and `∑ 2/(jπ)⁴ = 1/45`.

### Examples

- The two-sided Wilcoxon signed-rank test for `n = 3` that rejects when `W⁺ ∈ {0, 6}` has size
  `2/8 = 1/4` under every symmetric atomless law (3.3).

### Dependencies

Foundations 2.4, 5.1, 6.2, 9.1, 9.2; Tau Ceti's order statistics, quantile function and
Poisson-binomial counts; Mathlib.

## Layer 4: rank and goodness-of-fit asymptotics

Sequences of samples are the first `N` terms of an i.i.d. sequence (Foundations 8.5), or
`Measure.pi` on `Fin N`; the two forms agree by Foundations 9.1. Coefficients form a triangular
array `c N : Fin N → ℝ`.

### 4.1 Hájek's projection and the rank central limit theorem

- **Projection** (`tendsto_variance_linearRankStatistic_sub_projection`, van der Vaart, Thm 13.5,
  p. 176): for a score-generating function `φ` and exact scores, let
  `T̂_N = N c̄ ā + ∑ i, (c N i - c̄) φ (F (X i))`. Then `E T_N = E T̂_N` and
  `Var (T_N - T̂_N) / Var T_N → 0`. The same holds with the approximate scores
  `φ (i/(N + 1))` when `φ` is continuous a.e. and `N⁻¹ ∑ φ (i/(N + 1))² → ∫₀¹ φ²`. Proof: with
  `U i = F (X i)`, `exactScore φ N (rank U 0) = E[φ (U 0) | rank vectors of U up to N]`, the
  rank vectors form a filtration, and Mathlib's `tendsto_eLpNorm_condExp` gives
  `L²` convergence to `φ (U 0)`, which is measurable for the limit σ-algebra because
  `rank U 0 / (N + 1) → U 0` in `L²`.
- **Rank central limit theorem** (`tendstoInDistribution_linearRankStatistic`, van der Vaart,
  Cor 13.8, p. 177): if `∑_i (c N i - c̄)² > 0` for all large `N` and
  `max_i (c N i - c̄)² / ∑_i (c N i - c̄)² → 0` (Noether's condition), then `Var T_N > 0` for all
  large `N` and `(T_N - E T_N) / √(Var T_N) ⇝ N(0, 1)`. The positivity hypothesis is needed under
  Lean's division: for `c N = 0` the Noether ratio is `0`, while the standardized statistic is
  identically `0`. Positivity of `Var T_N` follows from 3.2, since
  `N⁻¹ ∑_{k ≤ N} (a k - ā)² → ∫₀¹ (φ - ∫₀¹ φ)² > 0` for a score-generating `φ` (the projection
  bullet). Proof: the projection, the Lindeberg–Feller
  theorem of MathematicalStatisticsAsymptotic for `T̂_N`, and Slutsky (Foundations 8.4).

*Needs:* 3.1, 3.2; Foundations 8.4, 8.5; MathematicalStatisticsAsymptotic: Lindeberg–Feller;
Mathlib `tendsto_eLpNorm_condExp`.

### 4.2 Limits of the classical rank statistics

- **Wilcoxon signed rank** (van der Vaart, Thm 13.18 and Example 13.19, pp. 182–183): under a
  symmetric atomless law, `(W⁺ - n(n + 1)/4) / √(n(n + 1)(2n + 1)/24) ⇝ N(0, 1)`.
- **Mann–Whitney**: with `m/(m + n) → λ ∈ (0, 1)`, `(U - mn/2) / √(mn(m + n + 1)/12) ⇝ N(0, 1)`
  under a common atomless law (4.1 with two-sample coefficients, which satisfy Noether's
  condition).
- **Kendall** (`tendstoInDistribution_kendallTau`): `√n (τ̂ - τ) ⇝ N(0, 4 ζ₁)` for every law with
  continuous marginals, with `ζ₁` the variance of the first Hoeffding projection of the kernel
  (MathematicalStatisticsAsymptotic: nondegenerate U-statistics); under independence
  `ζ₁ = 1/9`, so `√n τ̂ ⇝ N(0, 4/9)` (van der Vaart, Example 12.5, p. 164).
- **Spearman** (van der Vaart, Example 13.22, p. 184): under independence `√n r_s ⇝ N(0, 1)`.
- **Tests of independence.** The test rejecting when `(3/2) √n |τ̂| > z_{α/2}` has asymptotic
  level `α` under independence and power tending to `1` at every law with continuous marginals
  and `τ ≠ 0`; the same for `√n |r_s|` with `τ` replaced by `12 E[F_X(X) F_Y(Y)] - 3`. Proof:
  the limits above and consistency in probability of `τ̂` and `r_s`. For `τ̂`, a U-statistic with
  a bounded kernel, `√n (τ̂ - τ)` converges in law (MathematicalStatisticsAsymptotic 6.2,
  nondegenerate U-statistics), so `τ̂ - τ → 0` in probability by Slutsky
  (Foundations 8.4). For `r_s`, with almost surely distinct coordinates,
  `R i = n F̂_n(X i)` and `S i = n Ĝ_n(Y i)`, so
  `r_s = 12 n²/(n² - 1) · n⁻¹ ∑ F̂_n(X i) Ĝ_n(Y i) - 3 (n + 1)/(n - 1)`; replacing `F̂_n`, `Ĝ_n`
  by `F`, `G` costs at most `‖F̂_n - F‖_∞ + ‖Ĝ_n - G‖_∞`, which tends to `0` almost surely by the
  classical Glivenko–Cantelli theorem (MathematicalStatisticsAsymptotic 3.4), and the weak law
  (Foundations 8.5) gives `n⁻¹ ∑ F(X i) G(Y i) → E[F(X) G(Y)]`.
- **Kruskal–Wallis** (van der Vaart, Example 13.16, p. 180): for fixed `k` and `n_j / N → λ_j > 0`,
  `H ⇝ χ²_{k-1}` (Tau Ceti `chiSquaredMeasure (k - 1)`). Proof: the vector of standardized
  rank sums is asymptotically `N(0, I - √λ √λᵀ)` by 4.1 and the Cramér–Wold device; its squared
  norm has the chi-squared law by Tau Ceti's `HasLaw.norm_sq_orthogonalProjectionOnto_stdGaussian`.

*Needs:* 3.3, 4.1; Foundations 2.4, 8.4, 8.5, 9.1; MathematicalStatisticsAsymptotic: nondegenerate
U-statistics, multivariate central limit theorem, the classical Glivenko–Cantelli theorem; Mathlib
`tendstoInDistribution_iff_tendstoInDistribution_inner`.

**Checks.**

- Kendall under independence: the projection of `sign((x₂ - x₁)(y₂ - y₁))` given `(x₁, y₁)` is
  `(1 - 2U)(1 - 2V)` with `U`, `V` independent uniform, of variance `(1/3)(1/3) = 1/9`, and
  `4 · 1/9 = 4/9`; consistent with `n Var τ̂ = 2(2n + 5)/(9(n - 1)) → 4/9`.

### 4.3 Locally most powerful rank tests are asymptotically optimal

Two-sample shift: `X₁, …, X_m` with density `f (x - μ)` and `Y₁, …, Y_n` with density
`f (x - ν)`, independent, `f` absolutely continuous with Fisher information `I_f < ∞`,
`N = m + n`, `m / N → λ ∈ (0, 1)`.
- **Power envelope** (van der Vaart, Cor 15.14, p. 224): if
  `limsup_N E_{μ,ν} φ_N ≤ α` whenever `μ = ν = μ₀ + g/√N`, for every `g`, then at
  `μ = μ₀ + g/√N`, `ν = μ₀ + (g + h)/√N` with `h > 0`,
  `limsup_N E φ_N ≤ 1 - Φ (z_α - h √(λ (1 - λ) I_f))`. This is MathematicalStatisticsAsymptotic's
  power envelope applied to the two-sample shift experiment, which is locally asymptotically
  normal with information `λ (1 - λ) I_f` in the direction `h`.
- **Power of rank tests** (the case of `φ_f` for the logistic law is
  van der Vaart, Example 15.15, p. 225): the two-sample rank
  test of asymptotic level `α` with scores generated by `φ` has power tending to
  `1 - Φ (z_α - h √(λ (1 - λ)) ⟨φ, φ_f⟩ / ‖φ - ∫φ‖)` at the alternatives above, with the inner
  product and norm of `L²(0, 1)`. For `φ = φ_f` this is the envelope, so the test with scores
  `φ_f` attains it: the Wilcoxon test for the logistic shift and the normal-scores test for the
  normal shift. Proof: 4.1 and the joint asymptotic normality of the projection and the log
  likelihood ratio, then MathematicalStatisticsAsymptotic's third lemma.
- **One sample** (van der Vaart, Cor 15.10, p. 222): for a symmetric
  `f` with `I_f < ∞`, the signed-rank statistic `∑ sign (X i) a_n (absRank X i)` with exact
  scores generated by `-(f'/f)((F⁺)⁻¹ u)`, `F⁺ = 2F - 1` on `[0, ∞)`, gives a test of asymptotic
  level `α` whose power at `θ = h/√n` tends to `1 - Φ (z_α - h √I_f)`, the envelope; replacing
  `f` by `σ⁻¹ f (x/σ)` multiplies these scores by `σ⁻¹` and leaves the test unchanged.

*Needs:* 3.2, 4.1; Foundations 8.6; MathematicalStatisticsAsymptotic: local asymptotic
normality of quadratic-mean differentiable models, Le Cam's third lemma, the asymptotic power
envelope.

### 4.4 The Chernoff–Savage inequality

- **Efficacy of the normal-scores test.** For `φ = Φ⁻¹` and a density `f` with distribution
  function `F`, `⟨Φ⁻¹, φ_f⟩ = ∫ f (x)² / φ_N (Φ⁻¹ (F x)) dx`, with `φ_N` the standard normal
  density (integration by parts), and `‖Φ⁻¹‖ = 1`.
- **Chernoff–Savage** (`chernoffSavage`): for a density `f` with finite variance `σ²`,
  `σ² (∫ f² / φ_N (Φ⁻¹ ∘ F))² ≥ 1`, with equality iff `f` is a normal density. The integral is taken
  in `ℝ≥0∞` (it may be infinite, where a Bochner integral would be the junk `0`). By 4.3 and the
  efficacy `1/σ` of the `t` test (MathematicalStatisticsAsymptotic), the left side is the Pitman
  efficiency of the normal-scores test relative to the `t` test (Chernoff–Savage, 1958). Proof: let
  `Z ~ N(0, 1)` and `g = F⁻¹ ∘ Φ`, an increasing map with `g(Z) ~ f`; then
  `∫ f² / φ_N (Φ⁻¹ ∘ F) = E[1/g'(Z)]`, `σ ≥ Cov(g(Z), Z) = E g'(Z)` by Cauchy–Schwarz and Stein's
  identity, and `E[1/g'(Z)] ≥ 1 / E g'(Z)` by Jensen; equality forces `g'` constant.

*Needs:* 3.2, 4.3; Mathlib `ConvexOn.map_integral_le`, Gaussian integration by parts.

**Checks.**

- At `f = N(0, σ²)`: `Φ⁻¹(F x) = x/σ` and `∫ f²/φ_N(x/σ) dx = ∫ f(x)/σ dx = 1/σ`, so the left side
  is `1`.

### 4.5 The Hodges–Lehmann limit

- **Asymptotic normality** (`tendstoInDistribution_hodgesLehmann`): for i.i.d. observations with
  density `f (x - θ)`, `f` symmetric and `∫ f² < ∞`,
  `√n (hodgesLehmann X - θ) ⇝ N(0, 1/(12 (∫ f²)²))`. The variance is the reciprocal of the
  efficacy of the Wilcoxon signed-rank test. Proof: by Tukey's identity (3.4), whose
  hypotheses hold almost surely for each fixed `t` because the law has a density,
  `{√n (θ̂ - θ) ≤ t}` differs from `{W⁺(X - θ - t/√n) ≤ M/2}` only on events of probability
  tending to `0`. By the same identity `W⁺(X - θ - t/√n)` is `n` times a one-sample term plus
  `C(n, 2)` times the U-statistic with kernel `1_{(x₁ + x₂)/2 > θ + t/√n}`. Its mean is
  `C(n, 2) (1 - G(2t/√n)) + O(n)`, where `G` is the distribution function of
  `X₁ + X₂ - 2θ`, which by symmetry has the density `g = f * f` of `X₁ - X₂`; `g` is
  continuous because `f ∈ L²`, and `g(0) = ∫ f²`. Conclude with MathematicalStatisticsAsymptotic's
  U-statistic central limit theorem (projection variance `1/12` at `t = 0`) and Slutsky.

*Needs:* 3.4, 4.2; Foundations 8.4; MathematicalStatisticsAsymptotic: nondegenerate U-statistics.

**Checks.**

- Normal `f = N(0, 1)`: `∫ f² = 1/(2√π)` and the variance is `4π/12 = π/3`, against `1` for the
  mean: efficiency `3/π`.

### 4.6 The Kolmogorov–Smirnov limit and a Dvoretzky–Kiefer–Wolfowitz bound

For `P` with continuous distribution function, `D_n = ksStatistic` of the first `n`
observations.
- **Kolmogorov's theorem** (`tendstoInDistribution_sqrt_mul_ksStatistic`, van der Vaart,
  Cor 19.21, p. 277): `√n D_n ⇝ kolmogorovMeasure`. Proof: by MathematicalStatisticsAsymptotic's
  Donsker theorem for the empirical distribution function and the continuous map
  `z ↦ ‖z‖_∞` on `ℓ^∞(ℝ)`, `√n D_n` converges in law to the law `L₀` of the supremum of a
  Brownian bridge; the same theorem for two independent samples gives
  `√(n/2) D_{n,n} ⇝ L₀`. By the lattice-path limit of 3.6,
  `P(√(n/2) D_{n,n} < x) → kolmogorovCdf x` for every `x > 0`, so the distribution functions of
  `L₀` and `kolmogorovMeasure` agree at the common continuity points, and
  `L₀ = kolmogorovMeasure`.
- **Brownian identification** (`map_sup_brownianBridge`): if `B` satisfies Mathlib's
  `IsBrownianReal B μ`, the law of `sup_{t ∈ [0, 1]} |B t - t B 1|` is `kolmogorovMeasure`.
  Proof: `t ↦ B t - t B 1` has continuous paths and centered Gaussian marginals with covariance
  `s ∧ t - s t`, so its law on `ℓ^∞([0, 1])` is the Brownian-bridge law of
  MathematicalStatisticsAsymptotic (characterized by marginals and tightness), and the first
  bullet identifies the law of the supremum.
- **Bounded-differences DKW bound** (`measure_ksStatistic_ge_le`): for every `n ≥ 1` and
  `t ≥ 0`, `P(D_n ≥ √(log (2n + 2) / (2n)) + 1/n + t) ≤ exp (-2 n t²)`. Proof: changing one
  observation changes `D_n` by at most `1/n`, so Tau Ceti's McDiarmid inequality gives
  `P(D_n - E D_n ≥ t) ≤ exp (-2 n t²)`; on the grid `F(t_k) = k/n`, `D_n` is at most `1/n` plus a
  maximum of `2(n + 1)` sub-Gaussian averages of variance proxy `1/(4n)`, whose mean is at most
  `√(log (2n + 2)/(2n))`.

*Needs:* 3.5, 3.6; Foundations 9.1, 9.2; Tau Ceti
`hasSubgaussianMGF_of_bounded_differences_fin`; MathematicalStatisticsAsymptotic: weak
convergence in `ℓ^∞(T)` with the continuous-mapping theorem and the Donsker theorem for the
empirical distribution function; Mathlib `IsBrownianReal`.

**Checks.**

- Gnedenko–Korolyuk at `n = 20000`, `x = 1`: `0.7353`, against `kolmogorovCdf 1 = 0.7300`
  (python); the difference is the `O(n^{-1/2})` lattice effect.
- DKW bound at `n = 100`: `√(log 202 / 200) + 0.01 = 0.173`, above the limiting mean
  `E sup |B⁰| / √n = √(π/2) log 2 / 10 = 0.087`.

### 4.7 Cramér–von Mises and two-sample limits

- **Cramér–von Mises limit** (`tendstoInDistribution_cvmStatistic`, van der Vaart, Cor 19.21,
  p. 277): `cvmStatistic ⇝ cvmLimitLaw` for continuous `F`. Proof without empirical processes:
  for uniform `U i`, `∫₀¹ (1_{U ≤ t} - t) √2 sin (jπt) dt = √2 cos (jπU)/(jπ)`, so by Parseval in
  `L²(0, 1)` for the sine basis, `cvmStatistic = ∑_j (jπ)⁻² (n^{-1/2} ∑_i √2 cos (jπ U_i))²`;
  the variables `√2 cos (jπU)` are orthonormal and centered, so finitely many coordinates
  converge jointly to independent `N(0, 1)` by the multivariate central limit theorem, and the
  tail `∑_{j > J}` has expectation `∑_{j > J} (jπ)⁻²` uniformly in `n`.
- **Brownian identification**: for `B` with `IsBrownianReal B μ`, the law of
  `∫₀¹ (B t - t B 1)² dt` is `cvmLimitLaw`: the sine coefficients
  `∫₀¹ (B t - t B 1) √2 sin (jπt) dt` of the bridge are jointly Gaussian, and the direct
  computation `∫₀¹∫₀¹ (s ∧ t - s t) 2 sin (jπs) sin (kπt) ds dt = δ_{jk} (jπ)⁻²` shows they are
  independent `N(0, (jπ)⁻²)`; Parseval for the sine basis concludes.
- **Two-sample Kolmogorov–Smirnov** (`tendstoInDistribution_twoSampleKS`): for sequences
  `m k, n k → ∞` and a common continuous law, `√(m n / (m + n)) D_{m,n} ⇝ kolmogorovMeasure`. Proof:
  `√(mn/(m + n)) (F̂_m - Ĝ_n)` is `√(n/(m + n))` times one empirical process minus `√(m/(m + n))`
  times an independent one; along subsequences with `m/(m + n)` convergent, the Donsker theorem of
  MathematicalStatisticsAsymptotic for both samples gives a Brownian-bridge limit, whose supremum
  has the law `kolmogorovMeasure` by 4.6. If the two laws differ, the statistic tends to `∞` in
  probability, so the test is consistent against every alternative (by the Glivenko–Cantelli theorem
  of MathematicalStatisticsAsymptotic).
- **Estimated parameters.** Let `{F_θ}`, `θ ∈ Θ ⊆ ℝ^k` open, satisfy
  `sup_x |F_{θ+u}(x) - F_θ(x) - uᵀ Ḟ_θ(x)| = o(|u|)`, and let
  `√n (θ̂_n - θ) = n^{-1/2} ∑ ψ_θ(X i) + o_P(1)` with `E ψ_θ = 0`, `E |ψ_θ|² < ∞`. Then
  `√n (F̂_n - F_{θ̂_n})(t) = 𝔾_n f_t + o_P(1)` uniformly in `t`, for the class
  `f_t(x) = 1_{x ≤ t} - Ḟ_θ(t)ᵀ ψ_θ(x)`, which is Donsker; hence
  `√n sup_t |F̂_n(t) - F_{θ̂_n}(t)|` converges in law to the supremum of the Brownian bridge of
  this class, a centered Gaussian process with covariance
  `F_θ(s ∧ t) - F_θ(s) F_θ(t) - Ḟ_θ(s)ᵀ E[ψ_θ 1_{X ≤ t}] - Ḟ_θ(t)ᵀ E[ψ_θ 1_{X ≤ s}] + Ḟ_θ(s)ᵀ E[ψ_θ ψ_θᵀ] Ḟ_θ(t)`
  (van der Vaart, Thm 19.23, p. 278). Proof: MathematicalStatisticsAsymptotic's Donsker theorem
  for VC classes applied to `f_t`, and the continuous map `z ↦ ‖z‖_∞`.

*Needs:* 3.5, 3.6, 4.6; Foundations 8.4; MathematicalStatisticsAsymptotic: multivariate central
limit theorem, Glivenko–Cantelli and Donsker theorems for VC classes, weak convergence in
`ℓ^∞(T)`; Mathlib `HilbertBasis` of `L²(0, 1)` built from the sine functions.

**Checks.**

- `∫₀¹ (1_{u ≤ t} - t) sin (jπt) dt = cos (jπu)/(jπ)`: at `u = 0` the left side is
  `∫₀¹ (1 - t) sin (jπt) dt = (1 - (-1)^j)/(jπ) + (-1)^j/(jπ) = 1/(jπ)`.
- `E cvmStatistic = ∑_j (jπ)⁻² · E (√2 cos (jπU))² = 1/6` for every `n`, matching the exact
  mean `n · ∫₀¹ t(1 - t)/n dt = 1/6`.

### Examples

- The 95% quantile of `kolmogorovMeasure` is `1.358` to three digits (3.6's check), the classical
  critical value of the Kolmogorov–Smirnov test.

### Dependencies

Layers 3 and Foundations Layer 8; MathematicalStatisticsAsymptotic as listed in each
subsection; Tau Ceti's McDiarmid inequality and chi-squared laws.

## Layer 5: smoothing

### 5.1 Function classes and kernels

- **Hölder classes** (`holderClass β L`, Tsybakov, Def 1.2, p. 5): for `β > 0`, `L > 0` and
  `ℓ = ⌈β⌉ - 1`, the largest integer strictly smaller than `β`, the functions `f : ℝ → ℝ` with
  `ContDiff ℝ ℓ f` and `HolderWith L (β - ℓ) (iteratedDeriv ℓ f)`. The Hölder density class
  `holderDensityClass β L` (`𝒫(β, L)`) is its intersection with the probability densities.
  Densities in `𝒫(β, L)` are bounded by a constant `p_max(β, L)` (used in Tsybakov, Thm 1.1,
  p. 9). Only
  values on `[0, 1]` enter the regression statements.
- **Sobolev classes.** For an integer `β ≥ 1`, `W(β, L)` is the set of `f` on `[0, 1]` with
  `f^{(β-1)}` absolutely continuous and `∫₀¹ (f^{(β)})² ≤ L²`, and `W^per(β, L)` the subset with
  `f^{(j)}(0) = f^{(j)}(1)` for `j < β` (Tsybakov, Defs 1.11 and 1.12, pp. 49 and 51). `𝓕_{m,M}`
  is the class of densities on `ℝ` with `m` continuous derivatives and `∫ (f^{(m)})² ≤ M`
  (van der Vaart, Thm 24.4, p. 348).
- **Kernels of order `ℓ`** (`IsKernelOfOrder K ℓ`, Tsybakov, Def 1.3, p. 5): integrable `K` with
  `∫ |u|^ℓ |K u| < ∞`, `∫ K = 1` and `∫ u^j K = 0` for `1 ≤ j ≤ ℓ`. A kernel of order `ℓ ≥ 2`
  takes negative values on a set of positive measure. For every `ℓ` the Legendre kernel
  `K_ℓ (u) = ∑_{m=0}^ℓ φ_m(0) φ_m(u) 1_{|u| ≤ 1}`, with `φ_m` the orthonormal Legendre polynomials
  on `[-1, 1]`, is a bounded kernel of order `ℓ` (Tsybakov, Prop 1.3, p. 10).
- **Bias and variance at a point** (Tsybakov, Prop 1.2, p. 6, and Thm 1.1, p. 9): for
  `p ∈ 𝒫(β, L)` and a kernel of order `ℓ` with `∫ K² < ∞` and `∫ |u|^β |K| < ∞`, the kernel
  density estimator `p̂` of Foundations 9.3 satisfies
  `|E p̂(x₀) - p(x₀)| ≤ (L/ℓ!) ∫ |u|^β |K u| du · h^β` and
  `Var p̂(x₀) ≤ p_max ∫ K² / (n h)`; with `h = c n^{-1/(2β+1)}`,
  `sup_{x₀} sup_{p ∈ 𝒫(β, L)} E (p̂(x₀) - p(x₀))² ≤ C n^{-2β/(2β+1)}` with `C = C(β, L, K, c)`.
  Proof: Taylor's formula of order `ℓ` with the Hölder remainder, and the vanishing moments.

*Needs:* Mathlib `HolderWith`, `iteratedDeriv`, `ContDiff`, `taylor_mean_remainder_lagrange`;
Foundations 9.3.

**Checks.**

- The order-2 Legendre kernel is `(9/8 - 15/8 u²) 1_{|u| ≤ 1}`: `∫ K = 1`, `∫ u² K = 0`,
  `∫ u⁴ K = -3/35 ≠ 0` (python); it is negative for `|u| > √(3/5)`.
- `β = 2` gives `ℓ = 1`: `holderClass 2 L` is the `C¹` functions with `L`-Lipschitz derivative;
  `β = 1` gives `ℓ = 0`, the `L`-Lipschitz functions.

### 5.2 Kernel density estimation on the line

For a bounded symmetric probability density `K` with `μ₂ = ∫ u² K` and `R(K) = ∫ K²` finite:
- **Exact mean integrated squared error** (`integral_mise_eq`): for every `h > 0`, `n ≥ 1` and
  density `f` with `∫ f² < ∞`,
  `E ∫ (f̂_h - f)² = ∫ (K_h * f - f)² + R(K)/(n h) - n⁻¹ ∫ (K_h * f)²`, with `K_h = h⁻¹ K(·/h)`.
- **Asymptotic expansion** (van der Vaart, Thm 24.1, p. 344; Wand–Jones, (2.13), p. 22): if `f` is
  twice continuously differentiable with `f`, `f''` square-integrable and `f''` bounded, then as
  `h → 0`, `n h → ∞`, `E ∫ (f̂_h - f)² = ¼ h⁴ μ₂² ∫ (f'')² + R(K)/(n h) + o(h⁴ + 1/(n h))`. If
  `∫ (f'')² > 0`, the leading term is minimized by
  `h*_n = (R(K) / (μ₂² ∫ (f'')² n))^{1/5}` with minimum
  `(5/4) (μ₂² ∫ (f'')²)^{1/5} R(K)^{4/5} n^{-4/5}`.
- **Pointwise asymptotic normality** (`tendstoInDistribution_kde`): if moreover `f(x) > 0`,
  `h → 0`, `n h → ∞` and `n h⁵ = O(1)`, then
  `√(n h) (f̂_h(x) - f(x) - ½ h² μ₂ f''(x)) ⇝ N(0, R(K) f(x))`. Proof: the exact mean and variance
  of `f̂_h(x)`, an average of i.i.d. bounded variables depending on `n`, the Lindeberg–Feller
  theorem of MathematicalStatisticsAsymptotic, and Slutsky; if `n h⁵ → 0` the bias term is
  negligible.
- **Higher order** (van der Vaart, Thm 24.2, p. 346): for `f ∈ 𝓕_{m,M}` and a kernel of order
  `m - 1` with `∫ |y|^m |K| < ∞`, `h = n^{-1/(2m+1)}` gives
  `sup_{f ∈ 𝓕_{m,M}} E ∫ (f̂_h - f)² ≤ C_{m,M} n^{-2m/(2m+1)}`.

*Needs:* 5.1; Foundations 8.4, 9.3; MathematicalStatisticsAsymptotic: Lindeberg–Feller; Mathlib
`Measure.conv`, `integral_prod`.

**Checks** (python).

- Gaussian kernel and `f = N(0, 1)`: `R(K) = 1/(2√π)`, `μ₂ = 1`, `∫ (f'')² = 3/(8√π)`, so
  `h* = (4/3)^{1/5} n^{-1/5} = 1.0592 n^{-1/5}`, the normal reference bandwidth.
- Epanechnikov `¾(1 - u²)`: `μ₂ = 1/5`, `R(K) = 3/5`.

### 5.3 Multivariate kernel density estimation and `L¹` consistency

- The `d`-dimensional estimator `kdeEuclidean K h x t = (n h^d)⁻¹ ∑ K((t - x i)/h)` on
  `EuclideanSpace ℝ (Fin d)`. It integrates to `∫ K` and is a density for a probability density
  `K`, as in Foundations 9.3.
- **Bias** (Devroye–Lugosi, Thm 9.1, p. 79): for integrable `K` with `∫ K = 1` and every density
  `f`, `∫ |K_h * f - f| → 0` as `h → 0`, Tau Ceti's `tendsto_eLpNorm_normed_convolution_sub` for
  `p = 1`.
- **Universal consistency in mean** (Devroye–Lugosi, Thm 9.2, p. 81): if `h → 0` and
  `n h^d → ∞`, then `E ∫ |f̂_n - f| → 0` for every density `f`.
- **Almost sure consistency** (`tendsto_ae_integral_abs_kde_sub`): under the same conditions
  `∫ |f̂_n - f| → 0` almost surely, for every density `f`. Proof: changing one observation
  changes `∫ |f̂_n - f|` by at most `2 ∫ |K| / n`, so McDiarmid gives
  `P(∫ |f̂_n - f| - E ∫ |f̂_n - f| ≥ t) ≤ exp (-n t² / (2 (∫ |K|)²))`, summable in `n`;
  Borel–Cantelli.

*Needs:* Tau Ceti `tendsto_eLpNorm_normed_convolution_sub`,
`hasSubgaussianMGF_of_bounded_differences_fin`; Mathlib `measure_limsup_atTop_eq_zero`
(Borel–Cantelli).

### 5.4 Linear smoothers

Regression data are `(x i, Y i)`, `i : Fin n`, with design `x` and responses `Y`.
- **Nadaraya–Watson** weights `w i (t) = K((x i - t)/h) / ∑ j, K((x j - t)/h)`, with `0/0 = 0`
  (Lean's division), and the estimator `∑ w i (t) Y i`.
- **Local polynomials.** For degree `p`, the design matrix `X_t = ((x i - t)^k)_{i, k ≤ p}`, the
  weights `W_t = diag (K((x i - t)/h))`, the coefficient vector
  `β̂(t) = (X_tᵀ W_t X_t)⁻¹ X_tᵀ W_t Y` and `m̂_ν(t) = ν! β̂_ν(t)`. When `K ≥ 0` and
  `X_tᵀ W_t X_t` is invertible, the matrix is positive definite and `β̂(t)` is the unique
  minimizer of the weighted least-squares criterion; without `K ≥ 0` it is only the unique
  stationary point (degree `0`, one observation with weight `-1`: the criterion is unbounded
  below), the estimator reproduces every
  polynomial of degree at most `p` exactly, and `p = 0` is Nadaraya–Watson.
- A **linear smoother** is a matrix `L` with fitted values `L Y`. **Leave-one-out identity**
  (`sum_sq_loo_eq`): if `L i i ≠ 1`, then
  `Y i - ∑_{j ≠ i} L i j Y j / (1 - L i i) = (Y i - (L Y) i) / (1 - L i i)`; hence the leave-one-out
  cross-validation score equals `n⁻¹ ∑ ((Y i - (L Y) i)/(1 - L i i))²`. For Nadaraya–Watson, local
  polynomials (with the kernel centered at `x i`) and the smoothing splines of 5.8,
  `∑_{j ≠ i} L i j Y j / (1 - L i i)` is the fit at `x i` computed without the `i`-th observation.
  Proof: the fit without observation `i` is unchanged when the observation `(x i, m̂_{(-i)}(x i))`
  is added, since it has zero residual; read off row `i`.
- **Equivalent kernel.** For `μ_j = ∫ u^j K` and `S = (μ_{j+l})_{j,l ≤ p}` invertible,
  `K*_ν(t) = e_νᵀ S⁻¹ (1, t, …, t^p)ᵀ K(t)` satisfies `∫ t^q K*_ν = δ_{νq}` for `q ≤ p`. If `K` is
  symmetric and `p - ν` is even, `K*_{ν,p} = K*_{ν,p+1}`, so `∫ (K*_{ν,p})² = ∫ (K*_{ν,p+1})²`.

*Needs:* Mathlib `Matrix.inv`, `Matrix.mulVec`.

**Checks.**

- Nadaraya–Watson with `K = 1_{[-1,1]}`, `h = 1`, design `(0, 1, 3)`, responses `(1, 2, 6)`: at
  `t = 0.5` the weights are `(½, ½, 0)` and the fit `1.5`; at `t = 10` all weights vanish and the
  fit is `0`.
- Leave-one-out identity for `L = (1/3) 𝟙𝟙ᵀ` (`n = 3`, the sample mean): `L i i = 1/3`, and
  `∑_{j ≠ i} Y j / 2` is the mean of the other two observations.
- Equivalent kernel for `p = 1`, `ν = 0`, symmetric `K`: `S = diag (1, μ₂)` and `K*_0 = K`.

### 5.5 Local polynomial asymptotics

For i.i.d. `(X i, Y i)` with `m(x) = E[Y | X = x]`, `σ²(x) = Var(Y | X = x)`, design density
`f_X`, a bounded symmetric compactly supported probability kernel `K`, `h → 0` and `n h → ∞`:
- **Interior bias and variance** (Fan–Gijbels, Thm 3.1, p. 62): if `f_X(x₀) > 0` and `f_X`,
  `m^{(p+1)}`, `σ²` are continuous near `x₀`, then conditionally on the design, for `p - ν` odd,
  `Bias m̂_ν(x₀) = ν!/(p + 1)! (∫ t^{p+1} K*_ν) m^{(p+1)}(x₀) h^{p+1-ν} + o_P(h^{p+1-ν})` and
  `Var m̂_ν(x₀) = ν!² ∫ K*_ν² σ²(x₀) / (f_X(x₀) n h^{1+2ν}) + o_P((n h^{1+2ν})⁻¹)`. For `p - ν` even
  the bias is `O_P(h^{p+2-ν})` when also the derivative of `f_X` and `m^{(p+2)}` are continuous near
  `x₀` and `n h³ → ∞`, with the same variance.
- **Boundary** (Fan–Gijbels, Thm 3.2, p. 70): for a design supported on `[0, ∞)` with `f_X(0) > 0`
  and `x₀ = c h`, `c ≥ 0`, the bias is `O_P(h^{p+1-ν})` and the variance `O_P((n h^{1+2ν})⁻¹)`
  for every `p ≥ ν`, with `S` replaced by the truncated moments `(∫_{-c}^∞ u^{j+l} K)`.
- **Asymptotic normality** (Fan–Gijbels, Thm 5.2, p. 196, with the identity link): if moreover
  `E[|Y|^{2+δ} | X = z]` is bounded near `x₀` for some `δ > 0`, the standardized
  `m̂_ν(x₀) - m^{(ν)}(x₀) - Bias` converges in law to `N(0, 1)`. For the local linear estimator
  (`p = 1`, `ν = 0`) with `n h⁵ = O(1)`:
  `√(n h) (m̂_h(x₀) - m(x₀) - ½ h² μ₂ m''(x₀)) ⇝ N(0, R(K) σ²(x₀)/f_X(x₀))`; for
  Nadaraya–Watson the same holds with bias `½ h² μ₂ (m''(x₀) + 2 m'(x₀) f_X'(x₀)/f_X(x₀))` when
  `f_X` and `m` are also continuously differentiable at `x₀`.

*Needs:* 5.4; Foundations 8.4; MathematicalStatisticsAsymptotic: Lindeberg–Feller.

### 5.6 Stone's consistency theorem

- **Nadaraya–Watson** (Stone 1977; the weight
  conditions are Devroye–Györfi–Lugosi, Thm 6.3, p. 98): for every law of `(X, Y)` on
  `EuclideanSpace ℝ (Fin d) × ℝ` with `E Y² < ∞`, a nonnegative bounded compactly supported kernel
  bounded below by a positive constant on a ball around `0`, `h → 0` and `n h^d → ∞`,
  `E ∫ (m̂_n - m)² dμ_X → 0`; hence `E[(m̂_n(X) - m(X))² | data] → 0` in probability. Proof:
  Stone's three conditions on the weights (normalization, local concentration, no dominant
  weight) are verified by the covering argument for kernel weights, and imply `L²` consistency by
  truncation of `Y`.
- **Nearest neighbours** (Devroye–Györfi–Lugosi, Thm 11.1, p. 170, for the weights): the
  `k`-nearest-neighbour estimate with `k → ∞`, `k/n → 0` is `L²` consistent in the same sense
  for every law with `E Y² < ∞` in which `X` has a density (so that distances are a.s. distinct).

*Needs:* 5.4; Mathlib `condExp`; Foundations 8.5.

### 5.7 Cross-validation

- **Unbiased risk estimate** (`integral_lscv_eq`, Tsybakov, Prop 1.9, p. 29): with
  `CV(h) = ∫ f̂_h² - (2/n) ∑ f̂_{h,-i}(X i)`, `f̂_{h,-i}` the estimator from the other observations
  with divisor `(n - 1) h`, if `K` is integrable with `∫ K² < ∞`, `∫ f² < ∞` and
  `∬ |K((x - z)/h)| f(z) f(x) dz dx < ∞`, then
  `E CV(h) = E ∫ (f̂_h - f)² - ∫ f²` for every `h > 0`.
- **Stone's form** `M₁(h) = ∫ f̂_h² - (2/(n² h)) ∑_{i ≠ j} K((X i - X j)/h)` equals
  `∫ f̂_h² - (2(n - 1)/n²) ∑ f̂_{h,-i}(X i)` (an identity).
- Regression cross-validation for linear smoothers is the leave-one-out identity of 5.4.
- The hypothesis `∫ K² < ∞` is needed: it makes `∫ f̂_h²` and `∫ (f̂_h - f)²` finite, so the
  real integrals are the true ones. For `K u = 1/(2√u)` on `(0, 1)`, `f = 1_{(0, 1)}`, `h = 1`,
  `n = 2`, both integrals are infinite and the real-valued identity would read `-4/3 = -1`.

*Needs:* 5.2, 5.4.

**Checks.**

- `n = 2`, `X = (0, 1)`, `K = 1_{[-1/2, 1/2]}`, `h = 2`: `f̂_{h,-1}(X 1) = ½ K(½) = ½` and
  likewise for the other; `∑_{i ≠ j} K((X i - X j)/2) = 2`, so the two forms of `M₁` agree:
  `2/(4 · 2) · 2 = ½ = 2 · 1/4 · (½ + ½)`.

### 5.8 Reproducing kernels and smoothing splines

- **Representer theorem** (`mem_span_kerFun_of_isMinOn`, Wahba, Thm 1.3.1): for Mathlib's
  `RKHS ℝ 𝒳 ℝ H`, points `x : Fin n → 𝒳`, any loss `L : ℝ → ℝ → ℝ`, responses `Y` and `λ > 0`,
  every minimizer of `f ↦ n⁻¹ ∑ L (Y i) (f (x i)) + λ ‖f‖²` lies in
  `span {RKHS.kerFun (x i)}`. Proof: the orthogonal component vanishes at every `x i` by
  `RKHS.inner_kerFun` and strictly increases the norm unless it is zero.
- **Sobolev space of order 2.** On `[a, b]`, `W²[a, b]` is represented as the functions
  `g(t) = c₀ + c₁ (t - a) + ∫_a^t (t - s) u(s) ds` with `u ∈ L²[a, b]`, so that `g'' = u` a.e.;
  the penalty is `∫_a^b u²`.
- **Natural cubic splines** (Green–Silverman, Thm 2.4, p. 19): for `n ≥ 3` design points
  `a < t₁ < … < tₙ < b` and `α > 0`, the criterion
  `S(g) = ∑ (Y i - g(t i))² + α ∫_a^b g''²` has a unique minimizer on `W²[a, b]`; it is the natural
  cubic spline with knots `t i`, and its values at the knots are `(I + α Q R⁻¹ Qᵀ)⁻¹ Y`, with `Q`
  (`n × (n - 2)`) and `R` (`(n - 2) × (n - 2)`, positive definite) the band matrices of the
  value–second-derivative representation, `h_j = t_{j+1} - t_j`: `Q_{j-1,j} = 1/h_{j-1}`,
  `Q_{jj} = -1/h_{j-1} - 1/h_j`, `Q_{j+1,j} = 1/h_j`, `R_{jj} = (h_{j-1} + h_j)/3`,
  `R_{j,j+1} = R_{j+1,j} = h_j/6`, and `∫ g''² = gᵀ Q R⁻¹ Qᵀ g` for the natural spline with values
  `g`. Proof: among `g` with given knot values the natural interpolating spline minimizes
  `∫ g''²` (integration by parts against the piecewise-linear `g''`), and the reduced problem is a
  positive definite quadratic in the knot values.
- **Cross-validation** (Green–Silverman, Thm 3.1, p. 31): the hat matrix
  `A(α) = (I + α Q R⁻¹ Qᵀ)⁻¹` has `A i i < 1`, and
  `CV(α) = n⁻¹ ∑ ((Y i - ĝ(t i)) / (1 - A i i (α)))²` by 5.4.

*Needs:* 5.4; Mathlib `RKHS`, `RKHS.kerFun`, `RKHS.inner_kerFun`, `intervalIntegral`,
`Matrix.PosDef`.

**Checks.**

- Representer theorem with `H = ℝ` as the RKHS on a one-point set (`f ↦ f(pt)`), squared loss and
  one observation `Y`: the minimizer is `Y / (1 + λ)`, a multiple of the kernel function.
- `n = 3`, `t = (0, 1, 2)`: `Q = (1, -2, 1)ᵀ`, `R = (2/3)`, so
  `Q R⁻¹ Qᵀ = (3/2) (1, -2, 1)(1, -2, 1)ᵀ`; for `g = (0, 1, 0)` the natural spline has
  `∫ g''² = (3/2) · 4 = 6`.

### 5.9 Minimax rates of density estimation and of Hölder regression

- **Pointwise density rate** (`kde_minimax_lower`): the upper bound of 5.1, and the lower
  bound: there is `c' = c'(β, L) > 0` with
  `liminf_n n^{2β/(2β+1)} inf_κ sup_{p ∈ 𝒫(β, L)} E (κ - p(x₀))² ≥ c'` for every `x₀`, the risks
  `∫⁻ y, ofReal ((y - p(x₀))²) ∂(κ ∘ₘ p^n)` taken in `ℝ≥0∞` (Conventions)
  (Tsybakov, Exercise 2.8, p. 135), and the same for `E ∫ (κ - p)²` (Exercise 2.10, p. 135).
  Proof: Le Cam's two-point method (2.2) with `p₁ = p₀ + L h^β φ((x - x₀)/h)` for a fixed
  `p₀ ∈ 𝒫(β, L/2)` bounded below near `x₀` and a smooth `φ` with `∫ φ = 0`, `h = n^{-1/(2β+1)}`,
  and `klDiv ≤ chiSqDiv = O(1/n)` per observation; for `L²`, Assouad (2.5) over `m ≍ 1/h`
  disjoint bumps.
- **Sobolev density rate** (van der Vaart, Thm 24.4, p. 348): for every density estimator,
  `sup_{f ∈ 𝓕_{m,M}} E ∫ (f̂_n - f)² ≥ D_{m,M} n^{-2m/(2m+1)}` for all large `n`, by Assouad (2.5)
  with `2^{r_n}` perturbations, `r_n ≍ n^{1/(2m+1)}`; with 5.2 the rate is exact.
- **Hölder regression** (Tsybakov, Thms 1.7 and 1.8, pp. 42 and 44, upper; Thm 2.8 and Cor 2.3,
  p. 107, and Thm 2.10 and Cor 2.5, p. 110, lower): for `Y i = f(i/n) + ξ i` with `ξ i` i.i.d.
  `N(0, σ²)`, `σ > 0`, the minimax risks over `holderClass β L` satisfy
  `0 < liminf n^{2β/(2β+1)} R_n^{(2)} ≤ limsup n^{2β/(2β+1)} R_n^{(2)} < ∞`, and the same for
  `R_n^{(∞)}` with `n/log n` in place of `n`. The `L²` upper bound is attained by the local
  polynomial estimator of degree `ℓ` with `h = c n^{-1/(2β+1)}` and a kernel with
  `K_min 1_{|u| ≤ Δ} ≤ K ≤ K_max 1_{|u| ≤ 1}`. The lower bounds are Fano (2.4) with the
  Varshamov–Gilbert family (2.3) for `L²`, and Fano with `M ≍ n^{1/(2β+1)}` disjoint bumps for
  the sup norm.
- **Bias and coverage.** At `h ≍ n^{-1/5}` the `h²` bias of 5.2 and 5.5 is of the order of the
  standard error, so the pointwise intervals `f̂ ± z_{α/2} sd` have asymptotic coverage strictly
  below `1 - α` when `f''(x) ≠ 0`, while `n h⁵ → 0` restores the nominal coverage (a corollary of
  the two central limit theorems).

*Needs:* 2.2–2.5, 5.1, 5.2, 5.4; Foundations 9.3.

### Examples

- Uniform kernel `K = ½ 1_{[-1,1]}`, `h = 1`, sample `(0, 2)`: `f̂(1) = (1/2)(½ + ½) = ½` and
  `f̂(0) = ¼`.

### Dependencies

Layer 2 (lower bounds in 5.9); Foundations 8.4, 8.5, 9.3; MathematicalStatisticsAsymptotic:
Lindeberg–Feller; Tau Ceti approximate identities and McDiarmid; Mathlib's `RKHS`.

## Layer 6: the Gaussian sequence model

The observation is `Y = θ + ε ξ` on `ℕ → ℝ` with the law `gaussSeqLaw θ ε` of the Conventions,
indexed from `0`; the `j`-th coordinate of the texts is index `j - 1`.

### 6.1 The model, ellipsoids and linear estimators

- `ellipsoid a C = {θ | ∑' j, a j² θ j² ≤ C²}` (the sum in `ℝ≥0∞`), for `a : ℕ → ℝ` nonnegative.
- `gaussSeqRisk κ θ ε = ∫⁻ y, ∑' j, ofReal ((y j - θ j)²) ∂(κ ∘ₘ gaussSeqLaw θ ε)` and
  `gaussSeqMinimax Θ ε = ⨅ κ Markov, ⨆ θ ∈ Θ, gaussSeqRisk κ θ ε`; the linear minimax risk
  `gaussSeqLinearMinimax Θ ε` is the same infimum over the deterministic diagonal estimators
  `y ↦ (c j y j)_j`, `c : ℕ → ℝ`.
- **Risk of a diagonal estimator.**
  `gaussSeqRisk (c ⊙ ·) θ ε = ∑' j, ofReal (c j² ε² + (1 - c j)² θ j²)`.
- **Finite-coordinate reduction.** If `θ` and `θ'` agree outside a finite set `S`, the law of
  the coordinates outside `S` is common to both; Bayes risks of priors supported on such `θ`
  reduce to the finite-dimensional normal model on `S`.

*Needs:* Mathlib `Measure.infinitePi`, `gaussianReal`, `minimaxRisk` for the shape of the
definition.

**Checks.**

- The estimator `Y` itself (`c = 1`) has risk `∑ ε² = ∞`; `c = 1_{j < k}` has risk
  `k ε² + ∑_{j ≥ k} θ j²`.

### 6.2 Periodic Sobolev classes as ellipsoids

- **Sobolev ellipsoids** (Tsybakov, Prop 1.14, p. 50): for an integer `β ≥ 1`, `L > 0` and the
  trigonometric basis `φ₁ = 1`, `φ_{2k} = √2 cos (2πkx)`, `φ_{2k+1} = √2 sin (2πkx)` of
  `L²[0, 1]`, `f = ∑ θ_j φ_j` belongs to `W^per(β, L)` iff
  `∑ a_j² θ_j² ≤ L² / π^{2β}` with `a_j = j^β` for even `j` and `(j - 1)^β` for odd `j`.
  Proof: the Fourier coefficients of `f^{(β)}` are `(2πk)^β` times those of `f`, up to the
  rotation within each pair `(φ_{2k}, φ_{2k+1})`, and Parseval.
- With `ε = σ n^{-1/2}`, the sequence model is the coordinate form of the white-noise model; this
  roadmap states every result in the sequence model.

*Needs:* 5.1; Mathlib `HilbertBasis` of `L²` from the Fourier basis on `AddCircle`.

### 6.3 Pinsker's theorem

For `a` nonnegative, nondecreasing and tending to `∞`, `C > 0`, `Θ = ellipsoid a C`:
- **Linear minimax risk** (`gaussSeqLinearMinimax_eq`, Johnstone, Thm 5.1, p. 142; Tsybakov,
  Lemma 3.2, p. 142): `gaussSeqLinearMinimax Θ ε = ε² ∑ (1 - a_j/μ)₊`, where `μ > 0` is the
  unique solution of `ε² ∑ a_j (μ - a_j)₊ = C²`, attained by `c_j = (1 - a_j/μ)₊`. Proof: the
  risk of `c` is convex in `c` and linear in `(θ_j²)`; a saddle point is
  `θ_j² = ε² (μ/a_j - 1)₊`.
- **Asymptotic minimaxity** (`tendsto_gaussSeqMinimax_div_linear`, Johnstone, Thm 5.3, p. 148;
  Tsybakov, Thm 3.1, p. 137): `gaussSeqMinimax Θ ε / gaussSeqLinearMinimax Θ ε → 1` as `ε → 0`.
  Proof: the Bayes risk of the independent priors `N(0, τ_j²)`, `τ_j² = (1 - δ) ε² (μ/a_j - 1)₊`, on
  the finitely many coordinates with `a_j < μ`, conditioned on `Θ`, bounds the minimax risk below
  (Mathlib `iSup_bayesRisk_le_minimaxRisk`); the prior puts mass `1 - o(1)` on `Θ` by Chebyshev, and
  the Bayes risk of the unconditioned prior is `∑ τ_j² ε² / (τ_j² + ε²)`.
- **Sobolev rate and constant** (`tendsto_gaussSeqMinimax_sobolev`): for `a_j = j^β` (one-based),
  `β > 0`, `gaussSeqMinimax Θ ε ~ P_β C^{2/(2β+1)} ε^{4β/(2β+1)}` with
  `P_β = (2β + 1)^{1/(2β+1)} (β/(β + 1))^{2β/(2β+1)}` (Johnstone, (5.15), p. 145, the Pinsker
  constant `P_r` with `r = 2β/(2β+1)`).
- **Two-sided rate.** If only `c j^β ≤ a_j ≤ C' j^β` for `j ≥ 2`, with `a_1 ≥ 0` arbitrary (the
  Sobolev ellipsoids of 6.2), then `gaussSeqMinimax Θ ε` lies between positive multiples,
  depending only on `β`, `c`, `C'`, of `C^{2/(2β+1)} ε^{4β/(2β+1)}` for all small `ε`; with
  `ε = n^{-1/2}` the rate is `n^{-2β/(2β+1)}`. Proof: monotonicity of the minimax risk under
  inclusion of ellipsoids; an unconstrained coordinate adds at most `ε²`.

*Needs:* 6.1; Mathlib `iSup_bayesRisk_le_minimaxRisk`, `bayesRisk`; the posterior mean of the
normal-location model (Foundations 9.4).

**Checks** (python).

- For `a_j = j`, `C = 1`: `ε^{-4/3} · ε² ∑ (1 - j/μ)₊ = 0.9036` at `ε = 10⁻³` and `0.9083` at
  `ε = 10⁻⁵`, tending to `P_1 = 3^{1/3} (1/2)^{2/3} = 0.90856`. For `β = 2`: `0.9660`, `0.9925`,
  tending to `P_2 = 0.99752`.

### 6.4 Soft thresholding

- **Soft thresholding** `softThreshold λ y = sign y · (|y| - λ)₊` and its one-coordinate risk
  `softThresholdRisk λ θ = E (softThreshold λ (θ + Z) - θ)²`, `Z ~ N(0, 1)`. This roadmap owns
  both; MathematicalStatisticsHighDimensional consumes them.
- **Risk at zero** (`softThresholdRisk_zero_le`, Johnstone, (8.7), p. 220): for `λ ≥ 0`,
  `softThresholdRisk λ 0 = 2 ∫_0^∞ u² φ(λ + u) du ≤ e^{-λ²/2}`. Proof:
  `φ(λ + u) = φ(u) e^{-λu - λ²/2} ≤ φ(u) e^{-λ²/2}` for `u ≥ 0`, and `2 ∫_0^∞ u² φ(u) du = 1`.
- **Risk bound** (`softThresholdRisk_le`, Johnstone, Lemma 8.3, p. 220): for `λ ≥ 0` and every
  `θ`, `softThresholdRisk λ θ ≤ min (softThresholdRisk λ 0 + θ²) (1 + λ²)`, hence
  `softThresholdRisk λ θ ≤ softThresholdRisk λ 0 + min (θ², 1 + λ²)`. Proof: the risk is
  increasing in `|θ|` with `∂/∂θ r(λ, θ) = 2θ Φ([-λ - θ, λ - θ]) ≤ 2θ` (Johnstone, (8.5)), and
  tends to `1 + λ²` as `θ → ∞` (Johnstone, (8.6)).
- **Oracle inequality** (`soft_threshold_oracle`, Johnstone, Prop 8.8, p. 227): in the finite
  model `Y = θ + σ ξ` on `Fin n → ℝ`, `n ≥ 1`, soft thresholding
  `η_λ(y) = sign y (|y| - λ)₊` at `λ = σ √(2 log n)` satisfies
  `E ‖η_λ(Y) - θ‖² ≤ (2 log n + 1) (σ² + ∑ min (θ i²) σ²)`. Proof (for `σ = 1`, by scaling): the
  two bullets above give `n r(λ, 0) ≤ 1` and `min (θ², 1 + λ²) ≤ (1 + λ²) min (θ², 1)`.

*Needs:* 6.1 (finite form); Mathlib `gaussianReal`, `integral_gaussian`.

**Checks** (python, numerical integration): `r(λ, 0) ≤ e^{-λ²/2}` and
`r(λ, θ) ≤ r(λ, 0) + min (θ², 1 + λ²)` hold on the grid `λ ∈ {0, ½, 1, 2, 3}`,
`θ ∈ [-6, 6]`; for `n = 100` and one coordinate `θ = 3σ` the risk is `7.22 σ²`, below the bound
`20.42 σ²`.

### 6.5 The chi-bar-squared law

Let `K = {x | ∀ k, ⟪A k, x⟫ ≤ 0}` be a polyhedral cone in `EuclideanSpace ℝ (Fin p)` given by
finitely many `A k`, `P_K` the metric projection onto `K`, and for `y ∈ K` let
`faceDim K y` be the dimension of the span of the smallest face of `K` containing `y`, namely
`{x ∈ K | ∀ k, ⟪A k, y⟫ = 0 → ⟪A k, x⟫ = 0}`.
- **Likelihood ratio.** For `Y ~ N(μ, I)`, the likelihood-ratio statistic for `μ = 0` against
  `μ ∈ K` is `‖Y‖² - ‖Y - P_K Y‖² = ‖P_K Y‖²`, by `⟪Y - P_K Y, P_K Y⟫ = 0`
  (Mathlib `norm_eq_iInf_iff_real_inner_le_zero` applied at `0` and `2 P_K Y`).
- **Chi-bar-squared** (`map_norm_sq_metricProj_stdGaussian`, Robertson–Wright–Dykstra, Thm 2.3.1,
  p. 69): under `μ = 0` the law of `‖P_K Y‖²` is `∑_{j=0}^p w_j χ²_j` with
  `w_j = P(faceDim K (P_K Y) = j)` and `χ²_0 = δ₀` (Tau Ceti's `chiSquaredMeasure 0`). Proof: for
  each face `F` with span `L`, on the event `{P_K Y ∈ relint F}` one has `P_K Y = P_L Y`, and the
  event is determined by the direction of `P_L Y` and by `P_{L^⊥} Y`; Tau Ceti's Gaussian
  projection laws make `‖P_L Y‖²` a `χ²_{dim L}` independent of both.

*Needs:* Mathlib `exists_norm_eq_iInf_of_complete_convex`, `norm_eq_iInf_iff_real_inner_le_zero`,
`stdGaussian`; Tau Ceti `HasLaw.norm_sq_orthogonalProjectionOnto_stdGaussian`,
`HasLaw.iIndepFun_orthogonalProjectionOnto_stdGaussian`, `chiSquaredMeasure`.

**Checks.**

- The orthant `ℝ²₊`: `P_K Y = (Y₁⁺, Y₂⁺)`, so `w = (1/4, 1/2, 1/4)` (Monte Carlo:
  `0.249, 0.501, 0.250`), and `P(χ̄² > 2.706) = ½ P(χ²₁ > 2.706) + ¼ P(χ²₂ > 2.706) = 0.1146`
  (python).
- `K` a subspace (`A` closed under negation): `w_{dim K} = 1` and the law is `χ²_{dim K}`.

### 6.6 The detection boundary

Let `Θ = ellipsoid a R` with `a_j = j^β` (one-based), `β > 0`, `R > 0`, and `ε = n^{-1/2}`. For
`ρ > 0` let
`γ_n(ρ) = ⨅ φ test, (∫ φ d gaussSeqLaw 0 ε + ⨆_{θ ∈ Θ, ‖θ‖₂ ≥ ρ} ∫ (1 - φ) d gaussSeqLaw θ ε)`
and `r_n = n^{-2β/(4β+1)}`.
- **Detection boundary** (`detection_boundary`, Ingster–Suslina): if `ρ_n / r_n → 0` then
  `γ_n(ρ_n) → 1`, and if `ρ_n / r_n → ∞` then `γ_n(ρ_n) → 0`. Since `2β/(4β + 1) > β/(2β + 1)`,
  `r_n` is of smaller order than the estimation rate `n^{-β/(2β+1)}` of 6.3. Proof of the lower
  bound: the uniform prior on `θ = ρ m^{-1/2} (±1, …, ±1, 0, …)` over the first `m ≍ ρ^{-1/β}`
  coordinates lies in the alternative; by the mixture identity of 1.2,
  `1 + χ² = ∏_{j ≤ m} cosh (ρ² n / m) ≤ exp (n² ρ⁴ / (2m))`, and `γ ≥ 1 - √χ² / 2`. Upper bound: the
  test rejecting when `∑_{j ≤ m} (Y_j² - ε²) > c ε² √(2m)` with `m ≍ ρ^{-1/β}`, by Chebyshev under
  both hypotheses.

*Needs:* 1.2, 1.4, 6.1; Foundations 1.3 (tests).

**Checks.**

- `cosh t ≤ e^{t²/2}` (compare series termwise: `(2k)! ≥ 2^k k!`), so
  `∏_{j ≤ m} cosh (ρ² n/m) ≤ exp (m (ρ² n/m)²/2) = exp (n² ρ⁴/(2m))`; with `m = ρ^{-1/β}` this is
  `exp (n² ρ^{4 + 1/β} / 2)`, which tends to `1` iff `ρ ≪ n^{-2β/(4β+1)}`.

### Examples

- `n = 100`, `β = 1`: `r_n = 100^{-2/5} = 0.158`, against the estimation rate
  `100^{-1/3} = 0.215`.

### Dependencies

Layers 1, 2 and 5.1; Foundations 1.3, 9.4; Mathlib's decision theory and Gaussian laws; Tau Ceti's
Gaussian projection laws and chi-squared laws.

## Layer 7: shape constraints

### 7.1 Isotonic least squares

For `y : Fin n → ℝ` and weights `w : Fin n → ℝ` with `w i > 0`:
- `isotonicRegression w y i = max_{a ≤ i} min_{b ≥ i} (∑_{j=a}^b w j y j) / (∑_{j=a}^b w j)`.
- **Characterization** (`isMinOn_isotonicRegression`, Robertson–Wright–Dykstra, Thm 1.4.4,
  p. 23): `isotonicRegression w y` is monotone and is the unique minimizer of
  `θ ↦ ∑ w i (y i - θ i)²` over the monotone `θ`; it also equals the min–max formula
  `min_{b ≥ i} max_{a ≤ i}` of the same averages. Proof: existence and uniqueness are the
  projection onto a closed convex cone in the weighted Euclidean space
  (`exists_norm_eq_iInf_of_complete_convex`); the variational inequality
  `norm_eq_iInf_iff_real_inner_le_zero` identifies the projection with the max–min formula on
  each block of constancy.
- **Convex minorant** (Robertson–Wright–Dykstra, Thm 1.2.1, p. 7; Groeneboom–Jongbloed,
  Lemma 2.1, p. 19): `isotonicRegression w y i` is the left slope at `W_i = ∑_{j ≤ i} w j` of the
  greatest convex minorant of the cumulative-sum diagram through `(0, 0)` and
  `(W_i, ∑_{j ≤ i} w j y j)`.
- **Properties.** `∑ w i isotonicRegression w y i = ∑ w i y i`; the map is monotone in `y` and
  commutes with adding constants and with positive scaling.

*Needs:* Mathlib `exists_norm_eq_iInf_of_complete_convex`, `norm_eq_iInf_iff_real_inner_le_zero`,
`Monotone`.

**Checks.**

- Unit weights, `y = (3, 1, 2)`: all averages over windows containing `0` from `a = 0` give
  `min (3, 2, 2) = 2`; the fit is `(2, 2, 2)`. `y = (1, 3, 2)`: `(1, 2.5, 2.5)`. A monotone `y` is
  its own fit.

### 7.2 The risk of isotonic regression

- **Risk bound** (`isotonic_risk_le`, Samworth–Shah, Thm 9.39, pp. 299–300): there is a universal
  `C` such that for `Y i = θ* i + ε i` with `θ*` nondecreasing and independent errors of mean `0`
  and variance `1`, the unit-weight isotonic fit satisfies
  `n⁻¹ E ‖θ̂ - θ*‖² ≤ C (((θ*_{n} - θ*_{1}) / n)^{2/3} + log (e n) / n)`. In particular the worst
  case over nondecreasing `θ*` with `‖θ*‖_∞ ≤ 1` is at most `C' n^{-2/3}`, and for constant `θ*`
  the bound is `C log (e n)/n`. Proof: the max–min formula of 7.1 reduces the risk at `i` to
  averages of the errors over windows, controlled by Kolmogorov's maximal inequality, with the
  window chosen by the local variation of `θ*`.
- **Lower bound** (`isotonic_minimax_lower`, Samworth–Shah, Example 8.9 and Exercise 8.17, for
  the construction): for standard normal errors, every estimator has worst-case risk at least
  `c n^{-2/3}` over the same class, `c` universal. Proof: Assouad (2.5) over `m ≍ n^{1/3}`
  blocks with a staircase perturbation of height `≍ n^{-1/3}` on each block.

*Needs:* 2.5, 7.1; Mathlib `MeasureTheory.Submartingale` maximal inequalities.

### 7.3 The Grenander estimator

For `x : Fin n → ℝ` with positive entries, `F̂_n` the empirical distribution function:
- `leastConcaveMajorant F t = ⨅_{(a, b) : ∀ s ≥ 0, F s ≤ a + b s} (a + b t)` for `t ≥ 0`, when
  `F` has an affine majorant on `[0, ∞)` (as `F̂_n ≤ 1` does); the family is then nonempty and
  bounded below by `F t`. The value is `0` by convention for `t < 0` and when there is no affine
  majorant. `grenander x t` is its left derivative at `t > 0`, its right derivative at `0`, and
  `0` for `t < 0`, so only values of the majorant on `[0, ∞)` enter.
- **Maximum likelihood** (`grenander_isMaxLikelihood`, van der Vaart, Lemma 24.5, p. 350;
  Groeneboom–Jongbloed, Lemma 2.2, p. 23): `grenander x` is a nonincreasing probability density on
  `[0, ∞)`, constant on each interval `(x₍ᵢ₋₁₎, x₍ᵢ₎]`, and it maximizes the likelihood
  `∏ f (x i)` among nonincreasing densities on `[0, ∞)`, uniquely on `(0, x₍ₙ₎]` (the value at
  `0` of a nonincreasing density does not enter the likelihood); equivalently
  it maximizes `∑ log f (x i)` among those densities positive at every `x i` (Conventions). With
  Lean's `log 0 = 0` the sum of logarithms over all densities would be a different problem: for
  the sample `(1, 3)` a density vanishing on `[1, ∞)` would score `0 > log (1/2) + log (1/4)`.
- **Switching relation** (`grenander_le_iff`): for `t > 0` and `a > 0`,
  `grenander x t ≤ a ↔ ŝ(a) < t`, where `ŝ(a)` is the smallest maximizer of
  `s ↦ F̂_n(s) - a s` over `s ≥ 0` (attained at `0` or at a data point). This is the relation used
  in the proof of van der Vaart, Thm 24.7, p. 353, and Groeneboom–Jongbloed, Thm 3.5, p. 64, in
  the conventions of this roadmap.

*Needs:* Foundations 9.1; Mathlib `ConcaveOn`, `derivWithin`.

**Checks.**

- Sample `(1, 3)`: the majorant has slopes `½` on `[0, 1]` and `¼` on `[1, 3]`, so the estimator is
  `½` on `(0, 1]`, `¼` on `(1, 3]` and `0` beyond; it integrates to `½ + ½ = 1`.
- Switching for this sample: `F̂ - a s` takes the values `0, ½ - a, 1 - 3a` at `0, 1, 3`; at
  `a = ¼` the maximizers are `1` and `3`, `ŝ = 1`, and `grenander t ≤ ¼ ↔ 1 < t`; at `a = 0.1`,
  `ŝ = 3` and `grenander t ≤ 0.1 ↔ 3 < t`. The largest maximizer would fail at `a = ¼`.
- Majorant at negative arguments (negative control): for the sample `(1, 3)`, `(a, b) = (1, b)`
  is an affine majorant of `F̂` on `[0, ∞)` for every `b ≥ 0`, with value `1 - b` at `t = -1`.
  The family is unbounded below there and the real infimum would be Lean's junk `0`; the
  convention makes `0` the stated value for `t < 0`, and `grenander` never reads it.

### 7.4 Chernoff's distribution and the cube-root limit

- **Two-sided Brownian motion** from two processes `B₁`, `B₂` with `IsBrownianReal` that are
  independent: `W t = B₁ t` for `t ≥ 0` and `B₂ (-t)` for `t < 0`. The **Chernoff variable** is
  `chernoffArgmax W = sSup {t | ∀ s, W s - s² ≤ W t - t²}`. On the null set of paths where the
  set of maximizers is empty or unbounded above the real supremum is Lean's junk `0`; laws and
  limits in distribution do not see it.
- **Existence and uniqueness** (`ae_existsUnique_argmax_chernoff`): almost surely
  `t ↦ W t - t²` has exactly one maximizer, so `chernoffArgmax W` is that maximizer. Proof:
  `W t / t → 0` a.s. (StochasticCalculus) and continuity give a maximum; uniqueness is the
  argument of Kim and Pollard for Gaussian processes with `Var (W s - W t) ≠ 0` for `s ≠ t`,
  through the a.s. uniqueness of the maximum of a continuous Gaussian process on each pair of
  disjoint rational intervals.
- **Symmetry.** `chernoffArgmax W` and `-chernoffArgmax W` have the same law; its law does not
  depend on the choice of `B₁`, `B₂` (Groeneboom–Jongbloed, Thm 3.9, p. 76, for the density).
- **Cube-root limit** (`tendstoInDistribution_grenander`, van der Vaart, Thm 24.7, p. 353;
  Groeneboom–Jongbloed, Thm 3.5, p. 64): for a nonincreasing density `f` on `[0, ∞)`
  differentiable at `x₀ > 0` with `f'(x₀) < 0` and `f(x₀) > 0`,
  `n^{1/3} (grenander X x₀ - f(x₀)) ⇝ |4 f'(x₀) f(x₀)|^{1/3} · chernoffArgmax W`. Proof: by the
  switching relation the event `{n^{1/3}(f̂ - f(x₀)) ≤ u}` is an event for the argmax of the
  local process `s ↦ n^{2/3}((F̂_n - F)(x₀ + n^{-1/3} s) - (F̂_n - F)(x₀)) + …`, which converges in
  `ℓ^∞` on compacts to `√f(x₀) W(s) + ½ f'(x₀) s²` by the local empirical-process limit below
  and a deterministic Taylor expansion of `F`; the rate theorem for M-estimators gives tightness
  of the argmax, and the argmax continuous-mapping theorem with the uniqueness above gives the
  limit; Brownian scaling turns the limit into the stated multiple of `chernoffArgmax`.
- **Local empirical process** (van der Vaart, Example 19.29, p. 283, by the argument of
  Thm 19.28, pp. 282–283): for i.i.d.
  observations with a law whose distribution function `F` is differentiable at `x₀` with
  `F'(x₀) = f(x₀)`, and every `K > 0`, the processes
  `Z_n(s) = n^{2/3} ((F̂_n - F)(x₀ + n^{-1/3} s) - (F̂_n - F)(x₀))`, `s ∈ [-K, K]`, converge
  weakly in `ℓ^∞([-K, K])` to `√f(x₀) W` for a two-sided Brownian motion `W`. This is a
  triangular-array statement: `Z_n = 𝔾_n g_{n,s}` for the class
  `g_{n,s} = n^{1/6} (1_{(-∞, x₀ + n^{-1/3} s]} - 1_{(-∞, x₀]})`, which changes with `n` and whose
  envelope `n^{1/6} 1_{(x₀ - n^{-1/3} K, x₀ + n^{-1/3} K]}` grows; the fixed-class Donsker
  theorems of MathematicalStatisticsAsymptotic do not apply to it, and this roadmap owns it.
  Proof: the finite marginals converge by MathematicalStatisticsAsymptotic's Lindeberg–Feller
  theorem (1.2), the envelope satisfying the Lindeberg condition because `n · n^{-1/3} → ∞`, and
  the covariances `P(g_{n,s} g_{n,t}) - P g_{n,s} P g_{n,t}` tend to `f(x₀) min(|s|, |t|)` for `s`,
  `t` of the same sign and to `0` otherwise, since
  `n^{1/3} (F(x₀ + n^{-1/3} s) - F(x₀)) → f(x₀) s` uniformly for `|s| ≤ K`; asymptotic
  equicontinuity for `ρ(s, t) = |s - t|` follows from the bracketing maximal inequality of
  MathematicalStatisticsAsymptotic (3.3), applied for each `n` to the differences on a partition
  of `[-K, K]` into intervals of length `δ`, with brackets between consecutive points of a grid
  on which `F` has equal increments, so that the bracketing numbers at `L²(P)` size `ε` are
  `O(K/ε²)` uniformly in `n`; then convergence from marginals and equicontinuity
  (MathematicalStatisticsAsymptotic 2.3) gives a tight limit, identified with `√f(x₀) W` by the
  uniqueness of tight laws with given marginals (2.3). It is stated separately from the argmax
  and rate steps above.

*Needs:* 7.3; Mathlib `IsBrownianReal`; StochasticCalculus: `B t / t → 0`;
MathematicalStatisticsAsymptotic: the Lindeberg–Feller theorem (1.2), convergence from marginals and
equicontinuity with uniqueness from marginals (2.3), the bracketing maximal inequality (3.3), the
rate theorem for M-estimators and the argmax continuous-mapping theorem.

### 7.5 Log-concave maximum likelihood

Let `𝓕_d` be the upper semicontinuous densities `f : EuclideanSpace ℝ (Fin d) → ℝ≥0∞` with Tau
Ceti's `TauCeti.LogConcave f` and `∫⁻ f = 1`.
- **Log-likelihood** (`logLikelihood`): `logLikelihood P f = ∫ log f dP` in `EReal`, with the
  value `⊥` unless `f > 0` holds `P`-almost everywhere and `log f` is `P`-integrable
  (Conventions). The densities of `𝓕_d` are bounded, so for them the value `⊥` is exactly the
  case `∫ log f dP = -∞`. The extended value is essential: with the real integral and
  `log 0 = 0`, for `P = (δ₋₁ + δ₁)/2` the uniform densities on `[-1 - δ, -1 + δ]` would have
  objective `½ log (1/(2δ)) → ∞`, and no maximizer would exist.
- **Log-concave projection** (`existsUnique_logConcaveProjection`, Samworth–Shah, Thm 9.15,
  p. 266): for a probability measure `P` with `∫ ‖x‖ dP < ∞` and `P H < 1` for every affine
  hyperplane `H`, `logLikelihood P` has a unique maximizer `f*` in `𝓕_d`, its value is finite,
  and
  `interior (convexSupport P) ⊆ {f* > 0} ⊆ convexSupport P`. Proof: the functional is concave
  and upper semicontinuous on a compact family after the hyperplane condition bounds
  `sup log f` (Samworth–Shah's argument); uniqueness by strict concavity of `log ∫ exp`.
- **The estimator.** For `x : Fin n → ℝ^d` with `n ≥ d + 1` and `d`-dimensional convex hull
  `C_n`, the empirical distribution satisfies the hypotheses, so the log-concave maximum
  likelihood estimator `f̂_n` exists and is unique; it vanishes outside `C_n`, and `log f̂_n` on
  `C_n` is the tent function `inf {g | g concave, g (x i) ≥ y i ∀ i}` for suitable heights `y`,
  piecewise affine on `C_n`.
- **Rate in dimension one** (Samworth–Shah, Thm 9.26, p. 279): for `d = 1` and samples from
  `f₀ ∈ 𝓕_1`, `n ≥ 2`, `sup_{f₀} E sqHellinger(f̂_n, f₀) ≤ C n^{-4/5}`, `C` universal. Proof: the
  bracketing entropy of `𝓕_1` in Hellinger distance after affine standardization, and the
  Hellinger rate theorem for maximum likelihood (MathematicalStatisticsAsymptotic: the rate
  theorem for M-estimators).
- **Lower bounds** (Samworth–Shah, Thm 9.26, p. 279): for every `d ≥ 1` there is `c_d > 0` with
  `sup_{f₀ ∈ 𝓕_d} E sqHellinger(f̃_n, f₀) ≥ c_d n^{-4/5}` for `d = 1` and `≥ c_d n^{-2/(d+1)}`
  for `d ≥ 2`, for every estimator `f̃_n`. Proof: Assouad (2.5) with perturbations of a
  log-concave density by `≍ n^{(d-1)/(d+1)}` caps near the boundary of its support for `d ≥ 2`
  and by interior bumps of width `n^{-1/5}` for `d = 1`, with the Hellinger form of 2.5.

*Needs:* 2.5; Tau Ceti `TauCeti.LogConcave`, `LogConcave.lintegral_prod_right`;
MathematicalStatisticsAsymptotic: the rate theorem for M-estimators; Mathlib `convexHull`,
`ConcaveOn`, `UpperSemicontinuous`.

**Checks.**

- Two points `x₁ < x₂` in `d = 1`: the tent function is affine on `[x₁, x₂]`; among the densities
  `e^{a + b t}` on `[x₁, x₂]` the likelihood `2a + b(x₁ + x₂)` with `∫ e^{a + bt} = 1` is maximal
  at `b = 0` by Jensen, so `f̂` is uniform on `[x₁, x₂]`.

### Examples

- Isotonic regression with weights `(1, 2)` and `y = (2, 1)`: the pooled value
  `(2 + 2)/3 = 4/3` for both coordinates.

### Dependencies

Layers 2 and 5; Foundations 9.1; MathematicalStatisticsAsymptotic: the Lindeberg–Feller
theorem, convergence from marginals and equicontinuity, the bracketing maximal inequality, the
rate theorem for M-estimators and the argmax theorem; StochasticCalculus:
the growth of Brownian motion; Tau Ceti log-concavity.

## Layer 8: functional data

`H` is a real separable Hilbert space with its Borel σ-algebra (Conventions), `X : Ω → H`
measurable with `MemLp X 2 μ` under a probability measure `μ`, and `m = ∫ X dμ`.

### 8.1 The covariance operator

- `centeredCovariance μ X = covarianceOperator (μ.map (fun ω ↦ X ω - m))`, with Mathlib's
  uncentered `covarianceOperator`.
- **Covariance identity** (Hsing–Eubank, Thm 7.2.5, p. 180):
  `⟪centeredCovariance μ X x, y⟫ = ∫ ⟪X - m, x⟫ ⟪X - m, y⟫ dμ`; the operator is symmetric and
  positive (Mathlib `covarianceOperator_inner`, `isPositive_covarianceOperator`).
- **Trace class** (`centeredCovariance_trace`, Hsing–Eubank, Thm 7.2.5, p. 180): for every Hilbert
  basis `b`, `∑' i, ⟪C (b i), b i⟫ = ∫ ‖X - m‖² dμ`; `C` is compact; and
  `nuclearENorm C = ofReal (∫ ‖X - m‖² dμ)`. Proof: the first identity is Parseval inside the
  integral; `hilbertSchmidtEnergy C b ≤ ‖C‖ ∑ ⟪C b i, b i⟫ < ∞`, so the approximation numbers are
  square-summable (Tau Ceti `tsum_singularValue_sq_eq_hilbertSchmidtEnergy`) and tend to `0`,
  hence `C` is compact (`isCompactOperator_of_tendsto_singularValue`); the last identity,
  `nuclearENorm_centeredCovariance`, is proved in 8.2 from the trace of a positive compact
  operator.
- **Support** (Hsing–Eubank, Thm 7.2.5, p. 180): `X - m` lies a.s. in the closure of the range of
  `C`.

*Needs:* Mathlib `covarianceOperator`, `HilbertBasis`, `IsCompactOperator`; Tau Ceti
`hilbertSchmidtEnergy`, `tsum_singularValue_sq_eq_hilbertSchmidtEnergy`,
`isCompactOperator_of_tendsto_singularValue`; 8.2 for the trace-norm identity only.

### 8.2 Eigen-expansions of compact positive operators

- `IsEigenExpansion T λ φ` for `T : H →L[ℝ] H`, `λ : ℕ → ℝ`, `φ : ℕ → H`: `λ` is antitone,
  nonnegative and tends to `0`; `φ` restricted to `{j | 0 < λ j}` is orthonormal; and
  `HasSum (fun j ↦ λ j • ⟪x, φ j⟫ • φ j) (T x)` for every `x`.
- **Existence** (`exists_isEigenExpansion`): a positive compact `T` has an eigen-expansion with
  `λ j = singularValue T j`. Proof: Tau Ceti's
  `exists_hilbertBasis_forall_hasEigenvector` gives a Hilbert basis of eigenvectors; finitely
  many eigenvalues exceed each positive level (compactness), so the positive ones can be listed in
  decreasing order with multiplicity; the identification with the approximation numbers is the
  min–max characterization `singularValue_eq_iInf_nnnorm_comp_orthogonal`.
- **Ky Fan's maximum principle** (Hsing–Eubank, Thm 4.2.7, p. 100): for every orthonormal
  `v : Fin k → H`, `∑ i, ⟪T (v i), v i⟫ ≤ ∑_{j < k} λ j`, with equality for `v = φ` on the first
  `k` indices when `λ (k - 1) > 0` (then `φ 0, …, φ (k - 1)` are orthonormal). `IsEigenExpansion`
  constrains `φ` only at positive eigenvalues; at a zero eigenvalue `φ j` may be `0`. Proof: Tau
  Ceti's `IsPositive.exists_orthonormal_kyFanGauge_le_sum_re_inner_add` and `kyFanGauge`, the sum
  of the first `k` approximation numbers.
- **Trace of a positive compact operator** (`nuclearENorm_eq_tsum_inner`): for a positive compact
  `T` on `H` and every Hilbert basis `b`, `nuclearENorm T = ∑' i, ofReal ⟪T (b i), b i⟫`. Proof:
  Tau Ceti's `exists_hilbertBasis_forall_hasEigenvector` gives a Hilbert basis of eigenvectors,
  in which the right side is the sum of the eigenvalues, which by the existence bullet are the
  approximation numbers; the right side does not depend on `b`, by writing
  `⟪T b i, b i⟫ = ‖T^{1/2} b i‖²` and the basis independence of `hilbertSchmidtEnergy`.
- **Trace norm of the covariance** (`nuclearENorm_centeredCovariance`):
  `nuclearENorm (centeredCovariance μ X) = ofReal (∫ ‖X - m‖² dμ)`, from the previous bullet and
  the diagonal identity of 8.1.

*Needs:* Tau Ceti `exists_hilbertBasis_forall_hasEigenvector`, `singularValue`,
`singularValue_eq_iInf_nnnorm_comp_orthogonal`, `kyFanGauge`, `hilbertSchmidtEnergy`; 8.1 only
for the last bullet. The operator-theoretic bullets do not use 8.1.

**Checks.**

- The Brownian-motion covariance `s ∧ t` on `L²[0, 1]` has eigenvalues `4/((2j - 1)π)²` (one-based)
  with eigenfunctions `√2 sin ((j - ½)πt)`, summing to `∫₀¹ t dt = ½` (python: `0.4999995` for
  `2·10⁵` terms); the bridge covariance `s ∧ t - st` has `1/(jπ)²` with `√2 sin (jπt)`, summing to
  `∫₀¹ t(1 - t) dt = 1/6`.

### 8.3 The Karhunen–Loève expansion and principal components

Let `C = centeredCovariance μ X` with an eigen-expansion `(λ, φ)` from 8.2.
- **Karhunen–Loève** (`karhunenLoeve`, Hsing–Eubank, Thms 7.2.6–7.2.7, p. 181): the scores
  `ξ j = ⟪X - m, φ j⟫ / √(λ j)`, `λ j > 0`, have mean `0`, variance `1` and are uncorrelated, and
  `X = m + ∑_{λ j > 0} √(λ j) ξ j φ j` in `L²(μ; H)` and almost surely in `H`. Proof: the moments
  are the covariance identity of 8.1; for a.s. convergence, the series is the expansion of
  `X - m` in the orthonormal family `φ`, whose closed span is the closure of the range of `C`,
  which contains `X - m` a.s. (8.1).
- **Optimality of principal components** (`fpca_optimal`, Hsing–Eubank, Thm 7.2.8, p. 181): for
  every `k` such that `H` has a subspace of dimension `k`,
  `⨅_{V, finrank V = k} ∫ ‖X - m - P_V (X - m)‖² dμ = ∑_{j ≥ k} λ j`. If `λ (k - 1) > 0`, the
  infimum is attained at `V = span {φ 0, …, φ (k - 1)}`, which then has dimension `k`, and if
  moreover `λ (k - 1) > λ k` this is the only minimizer. If only `r < k` eigenvalues are
  positive, the infimum is `0` and the minimizers are exactly the `k`-dimensional `V` containing
  `span {φ j | λ j > 0}` (no choice of the `φ j` with `λ j = 0` is made). Proof:
  `E ‖(I - P_V)(X - m)‖² = E ‖X - m‖² - ∑ ⟪C v i, v i⟫` for an orthonormal basis `v` of `V`, and
  Ky Fan (8.2), with the equality case for uniqueness; in the degenerate case,
  `E ‖(I - P_V)(X - m)‖² = 0` iff `(I - P_V) C = 0`, iff `V` contains the range of `C`.

*Needs:* 8.1, 8.2; Mathlib `Submodule.starProjection`, `Orthonormal`.

### 8.4 Gaussian measures on a Hilbert space

- `gaussianHilbert T`, for `T` positive compact with eigen-expansion `(λ, φ)` and
  `∑ λ j < ∞`: the law of `z ↦ ∑' j, √(λ j) z j • φ j` (the limit of the partial sums where it
  exists, `0` elsewhere) under `Measure.infinitePi (fun _ ↦ gaussianReal 0 1)`.
- **Existence and uniqueness** (`isGaussian_gaussianHilbert`, `eq_gaussianHilbert`): the series
  converges a.s.; `gaussianHilbert T` satisfies Mathlib's `IsGaussian`, is centered and has
  `covarianceOperator (gaussianHilbert T) = T`; and every centered Gaussian measure on `H` with
  covariance operator `T` equals it. Proof: a.s. convergence because `∑ λ j < ∞` makes the
  partial sums Cauchy in `L²`, hence a.s. along the full sequence by Kolmogorov's two-series
  argument for independent summands (`Mathlib` martingale convergence); uniqueness by
  `Measure.ext_of_charFunDual`, since a centered Gaussian law is determined by its covariance
  through the characteristic functional `exp (-⟪T x, x⟫/2)`.
- A positive compact operator is the covariance of a Gaussian measure iff `nuclearENorm T < ∞`.

*Needs:* 8.1, 8.2; Mathlib `IsGaussian`, `Measure.ext_of_charFunDual`, `Measure.infinitePi`,
`tendsto_ae_condExp` (for the a.s. convergence of the series).

### 8.5 The Hilbertian central limit theorem

- **Central limit theorem** (`tendstoInDistribution_hilbert_clt`, Hsing–Eubank, Thm 7.7.6,
  p. 210): for an i.i.d. sequence `X i` in `H` (Foundations 8.5) with `E ‖X 0‖² < ∞`,
  `n^{-1/2} ∑_{i < n} (X i - m) ⇝ gaussianHilbert C`. Proof: for every finite-dimensional
  subspace `V`, the projections converge by Mathlib's multivariate route (the scalar central
  limit theorem and the Cramér–Wold device `tendstoInDistribution_iff_tendstoInDistribution_inner`
  in `V`); tightness by the flat-concentration criterion (Hsing–Eubank, Thm 7.7.5, p. 209):
  `E ‖P_{V_k^⊥} S_n‖² = ∑_{j ≥ k} λ j` uniformly in `n`, for `V_k` spanned by the first `k`
  eigenvectors; the limit is identified by 8.4.

*Needs:* 8.3, 8.4; Foundations 8.5; Mathlib `tendstoInDistribution_inv_sqrt_mul_sum_sub`,
`tendstoInDistribution_iff_tendstoInDistribution_inner`, `IsTightMeasureSet`.

### 8.6 Asymptotics of functional principal components

For an i.i.d. sequence with `E ‖X 0‖⁴ < ∞`, the empirical covariance
`Ĉ_n = n⁻¹ ∑_{i<n} (X i - X̄_n) ⊗ (X i - X̄_n)` (a finite-rank positive operator) and its
approximation numbers `λ̂_j = singularValue Ĉ_n j`:
- **Consistency** (Hsing–Eubank, Thm 8.1.2, p. 212): `‖Ĉ_n - C‖ → 0` in probability, with
  `E ‖Ĉ_n - C‖²_{HS} = O(1/n)`; hence `|λ̂_j - λ_j| ≤ ‖Ĉ_n - C‖` (approximation numbers are
  `1`-Lipschitz in the operator norm) is `O_P(n^{-1/2})`.
- **Eigenvalues** (`tendstoInDistribution_fpca_eigenvalue`, Hsing–Eubank, Thm 9.1.3, p. 255): if
  `λ_j` is positive and simple, `√n (λ̂_j - λ_j) ⇝ N(0, Var ⟪X 0 - m, φ_j⟫²)`; for Gaussian `X`
  the variance is `2 λ_j²`. Proof: the perturbation identity
  `λ̂_j - λ_j = ⟪(Ĉ_n - C) φ̂_j, φ̂_j⟫ + O(‖Ĉ_n - C‖²/gap)` (Hsing–Eubank, Thm 5.1.6, p. 136),
  so `√n (λ̂_j - λ_j) = √n ⟪(Ĉ_n - C) φ_j, φ_j⟫ + o_P(1)`, a scalar average plus `o_P(1)`, and
  Mathlib's central limit theorem.
- **Eigenfunctions** (Hsing–Eubank, Thm 5.1.8, p. 138, and Thm 9.1.3, p. 255): for any unit
  eigenvector `φ̂_j` of `Ĉ_n` for `λ̂_j`, signed so that `⟪φ̂_j, φ_j⟫ ≥ 0`,
  `‖φ̂_j - φ_j‖ = O_P(n^{-1/2})` and
  `φ̂_j - φ_j = ∑_{k ≠ j} ⟪(Ĉ_n - C) φ_j, φ_k⟫ / (λ_j - λ_k) · φ_k + o_P(n^{-1/2})`, the sum over an
  eigenbasis including the null space, which converges because the gaps are bounded below.

*Needs:* 8.1–8.5; Foundations 8.2–8.4; Tau Ceti `abs_singularValues_sub_singularValues_le` for the
Lipschitz bound in finite rank and `singularValue_eq_iInf_nnnorm_comp_orthogonal` in general.

**Checks.**

- Gaussian `X`: `⟪X - m, φ_j⟫ ~ N(0, λ_j)`, so `Var ⟪X - m, φ_j⟫² = λ_j² Var Z² = 2 λ_j²`.

### 8.7 Functional linear regression

Let `H = L²[0, 1]`, `X` centered with continuous covariance kernel, eigenvalues `λ` (8.2) and
tails `V_k = ∑_{j > k} λ_j`; `Y i = ⟪β, X i⟫ + ε i` with errors independent of the design, mean
`0` and variance `σ²`; `β ∈ W_q[0, 1]`, `‖g‖²_{W_q} = ‖g‖² + ‖g^{(q)}‖²`; and the penalized
estimator `β̂_η = argmin_{g ∈ W_q} n⁻¹ ∑ (Y i - ⟪g, X i⟫)² + η ‖g‖²_{W_q}`, which exists and is
unique for `η > 0` (a positive definite quadratic problem on the Hilbert space `W_q`).
- **Prediction rate** (Hsing–Eubank, Thm 11.2.7, p. 317): if
  `V_k = O(k^{-α})`, `α > 0`, and the scores `Z_j = ⟪X, φ_j⟫` satisfy
  `Var (Z_j Z_k) ≤ c λ_j λ_k`, then for `η = n^{-(2q+α+1)/(2q+α+2)}`,
  `E_{ε,X} (⟪X, β̂_η⟫ - ⟪X, β⟫)² = O_P(n^{-(2q+α+1)/(2q+α+2)} + n^{-(α+1)/2})`, the expectation
  over the errors and an independent copy `X`, given the design. For `α ≥ 1` the first term
  dominates.
- **Lower bound** (Hsing–Eubank, Thm 11.3.1, p. 318): for `α ≥ 1` and the class `Θ` of models with
  `‖β‖_{W_q} ≤ 1` and `V_k ≤ k^{-α}`,
  `liminf_n n^{(2q+α+1)/(2q+α+2)} inf_{β̃} sup_Θ E (⟪X, β̃⟫ - ⟪X, β⟫)² ≥ C > 0`. Proof: Gaussian
  errors and design, `k_n = ⌈n^{1/(2q+α+2)}⌉` perturbation directions, and Assouad (2.5) or
  Varshamov–Gilbert with Fano (2.3, 2.4).
- **Brownian covariates**: `λ_j = 4/((2j - 1)π)²` (8.2's check), `α = 1`, and the rate is
  `n^{-(2q+2)/(2q+3)}`.

*Needs:* 2.3–2.5, 8.1–8.3; Mathlib `MeasureTheory.Lp`, `iteratedDeriv`.

### Examples

- `H = ℝ²` with `X` uniform on `{±e₁, ±2e₂}` (each with probability `1/4`): `C = diag (½, 2)`,
  `λ = (2, ½)`, `φ = (e₂, e₁)`, and the best one-dimensional subspace is `span e₂` with residual
  `½ = λ 1`.

### Dependencies

Layers 2 and Foundations 8.2–8.5; Mathlib's covariance operators, Gaussian measures and
Hilbert bases; Tau Ceti's spectral theorem for compact operators and approximation numbers.

## Beyond this roadmap (a roadmap for a roadmap; do not implement)

The following material is recorded only to fix the boundary. Contributors should not attempt it
under this roadmap.

- **The sharp Dvoretzky–Kiefer–Wolfowitz inequality** `P(√n D_n > x) ≤ 2 e^{-2x²}` with
  Massart's constant: its proof is a long special-purpose argument; 4.6 proves the
  bounded-differences form.
- **Stone's asymptotic optimality of the cross-validated bandwidth**
  `∫ (f̂_{ĥ} - f)² / inf_h ∫ (f̂_h - f)² → 1` a.s.: it needs uniform-in-bandwidth bounds for a
  degenerate U-process; 5.7 proves the unbiasedness and the identity it rests on.
- **The white-noise model on path space** `dY = f dt + ε dW` and its equivalence with the sequence
  model: it needs the Wiener integral of the StochasticCalculus roadmap; Layer 6 states every
  result in the sequence model, which is its coordinate form.
- **The log-concave rate in dimension `d ≥ 2`**,
  `sup E sqHellinger(f̂_n, f₀) ≤ C_d n^{-2/(d+1)} log n`: it rests on bracketing-entropy bounds
  for log-concave densities in several dimensions (Kim–Samworth); 7.5 proves the lower bounds in
  every dimension and the upper bound for `d = 1`.
- **Silverman's equivalent kernel for smoothing splines**: an approximation, not a theorem in the
  form of the texts.
- **The Chernoff density** in terms of Airy functions (Groeneboom–Jongbloed, Thm 3.9): 7.4 uses
  only the existence, uniqueness and symmetry of the argmax.
- **Further nonparametric theory**: wavelet thresholding and Besov classes, adaptive estimation
  (Lepski's method, oracle inequalities beyond 6.4), nonparametric Bayes, Hájek–Šidák rank
  theory under alternatives beyond 4.3, permutation tests, and the bootstrap.
- **High-dimensional statistics**: sparse minimax rates, the Lasso and multiple testing belong
  to MathematicalStatisticsHighDimensional, which consumes Layers 1 and 2 and 6.4.

## Prior formalization

Layers 1–8 are formalized in part in `CKSD/Nonparametric/` of
[lean-CKSD](https://github.com/bjbraams/lean-CKSD), the Core Knowledge of Statistics and Data
Science project, where they are items 1–32, 39, 40, 45 and 46 of its file SYNOPSIS103.md. Many
headlines are proved there, among them the two-point, Fano and Assouad bounds, the Hamming packing,
the Gaussian divergences, the moments of linear rank statistics, the distribution-freeness of the
goodness-of-fit statistics, the soft-threshold bounds, the characterization of isotonic regression,
and the Grenander estimator as maximum likelihood estimator. Several targets here are more general
than the proved source results, which they enlarge rather than integrate: the pointwise Hölder
density lower bound is proved there for `0 < β ≤ 1` and measurable deterministic estimators (file
HolderDensityMinimax), while 5.9 asks for every `β > 0` and all randomized estimators; the `L¹`
consistency there is in expectation, in dimension one, for bounded compactly supported kernels (file
KernelDensityL1), while 5.3 asks for almost sure consistency for integrable kernels on `ℝ^d`.
Admitted there, and not discharged by the proved material: the asymptotic minimaxity of Pinsker's
estimator (file Models), universal Nadaraya–Watson consistency (file SmoothingRates), the isotonic
upper risk bound (file ShapeAndSelection), the Grenander cube-root limit, and the log-concave
projection and rate theorems. Its definitions are not canonized here: it has its own empirical
distribution function and total variation distance, where this roadmap uses Foundations 9.1 and
Mathlib's `tvDist`.

The map, which is not prescriptive, lists files of `CKSD/Nonparametric/`:

| Layer | lean-CKSD files | synopsis items |
|---|---|---|
| 1, 2 | LowerBounds/Testing, LowerBounds/Gaussian, Basic | 39, 40, 45, 46 |
| 3, 4 | Estimation (ranks, Kolmogorov–Smirnov), GoodnessOfFit | 1, 2, 3, 14–20 |
| 5 | Estimation (kernel density, representer), KernelDensityL1, HolderDensityMinimax, HolderRegressionMinimax, SmoothingRates | 4–8, 22–26 |
| 6 | Models, GaussianProjection | 9, 10, 12, 13 |
| 7 | ShapeAndSelection, Grenander, LogConcave | 11, 21, 27, 28 |
| 8 | EmpiricalCovariance (finite-dimensional leading component) | 29–32 |

Related libraries:
- [Statlib](https://github.com/stat-lib/statlib) develops divergences on Mathlib's kernel
  vocabulary: a squared Hellinger distance (with the halved normalization, so that its value is
  half of 1.1's) with its bound by half the total variation, the Bretagnolle–Huber inequality,
  the tensorization of the Kullback–Leibler divergence over finite products and powers, mutual
  information with a Fano-type bound on the binary Bayes risk, the binary testing identity, and
  a product bound on the total variation. Layers 1 and 2 follow the same route and may port
  these proofs.
- The open Mathlib pull request
  [#27579](https://github.com/leanprover-community/mathlib4/pull/27579) (risk of an estimator,
  DeGroot statistical information and total variation) develops the same decision-theoretic
  vocabulary as Mathlib's `Probability/Decision`; Layer 2 is stated against the merged part.

## References

The locators refer to these editions; page numbers are printed page numbers.

- L. Devroye, L. Györfi and G. Lugosi, *A Probabilistic Theory of Pattern Recognition*,
  Springer, 1996.
- L. Devroye and G. Lugosi, *Combinatorial Methods in Density Estimation*, Springer, 2001.
- J. Fan and I. Gijbels, *Local Polynomial Modelling and Its Applications*, Chapman and Hall,
  1996.
- P. J. Green and B. W. Silverman, *Nonparametric Regression and Generalized Linear Models*,
  Chapman and Hall, 1994.
- P. Groeneboom and G. Jongbloed, *Nonparametric Estimation under Shape Constraints*, Cambridge
  University Press, 2014.
- M. Hollander, D. A. Wolfe and E. Chicken, *Nonparametric Statistical Methods*, 3rd ed., Wiley,
  2014 (cited by equation number).
- T. Hsing and R. Eubank, *Theoretical Foundations of Functional Data Analysis, with an
  Introduction to Linear Operators*, Wiley, 2015.
- Yu. I. Ingster and I. A. Suslina, *Nonparametric Goodness-of-Fit Testing under Gaussian
  Models*, Springer, 2003.
- I. M. Johnstone, *Gaussian Estimation: Sequence and Wavelet Models*, manuscript, version of
  2017.
- T. Robertson, F. T. Wright and R. L. Dykstra, *Order Restricted Statistical Inference*, Wiley,
  1988.
- R. J. Samworth and R. D. Shah, *Modern Statistical Methods and Theory*, Cambridge University
  Press, 2026.
- A. B. Tsybakov, *Introduction to Nonparametric Estimation*, Springer, 2009.
- A. W. van der Vaart, *Asymptotic Statistics*, Cambridge University Press, 1998.
- G. Wahba, *Spline Models for Observational Data*, SIAM, 1990.
- M. J. Wainwright, *High-Dimensional Statistics: A Non-Asymptotic Viewpoint*, Cambridge
  University Press, 2019.
- M. P. Wand and M. C. Jones, *Kernel Smoothing*, Chapman and Hall, 1995.

Original sources cited without a locator:

- H. Chernoff and I. R. Savage, Asymptotic normality and efficiency of certain nonparametric test
  statistics, *Ann. Math. Statist.* 29 (1958), 972–994.
- J. Kim and D. Pollard, Cube root asymptotics, *Ann. Statist.* 18 (1990), 191–219.
- C. J. Stone, Consistent nonparametric regression, *Ann. Statist.* 5 (1977), 595–645.
