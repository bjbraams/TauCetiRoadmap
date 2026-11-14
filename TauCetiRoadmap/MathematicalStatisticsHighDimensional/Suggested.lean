module

public import Mathlib
public import TauCeti.Probability.Distributions.ChiSquared.Basic
public import TauCeti.Analysis.InnerProductSpace.UnitarilyInvariantSeminorm.KyFan

/-!
# High-dimensional statistics: target signatures

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states the headline theorems of Layers 1–8 against the pinned Mathlib and Tau
Ceti, each with `sorry`, together with the definitions their statements need.

The conventions of the README are used throughout: parameters live in `EuclideanSpace ℝ ι`, a
design `X : Matrix (Fin n) ι ℝ` acts by `Matrix.toEuclideanLin`, the lasso objective is
`‖y - Xβ‖²/(2n) + λ‖β‖₁`, sub-Gaussian noise means Mathlib's `HasSubgaussianMGF` with variance
proxy `σ²`, minimax risks are Mathlib's `minimaxRisk`, and the false discovery proportion is
`V / max(R, 1)`. Probabilistic lasso theorems are deterministic statements on an event together
with a bound for the probability of the event.

The restricted `ℓ¹` norm, the restricted isometry property and the Benjamini–Hochberg count are
owned by `MathematicalStatisticsFoundations` (9.3), and the soft-threshold map by
`MathematicalStatisticsNonparametric`; they appear here as local copies. The implementation
namespace of the README is `TauCeti`; the prototypes live in this roadmap's namespace.
-/

@[expose] public section

noncomputable section

open MeasureTheory ProbabilityTheory Filter Set Topology
open scoped ENNReal NNReal RealInnerProductSpace Matrix

namespace TauCetiRoadmap.MathematicalStatisticsHighDimensional

attribute [local instance] Classical.propDecidable

/-! ## Shared vocabulary (local copies) -/

section Vocabulary

variable {ι : Type*} [Fintype ι]

/-- The restricted `ℓ¹` norm `∑_{j ∈ S} |xⱼ|`. Local copy: owned by
`MathematicalStatisticsFoundations`, 9.3. On `Finset.univ` it is the `ℓ¹` norm. -/
def restrictedL1Norm (S : Finset ι) (x : EuclideanSpace ℝ ι) : ℝ :=
  ∑ j ∈ S, |x j|

/-- The restricted isometry property of order `s` and constant `δ`. Local copy: owned by
`MathematicalStatisticsFoundations`, 9.3. -/
def HasRIP {m : Type*} [Fintype m] (A : Matrix m ι ℝ) (s : ℕ) (δ : ℝ) : Prop :=
  ∀ x : EuclideanSpace ℝ ι, hammingNorm (WithLp.ofLp x) ≤ s →
    (1 - δ) * ‖x‖ ^ 2 ≤ ‖Matrix.toEuclideanLin A x‖ ^ 2 ∧
      ‖Matrix.toEuclideanLin A x‖ ^ 2 ≤ (1 + δ) * ‖x‖ ^ 2

/-- The best `s`-sparse `ℓ¹` error `σₛ(x)₁`. Local copy: owned by
`MathematicalStatisticsFoundations`, 9.3. -/
def bestSparseL1Error (s : ℕ) (x : EuclideanSpace ℝ ι) : ℝ :=
  ⨅ y : {y : EuclideanSpace ℝ ι // hammingNorm (WithLp.ofLp y) ≤ s},
    restrictedL1Norm Finset.univ (x - y.1)

/-- The soft-threshold map `η_λ(y) = sign(y)(|y| - λ)₊`. Local copy: owned by
`MathematicalStatisticsNonparametric`, 6.4. -/
def softThreshold (l y : ℝ) : ℝ :=
  Real.sign y * max (|y| - l) 0

/-- The `j`-th column of a design, as a vector of `EuclideanSpace ℝ (Fin n)`. -/
def designCol {n : ℕ} (X : Matrix (Fin n) ι ℝ) (j : ι) : EuclideanSpace ℝ (Fin n) :=
  WithLp.toLp 2 (fun i ↦ X i j)

end Vocabulary

/-! ## Layer 1: probabilistic and linear-algebra toolkit -/

section Layer1

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}

/-- **1.1** A centred Gaussian variable of variance `v` is sub-Gaussian with proxy `v`. -/
theorem hasSubgaussianMGF_gaussianReal {X : Ω → ℝ} {v : ℝ≥0}
    (hX : HasLaw X (gaussianReal 0 v) μ) : HasSubgaussianMGF X v μ := sorry

/-- **1.1** Maximal inequality for finitely many sub-Gaussian variables, without independence.
The exceedance is strict, so that the proxy-zero case (`Zⱼ = 0` a.e.) is covered. -/
theorem measure_max_abs_gt_le [IsProbabilityMeasure μ] {N : ℕ} [NeZero N] {Z : Fin N → Ω → ℝ}
    {c : ℝ≥0} (hZ : ∀ j, HasSubgaussianMGF (Z j) c μ) {t : ℝ} (ht : 0 ≤ t) :
    μ.real {ω | √(2 * c * (Real.log N + t)) <
      Finset.univ.sup' Finset.univ_nonempty (fun j ↦ |Z j ω|)} ≤ 2 * Real.exp (-t) := sorry

/-- **1.1** Expected maximum of finitely many sub-Gaussian variables. -/
theorem integral_max_le [IsProbabilityMeasure μ] {N : ℕ} [NeZero N] {Z : Fin N → Ω → ℝ}
    {c : ℝ≥0} (hZ : ∀ j, HasSubgaussianMGF (Z j) c μ) :
    ∫ ω, Finset.univ.sup' Finset.univ_nonempty (fun j ↦ Z j ω) ∂μ ≤
      √(2 * c * Real.log N) := sorry

/-- **1.1** A sub-Gaussian random vector with proxy `c`: every linear form `⟪u, x⟫` is
sub-Gaussian with proxy `c‖u‖²`. -/
def IsSubgaussianVector {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (μ : Measure Ω) (x : Ω → E) (c : ℝ≥0) : Prop :=
  ∀ u : E, HasSubgaussianMGF (fun ω ↦ ⟪u, x ω⟫) (c * ‖u‖₊ ^ 2) μ

/-- **1.2** The upper chi-squared tail. -/
theorem chiSquared_tail_upper (k : ℕ) {t : ℝ} (ht : 0 ≤ t) :
    (TauCeti.Probability.chiSquaredMeasure k).real
      {z | k + 2 * √(k * t) + 2 * t ≤ z} ≤ Real.exp (-t) := sorry

/-- **1.2** The lower chi-squared tail. The event is strict, so that `k = 0`
(`chiSquaredMeasure 0 = dirac 0`) is covered. -/
theorem chiSquared_tail_lower (k : ℕ) {t : ℝ} (ht : 0 ≤ t) :
    (TauCeti.Probability.chiSquaredMeasure k).real
      {z | z < k - 2 * √(k * t)} ≤ Real.exp (-t) := sorry

/-- **1.3** Entrywise concentration of a sample covariance with sub-Gaussian coordinates. The
exceedance is strict, so that the proxy-zero case is covered. -/
theorem measure_max_abs_sampleCovariance_sub_gt_le :
    ∃ c₀ c₁ c₂ : ℝ, 0 < c₀ ∧ 0 < c₁ ∧ 0 < c₂ ∧
      ∀ {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ] (n p : ℕ)
        (x : Fin n → Ω → EuclideanSpace ℝ (Fin p)) (Sig : Matrix (Fin p) (Fin p) ℝ) (σ : ℝ≥0)
        (δ : ℝ), iIndepFun x μ → (∀ i, Measurable (x i)) →
        (∀ i j, HasSubgaussianMGF (fun ω ↦ x i ω j) (σ ^ 2) μ) →
        (∀ i j k, ∫ ω, x i ω j * x i ω k ∂μ = Sig j k) →
        Real.log p < n → 0 < δ →
        μ.real {ω | ∃ j k, (σ : ℝ) ^ 2 * (c₀ * √(Real.log p / n) + δ) <
          |(n : ℝ)⁻¹ * ∑ i, x i ω j * x i ω k - Sig j k|} ≤
          c₁ * Real.exp (-c₂ * n * min δ (δ ^ 2)) := sorry

/-- **1.5** The sparse Varshamov–Gilbert packing (Giraud, Lemma 3.7). -/
theorem exists_sparse_packing {p D : ℕ} (hD : 1 ≤ D) (hDp : 5 * D < p) :
    ∃ C : Finset (Fin p → ℝ),
      (∀ ω ∈ C, (∀ j, ω j = 0 ∨ ω j = 1) ∧ hammingNorm ω = D) ∧
      (∀ ω ∈ C, ∀ ω' ∈ C, ω ≠ ω' → D < hammingDist ω ω') ∧
      (D : ℝ) / 2 * Real.log (p / (5 * D)) ≤ Real.log C.card := sorry

end Layer1

section Layer1Norms

open scoped Matrix.Norms.L2Operator

/-- **1.4** Entrywise domination of the operator norm by a nonnegative matrix. -/
theorem norm_le_norm_of_abs_le {m n : Type*} [Fintype m] [Fintype n] [DecidableEq n]
    {M B : Matrix m n ℝ} (h : ∀ i j, |M i j| ≤ B i j) : ‖M‖ ≤ ‖B‖ := sorry

/-- **1.4** The Schur test for a symmetric matrix: the operator norm is at most the largest
absolute row sum. -/
theorem norm_le_of_rowSum_le {n : Type*} [Fintype n] [DecidableEq n] {A : Matrix n n ℝ}
    (hA : A.IsSymm) {b : ℝ} (hb0 : 0 ≤ b) (hb : ∀ i, ∑ j, |A i j| ≤ b) : ‖A‖ ≤ b := sorry

/-- The nuclear norm of a `d₁ × d₂` real matrix: Tau Ceti's nuclear seminorm of its action. -/
def nuclearNorm {d₁ d₂ : ℕ} (Θ : Matrix (Fin d₁) (Fin d₂) ℝ) : ℝ :=
  TauCeti.UnitarilyInvariantSeminorm.nuclear ℝ (EuclideanSpace ℝ (Fin d₂))
    (EuclideanSpace ℝ (Fin d₁)) (Matrix.toEuclideanLin Θ)

/-- The Frobenius inner product `⟪A, B⟫_F = ∑ᵢⱼ Aᵢⱼ Bᵢⱼ`. -/
def frobInner {m n : Type*} [Fintype m] [Fintype n] (A B : Matrix m n ℝ) : ℝ :=
  ∑ i, ∑ j, A i j * B i j

/-- **1.4** Trace duality between the operator and nuclear norms. -/
theorem abs_frobInner_le_norm_mul_nuclearNorm {d₁ d₂ : ℕ} (A B : Matrix (Fin d₁) (Fin d₂) ℝ) :
    |frobInner A B| ≤ ‖A‖ * nuclearNorm B := sorry

/-- **1.4** Orthogonal additivity of the nuclear norm. -/
theorem nuclearNorm_add_of_orthogonal {d₁ d₂ : ℕ} {A B : Matrix (Fin d₁) (Fin d₂) ℝ}
    (h₁ : Aᵀ * B = 0) (h₂ : A * Bᵀ = 0) :
    nuclearNorm (A + B) = nuclearNorm A + nuclearNorm B := sorry

end Layer1Norms

/-! ## Layer 2: exact and stable sparse recovery -/

section Layer2

variable {n p : ℕ}

/-- **2.1** The restricted nullspace property with respect to `S`. -/
def HasRestrictedNullspace (X : Matrix (Fin n) (Fin p) ℝ) (S : Finset (Fin p)) : Prop :=
  ∀ δ : EuclideanSpace ℝ (Fin p), Matrix.toEuclideanLin X δ = 0 →
    restrictedL1Norm Sᶜ δ ≤ restrictedL1Norm S δ → δ = 0

/-- **2.1** Basis pursuit: `b` minimizes the `ℓ¹` norm subject to `Xb = y`. -/
def IsBasisPursuitSolution (X : Matrix (Fin n) (Fin p) ℝ) (y : EuclideanSpace ℝ (Fin n))
    (b : EuclideanSpace ℝ (Fin p)) : Prop :=
  IsMinOn (restrictedL1Norm Finset.univ) {b' | Matrix.toEuclideanLin X b' = y} b

/-- **2.1** Exact recovery of every vector supported in `S` by basis pursuit is the restricted
nullspace property (Wainwright, Thm 7.8). -/
theorem hasRestrictedNullspace_iff_basisPursuit (X : Matrix (Fin n) (Fin p) ℝ)
    (S : Finset (Fin p)) :
    HasRestrictedNullspace X S ↔
      ∀ β : EuclideanSpace ℝ (Fin p), (∀ j ∉ S, β j = 0) →
        ∀ b, IsBasisPursuitSolution X (Matrix.toEuclideanLin X β) b ↔ b = β := sorry

/-- **2.2** Restricted isometry of order `2s` with constant below `1/3` gives the restricted
nullspace property for every `S` with `|S| ≤ s` (Wainwright, Prop 7.11). -/
theorem hasRestrictedNullspace_of_rip (X : Matrix (Fin n) (Fin p) ℝ) {s : ℕ} {δ : ℝ}
    (hδ : δ < 1 / 3) (hX : HasRIP ((√(n : ℝ))⁻¹ • X) (2 * s) δ) (S : Finset (Fin p))
    (hS : S.card ≤ s) : HasRestrictedNullspace X S := sorry

/-- **2.3** Stable recovery under `δ₂ₛ < 4/√41` (Foucart–Rauhut, Thm 6.12): the constants depend
only on the restricted isometry constant. The sparsity is positive: at `s = 0` the restricted
isometry hypothesis is empty and `/ √0 = 0`. -/
theorem stable_recovery {δ : ℝ} (hδ : δ < 4 / √41) :
    ∃ C D : ℝ, 0 < C ∧ 0 < D ∧
      ∀ (n p s : ℕ) (A : Matrix (Fin n) (Fin p) ℝ), 0 < s → HasRIP A (2 * s) δ →
        ∀ (β : EuclideanSpace ℝ (Fin p)) (y : EuclideanSpace ℝ (Fin n)) (η : ℝ),
          ‖Matrix.toEuclideanLin A β - y‖ ≤ η →
          ∀ βs, IsMinOn (restrictedL1Norm Finset.univ)
              {b | ‖Matrix.toEuclideanLin A b - y‖ ≤ η} βs →
            restrictedL1Norm Finset.univ (βs - β) ≤
                C * bestSparseL1Error s β + D * √(s : ℝ) * η ∧
              ‖βs - β‖ ≤ C * bestSparseL1Error s β / √(s : ℝ) + D * η := sorry

/-- **2.4** The restricted isometry property of designs with independent sub-Gaussian entries
(Foucart–Rauhut, Thm 9.2). -/
theorem rip_of_subgaussian (K : ℝ≥0) :
    ∃ C c : ℝ, 0 < C ∧ 0 < c ∧
      ∀ {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ] (n p s : ℕ)
        (X : Ω → Matrix (Fin n) (Fin p) ℝ) (δ : ℝ),
        iIndepFun (fun ij : Fin n × Fin p ↦ fun ω ↦ X ω ij.1 ij.2) μ →
        (∀ i j, HasSubgaussianMGF (fun ω ↦ X ω i j) (K ^ 2) μ) →
        (∀ i j, ∫ ω, X ω i j ^ 2 ∂μ = 1) →
        0 < δ → δ < 1 → 1 ≤ s → s ≤ p → C / δ ^ 2 * s * Real.log (Real.exp 1 * p / s) ≤ n →
        1 - 2 * Real.exp (-c * δ ^ 2 * n) ≤
          μ.real {ω | HasRIP ((√(n : ℝ))⁻¹ • X ω) s δ} := sorry

end Layer2

/-! ## Layer 3: the lasso -/

section Layer3

variable {n : ℕ} {ι : Type*} [Fintype ι]

/-- **3.1** The lasso objective `‖y - Xβ‖²/(2n) + λ‖β‖₁`. -/
def lassoObjective (X : Matrix (Fin n) ι ℝ) (y : EuclideanSpace ℝ (Fin n)) (lam : ℝ)
    (β : EuclideanSpace ℝ ι) : ℝ :=
  ‖y - Matrix.toEuclideanLin X β‖ ^ 2 / (2 * n) + lam * restrictedL1Norm Finset.univ β

/-- **3.1** A lasso solution is any minimizer of the lasso objective. -/
def IsLassoSolution (X : Matrix (Fin n) ι ℝ) (y : EuclideanSpace ℝ (Fin n)) (lam : ℝ)
    (βh : EuclideanSpace ℝ ι) : Prop :=
  IsMinOn (lassoObjective X y lam) univ βh

/-- **3.1** Existence of a lasso solution. -/
theorem exists_isLassoSolution (hn : 0 < n) (X : Matrix (Fin n) ι ℝ)
    (y : EuclideanSpace ℝ (Fin n)) {lam : ℝ} (hlam : 0 < lam) :
    ∃ βh, IsLassoSolution X y lam βh := sorry

/-- **3.1** The optimality conditions of the lasso. -/
theorem isLassoSolution_iff (hn : 0 < n) (X : Matrix (Fin n) ι ℝ)
    (y : EuclideanSpace ℝ (Fin n)) {lam : ℝ} (hlam : 0 < lam) (βh : EuclideanSpace ℝ ι) :
    IsLassoSolution X y lam βh ↔
      ∀ j, (βh j ≠ 0 → ⟪designCol X j, y - Matrix.toEuclideanLin X βh⟫ / n = lam * Real.sign (βh j)) ∧
        (βh j = 0 → |⟪designCol X j, y - Matrix.toEuclideanLin X βh⟫ / n| ≤ lam) := sorry

/-- **3.1** Any two lasso solutions have the same fit and the same `ℓ¹` norm. -/
theorem IsLassoSolution.fit_eq (hn : 0 < n) {X : Matrix (Fin n) ι ℝ}
    {y : EuclideanSpace ℝ (Fin n)} {lam : ℝ} (hlam : 0 < lam) {βh βh' : EuclideanSpace ℝ ι}
    (h : IsLassoSolution X y lam βh) (h' : IsLassoSolution X y lam βh') :
    Matrix.toEuclideanLin X βh = Matrix.toEuclideanLin X βh' ∧
      restrictedL1Norm Finset.univ βh = restrictedL1Norm Finset.univ βh' := sorry

/-- **3.1** The variational inequality of a lasso solution. -/
theorem IsLassoSolution.variational (hn : 0 < n) {X : Matrix (Fin n) ι ℝ}
    {y : EuclideanSpace ℝ (Fin n)} {lam : ℝ} (hlam : 0 < lam) {βh : EuclideanSpace ℝ ι}
    (h : IsLassoSolution X y lam βh) (b : EuclideanSpace ℝ ι) :
    ‖Matrix.toEuclideanLin X (βh - b)‖ ^ 2 / n ≤
      ⟪y - Matrix.toEuclideanLin X b, Matrix.toEuclideanLin X (βh - b)⟫ / n +
        lam * (restrictedL1Norm Finset.univ b - restrictedL1Norm Finset.univ βh) := sorry

/-- The noise event `∀ j, 2|⟪X_j, ε⟫|/n ≤ λ`. -/
def LassoNoiseEvent (X : Matrix (Fin n) ι ℝ) (ε : EuclideanSpace ℝ (Fin n)) (lam : ℝ) : Prop :=
  ∀ j, 2 * |⟪designCol X j, ε⟫| / n ≤ lam

/-- **3.2** The slow rate: no sparsity or design condition. -/
theorem lasso_slow_rate (hn : 0 < n) {X : Matrix (Fin n) ι ℝ} {β : EuclideanSpace ℝ ι}
    {ε : EuclideanSpace ℝ (Fin n)} {lam : ℝ} (hlam : 0 < lam) (hε : LassoNoiseEvent X ε lam)
    {βh : EuclideanSpace ℝ ι} (h : IsLassoSolution X (Matrix.toEuclideanLin X β + ε) lam βh) :
    ‖Matrix.toEuclideanLin X (βh - β)‖ ^ 2 / n ≤
      3 * lam / 2 * restrictedL1Norm Finset.univ β - lam / 2 * restrictedL1Norm Finset.univ βh :=
  sorry

/-- **3.2** The cone condition. -/
theorem lasso_cone (hn : 0 < n) {X : Matrix (Fin n) ι ℝ} {S : Finset ι}
    {β : EuclideanSpace ℝ ι} (hβ : ∀ j ∉ S, β j = 0) {ε : EuclideanSpace ℝ (Fin n)} {lam : ℝ}
    (hlam : 0 < lam) (hε : LassoNoiseEvent X ε lam) {βh : EuclideanSpace ℝ ι}
    (h : IsLassoSolution X (Matrix.toEuclideanLin X β + ε) lam βh) :
    ‖Matrix.toEuclideanLin X (βh - β)‖ ^ 2 / n + lam / 2 * restrictedL1Norm Sᶜ (βh - β) ≤
      3 * lam / 2 * restrictedL1Norm S (βh - β) := sorry

/-- **3.2** The compatibility constant `φ(S, L)`, the infimum of `|S|‖Xδ‖²/(n‖δ_S‖₁²)` over the
nonzero vectors of the cone `‖δ_{Sᶜ}‖₁ ≤ L‖δ_S‖₁`. -/
def compatibilityConstant (X : Matrix (Fin n) ι ℝ) (S : Finset ι) (L : ℝ) : ℝ :=
  ⨅ δ : {δ : EuclideanSpace ℝ ι // δ ≠ 0 ∧ restrictedL1Norm Sᶜ δ ≤ L * restrictedL1Norm S δ},
    S.card * ‖Matrix.toEuclideanLin X δ.1‖ ^ 2 / (n * restrictedL1Norm S δ.1 ^ 2)

/-- **3.2** The restricted eigenvalue condition with constant `κ` on the cone `C_L(S)`. -/
def HasRestrictedEigenvalue (X : Matrix (Fin n) ι ℝ) (S : Finset ι) (L κ : ℝ) : Prop :=
  ∀ δ : EuclideanSpace ℝ ι, restrictedL1Norm Sᶜ δ ≤ L * restrictedL1Norm S δ →
    κ * ‖δ‖ ^ 2 ≤ ‖Matrix.toEuclideanLin X δ‖ ^ 2 / n

/-- **3.2** Prediction and `ℓ¹` rates under compatibility. -/
theorem lasso_compatibility (hn : 0 < n) {X : Matrix (Fin n) ι ℝ} {S : Finset ι}
    (hS : S.Nonempty) (hφ : 0 < compatibilityConstant X S 3) {β : EuclideanSpace ℝ ι}
    (hβ : ∀ j ∉ S, β j = 0) {ε : EuclideanSpace ℝ (Fin n)} {lam : ℝ} (hlam : 0 < lam)
    (hε : LassoNoiseEvent X ε lam) {βh : EuclideanSpace ℝ ι}
    (h : IsLassoSolution X (Matrix.toEuclideanLin X β + ε) lam βh) :
    ‖Matrix.toEuclideanLin X (βh - β)‖ ^ 2 / n ≤
        9 * lam ^ 2 * S.card / (4 * compatibilityConstant X S 3) ∧
      restrictedL1Norm Finset.univ (βh - β) ≤ 2 * lam * S.card / compatibilityConstant X S 3 :=
  sorry

/-- **3.2** The `ℓ²` rate under the restricted eigenvalue condition, and `φ(S, 3) ≥ κ`. -/
theorem lasso_restrictedEigenvalue (hn : 0 < n) {X : Matrix (Fin n) ι ℝ} {S : Finset ι}
    (hS : S.Nonempty) {κ : ℝ} (hκ : 0 < κ) (hRE : HasRestrictedEigenvalue X S 3 κ)
    {β : EuclideanSpace ℝ ι} (hβ : ∀ j ∉ S, β j = 0) {ε : EuclideanSpace ℝ (Fin n)} {lam : ℝ}
    (hlam : 0 < lam) (hε : LassoNoiseEvent X ε lam) {βh : EuclideanSpace ℝ ι}
    (h : IsLassoSolution X (Matrix.toEuclideanLin X β + ε) lam βh) :
    ‖βh - β‖ ≤ 3 * lam * √(S.card : ℝ) / (2 * κ) ∧ κ ≤ compatibilityConstant X S 3 := sorry

/-- **3.3** The probability of the noise event for sub-Gaussian noise. -/
theorem measure_lassoNoiseEvent_ge {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    [IsProbabilityMeasure μ] (hn : 0 < n) [Nonempty ι] (X : Matrix (Fin n) ι ℝ) {b : ℝ}
    (hX : ∀ j, ‖designCol X j‖ ^ 2 / n ≤ b) {ε : Ω → EuclideanSpace ℝ (Fin n)} {σ : ℝ≥0}
    (hind : iIndepFun (fun i ω ↦ ε ω i) μ) (hsub : ∀ i, HasSubgaussianMGF (fun ω ↦ ε ω i) (σ ^ 2) μ)
    {t : ℝ} (ht : 0 ≤ t) :
    1 - 2 * Real.exp (-t) ≤ μ.real {ω | LassoNoiseEvent X (ε ω)
      (2 * σ * √(2 * b * (Real.log (Fintype.card ι) + t) / n))} := sorry

/-- **3.4** Restricted eigenvalues from restricted isometry, by the block argument. -/
theorem hasRestrictedEigenvalue_of_rip {p : ℕ} (X : Matrix (Fin n) (Fin p) ℝ)
    {S : Finset (Fin p)} (hS : S.Nonempty)
    (hX : HasRIP ((√(n : ℝ))⁻¹ • X) (37 * S.card) (1 / 2)) :
    HasRestrictedEigenvalue X S 3 (((2 / 3) * (1 / √2 - √6 / 4)) ^ 2) := sorry

/-- **3.5** Restricted eigenvalues of sub-Gaussian designs, simultaneously for all small
supports. -/
theorem hasRestrictedEigenvalue_of_subgaussian (K : ℝ≥0) :
    ∃ C c : ℝ, 0 < C ∧ 0 < c ∧
      ∀ {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ] (n p s : ℕ)
        (X : Ω → Matrix (Fin n) (Fin p) ℝ),
        iIndepFun (fun ij : Fin n × Fin p ↦ fun ω ↦ X ω ij.1 ij.2) μ →
        (∀ i j, HasSubgaussianMGF (fun ω ↦ X ω i j) (K ^ 2) μ) →
        (∀ i j, ∫ ω, X ω i j ^ 2 ∂μ = 1) →
        1 ≤ s → s ≤ p → C * s * Real.log (Real.exp 1 * p / s) ≤ n →
        1 - 2 * Real.exp (-c * n) ≤
          μ.real {ω | ∀ S : Finset (Fin p), S.Nonempty → S.card ≤ s →
            HasRestrictedEigenvalue (X ω) S 3 (((2 / 3) * (1 / √2 - √6 / 4)) ^ 2)} := sorry

/-- **3.6** For an orthogonal design the lasso is soft thresholding of `z = Xᵀy/n`. -/
theorem isLassoSolution_iff_softThreshold (hn : 0 < n) {X : Matrix (Fin n) ι ℝ}
    (hX : (n : ℝ)⁻¹ • (Xᵀ * X) = 1) (y : EuclideanSpace ℝ (Fin n)) {lam : ℝ} (hlam : 0 < lam)
    (βh : EuclideanSpace ℝ ι) :
    IsLassoSolution X y lam βh ↔ ∀ j, βh j = softThreshold lam (⟪designCol X j, y⟫ / n) := sorry

/-- **3.6** Ridge regression for an orthogonal design. -/
theorem ridge_eq_of_orthogonal (hn : 0 < n) {X : Matrix (Fin n) ι ℝ}
    (hX : (n : ℝ)⁻¹ • (Xᵀ * X) = 1) (y : Fin n → ℝ) {lam : ℝ} (hlam : 0 ≤ lam) :
    (Xᵀ * X + lam • 1)⁻¹ *ᵥ (Xᵀ *ᵥ y) = (n / (n + lam)) • ((n : ℝ)⁻¹ • (Xᵀ *ᵥ y)) := sorry

/-- **3.7** Support recovery by the primal–dual witness (Wainwright, Thm 7.21). `G` is the Gram
matrix of the columns in `S`; its smallest eigenvalue is at least `c_min`. -/
theorem lasso_support_recovery {p : ℕ} (hn : 0 < n) (X : Matrix (Fin n) (Fin p) ℝ)
    (S : Finset (Fin p)) (hS : S.Nonempty) {β : EuclideanSpace ℝ (Fin p)}
    (hβ : ∀ j ∉ S, β j = 0) (ε : EuclideanSpace ℝ (Fin n)) {cmin α lam : ℝ} (hcmin : 0 < cmin)
    (hmin : ∀ v : S → ℝ, cmin * ∑ k, v k ^ 2 ≤
      (n : ℝ)⁻¹ * ∑ i, (∑ k : S, X i k * v k) ^ 2)
    (hα : 0 ≤ α) (hα1 : α < 1)
    (hinc : ∀ j ∉ S, ∑ k : S, |(((Xᵀ * X).submatrix (Subtype.val : S → Fin p) Subtype.val)⁻¹ *ᵥ
      (fun l : S ↦ ∑ i, X i l * X i j)) k| ≤ α)
    (Pr : EuclideanSpace ℝ (Fin n) →L[ℝ] EuclideanSpace ℝ (Fin n))
    (hPr : Pr = (LinearMap.range (Matrix.toEuclideanLin
      (X.submatrix id (Subtype.val : S → Fin p))))ᗮ.starProjection)
    (hlam : ∀ j ∉ S, 2 / (1 - α) * (|⟪designCol X j, Pr ε⟫| / n) ≤ lam) (hlam0 : 0 < lam) :
    let G : Matrix S S ℝ := (n : ℝ)⁻¹ • (Xᵀ * X).submatrix Subtype.val Subtype.val
    let B : ℝ := Finset.univ.sup' (Finset.univ_nonempty_iff.2 hS.coe_sort)
        (fun j : S ↦ |(G⁻¹ *ᵥ (fun l : S ↦ ⟪designCol X l, ε⟫ / n)) j| +
          lam * ∑ k, |G⁻¹ j k|)
    ∃! βh, IsLassoSolution X (Matrix.toEuclideanLin X β + ε) lam βh ∧
      (∀ j ∉ S, βh j = 0) ∧ (∀ j ∈ S, |βh j - β j| ≤ B) ∧
      (∀ j ∈ S, B < |β j| → Real.sign (βh j) = Real.sign (β j)) := sorry

/-- **3.8** The exact decomposition of the debiased estimator. -/
theorem debiased_decomposition {p : ℕ} (X : Matrix (Fin n) (Fin p) ℝ)
    (Θ : Matrix (Fin p) (Fin p) ℝ) (β βh : Fin p → ℝ) (ε : Fin n → ℝ) :
    let Sh : Matrix (Fin p) (Fin p) ℝ := (n : ℝ)⁻¹ • (Xᵀ * X)
    let βt := βh + (n : ℝ)⁻¹ • (Θ *ᵥ (Xᵀ *ᵥ (X *ᵥ β + ε - X *ᵥ βh)))
    √(n : ℝ) • (βt - β) =
      (√(n : ℝ))⁻¹ • (Θ *ᵥ (Xᵀ *ᵥ ε)) + √(n : ℝ) • ((1 - Θ * Sh) *ᵥ (βh - β)) := sorry

/-- **3.8** The conditional law of the main term of the debiased estimator given the design. -/
theorem condDistrib_debiased_main {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    [IsProbabilityMeasure μ] {p : ℕ} {X : Ω → Matrix (Fin n) (Fin p) ℝ}
    {ε : Ω → EuclideanSpace ℝ (Fin n)} (hX : Measurable X) (hε : Measurable ε)
    (hind : IndepFun X ε μ) {σ : ℝ}
    (hlaw : HasLaw ε ((stdGaussian (EuclideanSpace ℝ (Fin n))).map (fun z ↦ σ • z)) μ)
    {Θ : Matrix (Fin n) (Fin p) ℝ → Matrix (Fin p) (Fin p) ℝ} (hΘ : Measurable Θ) :
    condDistrib (fun ω ↦ WithLp.toLp 2
        ((√(n : ℝ))⁻¹ • (Θ (X ω) *ᵥ ((X ω)ᵀ *ᵥ WithLp.ofLp (ε ω))))) X μ =ᵐ[μ.map X]
      fun x ↦ multivariateGaussian 0
        (σ ^ 2 • (Θ x * ((n : ℝ)⁻¹ • (xᵀ * x)) * (Θ x)ᵀ)) := sorry

/-- **3.8** Coverage of the studentized debiased interval. In 3.8, `G k` is the normalized main
term `(Θ̂Xᵀε/√n)ⱼ/(σ√vⱼ)`, standard Gaussian by `condDistrib_debiased_main`, `R k` is the
normalized remainder, `σh k` the scale estimate and `v k = (Θ̂ShΘ̂ᵀ)ⱼⱼ`. -/
theorem tendsto_debiased_coverage {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    [IsProbabilityMeasure μ] {T G R σh v : ℕ → Ω → ℝ} {σ c α z : ℝ} (hσ : 0 < σ) (hc : 0 < c)
    (hα : α ∈ Ioo (0 : ℝ) 1) (hz : cdf (gaussianReal 0 1) z = 1 - α / 2)
    (hmeas : ∀ k, Measurable (G k) ∧ Measurable (R k) ∧ Measurable (σh k) ∧ Measurable (v k))
    (hT : ∀ k ω, T k ω = σ * √(v k ω) * G k ω + R k ω)
    (hG : ∀ k, HasLaw (G k) (gaussianReal 0 1) μ)
    (hR : TendstoInMeasure μ R atTop (fun _ ↦ 0))
    (hσh : TendstoInMeasure μ σh atTop (fun _ ↦ σ))
    (hv : Tendsto (fun k ↦ μ.real {ω | c ≤ v k ω}) atTop (𝓝 1)) :
    Tendsto (fun k ↦ μ.real {ω | |T k ω| ≤ z * σh k ω * √(v k ω)}) atTop (𝓝 (1 - α)) := sorry

end Layer3

/-! ## Layer 4: model selection in the Gaussian regression model -/

section Layer4

variable {n : ℕ}

/-- **4.1** The penalized criterion `‖Y - P_{S_m} Y‖ₙ² + pen(m)`. -/
def penalizedCriterion {M : Type*} (S : M → Submodule ℝ (EuclideanSpace ℝ (Fin n)))
    (pen : M → ℝ) (Y : EuclideanSpace ℝ (Fin n)) (m : M) : ℝ :=
  ‖Y - (S m).starProjection Y‖ ^ 2 / n + pen m

/-- **4.1** A measurable selector of a minimizer of the penalized criterion exists when the
penalty dominates `κσ²(d_m + log(1/π_m))/n`. -/
theorem exists_measurable_penalizedSelector (hn : 0 < n) {M : Type*} [Countable M] [Nonempty M]
    [MeasurableSpace M] [MeasurableSingletonClass M] (S : M → Submodule ℝ (EuclideanSpace ℝ (Fin n)))
    (π pen : M → ℝ) {κ σ : ℝ} (hκ : 0 < κ) (hσ : 0 < σ) (hπ : ∀ m, 0 < π m) (hsum : Summable π)
    (hsum1 : ∑' m, π m ≤ 1)
    (hpen : ∀ m, κ * σ ^ 2 * (Module.finrank ℝ (S m) + Real.log (1 / π m)) / n ≤ pen m) :
    ∃ mh : EuclideanSpace ℝ (Fin n) → M, Measurable mh ∧
      ∀ Y m, penalizedCriterion S pen Y (mh Y) ≤ penalizedCriterion S pen Y m := sorry

/-- **4.1** The oracle inequality for penalized model selection (Giraud, Thm 2.2). -/
theorem penalized_model_selection :
    ∃ κ₀ : ℝ, 0 < κ₀ ∧ ∀ κ > κ₀, ∃ C : ℝ, 0 < C ∧
      ∀ (n : ℕ), 0 < n → ∀ {M : Type} [Countable M] [MeasurableSpace M]
        [MeasurableSingletonClass M] (S : M → Submodule ℝ (EuclideanSpace ℝ (Fin n)))
        (π pen : M → ℝ) (σ : ℝ) (f : EuclideanSpace ℝ (Fin n))
        (mh : EuclideanSpace ℝ (Fin n) → M),
        0 < σ → (∀ m, 0 < π m) → Summable π → ∑' m, π m ≤ 1 →
        (∀ m, κ * σ ^ 2 * (Module.finrank ℝ (S m) + Real.log (1 / π m)) / n ≤ pen m) →
        Measurable mh → (∀ Y m, penalizedCriterion S pen Y (mh Y) ≤ penalizedCriterion S pen Y m) →
        Integrable (fun ξ ↦ ‖(S (mh (f + σ • ξ))).starProjection (f + σ • ξ) - f‖ ^ 2)
            (stdGaussian (EuclideanSpace ℝ (Fin n))) ∧
          ∫ ξ, ‖(S (mh (f + σ • ξ))).starProjection (f + σ • ξ) - f‖ ^ 2 / n
              ∂(stdGaussian (EuclideanSpace ℝ (Fin n))) ≤
            C * ((⨅ m, (‖f - (S m).starProjection f‖ ^ 2 / n + pen m)) + σ ^ 2 / n) := sorry

/-- The Gaussian log-likelihood of the mean `g` at the observation `Y`, with known `σ²`. -/
def gaussLogLik (σ : ℝ) (g Y : EuclideanSpace ℝ (Fin n)) : ℝ :=
  -(n / 2 : ℝ) * Real.log (2 * Real.pi * σ ^ 2) - ‖Y - g‖ ^ 2 / (2 * σ ^ 2)

/-- **4.2** The optimism identity behind Akaike's criterion: `Y = f + σξ`, `Y' = f + σξ'` with
`ξ, ξ'` independent standard Gaussian. -/
theorem aic_optimism (S : Submodule ℝ (EuclideanSpace ℝ (Fin n))) (f : EuclideanSpace ℝ (Fin n))
    {σ : ℝ} (hσ : 0 < σ) :
    ∫ q, (gaussLogLik σ (S.starProjection (f + σ • q.1)) (f + σ • q.1) -
        gaussLogLik σ (S.starProjection (f + σ • q.1)) (f + σ • q.2))
      ∂((stdGaussian (EuclideanSpace ℝ (Fin n))).prod (stdGaussian (EuclideanSpace ℝ (Fin n)))) =
      Module.finrank ℝ S := sorry

/-- The smallest index minimizing `c`. -/
def smallestArgmin {J : ℕ} [NeZero J] (c : Fin J → ℝ) : Fin J :=
  (Finset.univ.filter (fun j ↦ ∀ i, c j ≤ c i)).min' (by
    obtain ⟨j, -, hj⟩ := Finset.univ.exists_min_image c Finset.univ_nonempty
    exact ⟨j, Finset.mem_filter.2 ⟨Finset.mem_univ _, fun i ↦ hj i (Finset.mem_univ _)⟩⟩)

/-- **4.2** The Akaike selector over a finite family of models. -/
def aicSelector {J : ℕ} [NeZero J] (S : Fin J → Submodule ℝ (EuclideanSpace ℝ (Fin n))) (σ : ℝ)
    (Y : EuclideanSpace ℝ (Fin n)) : Fin J :=
  smallestArgmin (fun j ↦ ‖Y - (S j).starProjection Y‖ ^ 2 / σ ^ 2 + 2 * Module.finrank ℝ (S j))

/-- **4.2** The Schwarz (BIC) selector over a finite family of models. -/
def bicSelector {J : ℕ} [NeZero J] (S : Fin J → Submodule ℝ (EuclideanSpace ℝ (Fin n))) (σ : ℝ)
    (Y : EuclideanSpace ℝ (Fin n)) : Fin J :=
  smallestArgmin (fun j ↦ ‖Y - (S j).starProjection Y‖ ^ 2 / σ ^ 2 +
    Module.finrank ℝ (S j) * Real.log n)

/-- **4.2** Akaike's selector overfits with probability bounded below. -/
theorem aic_overfit {J : ℕ} [NeZero J] (k : Fin J → ℕ) (hk : StrictMono k)
    (S : (n : ℕ) → Fin J → Submodule ℝ (EuclideanSpace ℝ (Fin n))) (hS : ∀ n, Monotone (S n))
    (hdim : ∀ᶠ n in atTop, ∀ j, Module.finrank ℝ (S n j) = k j)
    (f : (n : ℕ) → EuclideanSpace ℝ (Fin n)) (j₀ j₁ : Fin J) (hj : (j₁ : ℕ) = j₀ + 1)
    (hf : ∀ n, f n ∈ S n j₀)
    (hsep : ∀ j < j₀, Tendsto (fun n ↦ ‖f n - (S n j).starProjection (f n)‖ ^ 2 / Real.log n)
      atTop atTop) {σ : ℝ} (hσ : 0 < σ) :
    (TauCeti.Probability.chiSquaredMeasure (k j₁ - k j₀ : ℕ)).real
        {x | 2 * ((k j₁ - k j₀ : ℕ) : ℝ) < x} ≤
      liminf (fun n ↦ (stdGaussian (EuclideanSpace ℝ (Fin n))).real
        {ξ | j₀ < aicSelector (S n) σ (f n + σ • ξ)}) atTop := sorry

/-- **4.2** The Schwarz selector is consistent. -/
theorem bic_consistent {J : ℕ} [NeZero J] (k : Fin J → ℕ) (hk : StrictMono k)
    (S : (n : ℕ) → Fin J → Submodule ℝ (EuclideanSpace ℝ (Fin n))) (hS : ∀ n, Monotone (S n))
    (hdim : ∀ᶠ n in atTop, ∀ j, Module.finrank ℝ (S n j) = k j)
    (f : (n : ℕ) → EuclideanSpace ℝ (Fin n)) (j₀ : Fin J) (hf : ∀ n, f n ∈ S n j₀)
    (hsep : ∀ j < j₀, Tendsto (fun n ↦ ‖f n - (S n j).starProjection (f n)‖ ^ 2 / Real.log n)
      atTop atTop) {σ : ℝ} (hσ : 0 < σ) :
    Tendsto (fun n ↦ (stdGaussian (EuclideanSpace ℝ (Fin n))).real
      {ξ | bicSelector (S n) σ (f n + σ • ξ) = j₀}) atTop (𝓝 1) := sorry

/-- The span of the columns of `X` indexed by `m`. -/
def columnSpan {p : ℕ} (X : Matrix (Fin n) (Fin p) ℝ) (m : Finset (Fin p)) :
    Submodule ℝ (EuclideanSpace ℝ (Fin n)) :=
  Submodule.span ℝ (designCol X '' (m : Set (Fin p)))

/-- The model weights `π_m = 2^{-|m|-1} C(p, |m|)⁻¹` over subsets of columns. -/
def subsetWeight (p : ℕ) (m : Finset (Fin p)) : ℝ :=
  (2 : ℝ)⁻¹ ^ (m.card + 1) / (p.choose m.card)

/-- **4.3** The upper bound for sparse regression by penalized selection over column subsets. -/
theorem sparse_regression_upper :
    ∃ κ₀ : ℝ, 0 < κ₀ ∧ ∀ κ > κ₀, ∃ C : ℝ, 0 < C ∧
      ∀ (n p D : ℕ) (X : Matrix (Fin n) (Fin p) ℝ) (σ : ℝ)
        (mh : EuclideanSpace ℝ (Fin n) → Finset (Fin p)), 0 < n → 0 < σ → 1 ≤ D → D ≤ p →
        Measurable mh →
        (∀ Y m, penalizedCriterion (columnSpan X)
            (fun m ↦ κ * σ ^ 2 * (Module.finrank ℝ (columnSpan X m) +
              Real.log (1 / subsetWeight p m)) / n) Y (mh Y) ≤
          penalizedCriterion (columnSpan X)
            (fun m ↦ κ * σ ^ 2 * (Module.finrank ℝ (columnSpan X m) +
              Real.log (1 / subsetWeight p m)) / n) Y m) →
        ∀ β : EuclideanSpace ℝ (Fin p), hammingNorm (WithLp.ofLp β) = D →
          ∫ ξ, ‖(columnSpan X (mh (Matrix.toEuclideanLin X β + σ • ξ))).starProjection
              (Matrix.toEuclideanLin X β + σ • ξ) - Matrix.toEuclideanLin X β‖ ^ 2
            ∂(stdGaussian (EuclideanSpace ℝ (Fin n))) ≤
            C * σ ^ 2 * D * Real.log (Real.exp 1 * p / D) := sorry

end Layer4

/-! ## Layer 5: sparse minimax rates -/

section Layer5

/-- **5.1** The risk of soft thresholding at `λ` for one standard Gaussian observation of mean
`μ`. Local copy: owned by `MathematicalStatisticsNonparametric`, 6.4. -/
def softThresholdRisk (l μ : ℝ) : ℝ :=
  ∫ z, (softThreshold l (μ + z) - μ) ^ 2 ∂(gaussianReal 0 1)

/-- The Gaussian location experiment `θ ↦ N(θ, σ²I)` on a Euclidean space. -/
def gaussianLocationKernel (E : Type*) [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E] (σ : ℝ) : Kernel E E :=
  (Kernel.deterministic id measurable_id ×ₖ Kernel.const E (stdGaussian E)).map
    (fun q ↦ q.1 + σ • q.2)

/-- Coordinatewise soft thresholding of a vector. -/
def softThresholdVec {p : ℕ} (l : ℝ) (y : EuclideanSpace ℝ (Fin p)) : EuclideanSpace ℝ (Fin p) :=
  WithLp.toLp 2 (fun j ↦ softThreshold l (y j))

/-- The vectors with at most `s` nonzero coordinates. -/
def sparseVectors (p s : ℕ) : Set (EuclideanSpace ℝ (Fin p)) :=
  {θ | hammingNorm (WithLp.ofLp θ) ≤ s}

/-- **5.1** The risk of soft thresholding at `σ√(2 log(p/s))` over `s`-sparse vectors. -/
theorem softThreshold_sparse_risk_le {p s : ℕ} (hs : 1 ≤ s) (hsp : 2 * s ≤ p) {σ : ℝ}
    (hσ : 0 < σ) {θ : EuclideanSpace ℝ (Fin p)} (hθ : θ ∈ sparseVectors p s) :
    ∫ y, ‖softThresholdVec (σ * √(2 * Real.log (p / s))) y - θ‖ ^ 2
        ∂(gaussianLocationKernel (EuclideanSpace ℝ (Fin p)) σ θ) ≤
      2 * σ ^ 2 * s * (1 + Real.log (p / s)) := sorry

/-- **5.1** The risk of soft thresholding at the universal threshold `σ√(2 log p)`. -/
theorem softThreshold_universal_risk_le {p s : ℕ} (hp : 1 ≤ p) {σ : ℝ} (hσ : 0 < σ)
    {θ : EuclideanSpace ℝ (Fin p)} (hθ : θ ∈ sparseVectors p s) :
    ∫ y, ‖softThresholdVec (σ * √(2 * Real.log p)) y - θ‖ ^ 2
        ∂(gaussianLocationKernel (EuclideanSpace ℝ (Fin p)) σ θ) ≤
      (2 * Real.log p + 1) * (s + 1) * σ ^ 2 := sorry

/-- **5.2** The minimax lower bound for sparse regression over `V_D(X)`, with a universal
constant (Giraud, Thm 3.5). -/
theorem sparse_regression_lower :
    ∃ c : ℝ, 0 < c ∧
      ∀ (n p D Dmax : ℕ) (X : Matrix (Fin n) (Fin p) ℝ) (clo chi σ : ℝ), 0 < clo → 0 < σ →
        (∀ β : EuclideanSpace ℝ (Fin p), hammingNorm (WithLp.ofLp β) ≤ 2 * Dmax →
          clo * ‖β‖ ≤ ‖Matrix.toEuclideanLin X β‖ ∧ ‖Matrix.toEuclideanLin X β‖ ≤ chi * ‖β‖) →
        5 * Dmax ≤ p → 1 ≤ D → D ≤ Dmax →
        ENNReal.ofReal (c * (clo / chi) ^ 2 * σ ^ 2 * D * Real.log (p / (5 * D))) ≤
          minimaxRisk
            (fun (f : {f : EuclideanSpace ℝ (Fin n) // ∃ β : EuclideanSpace ℝ (Fin p),
                hammingNorm (WithLp.ofLp β) = D ∧ f = Matrix.toEuclideanLin X β})
              (a : EuclideanSpace ℝ (Fin n)) ↦ ENNReal.ofReal (‖a - f.1‖ ^ 2))
            ((gaussianLocationKernel (EuclideanSpace ℝ (Fin n)) σ).comap Subtype.val
              measurable_subtype_coe) := sorry

/-- **5.3** The minimax rate `σ² s log(p/s)` over `s`-sparse vectors in the Gaussian sequence
model (Johnstone, Prop 8.20). -/
theorem sparse_minimax_rate :
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧
      ∀ (p s : ℕ) (σ : ℝ), 0 < σ → 1 ≤ s → 2 * s ≤ p →
        ENNReal.ofReal (c * σ ^ 2 * s * Real.log (p / s)) ≤
            minimaxRisk (fun (θ : sparseVectors p s) (a : EuclideanSpace ℝ (Fin p)) ↦
                ENNReal.ofReal (‖a - θ.1‖ ^ 2))
              ((gaussianLocationKernel (EuclideanSpace ℝ (Fin p)) σ).comap Subtype.val
                measurable_subtype_coe) ∧
          minimaxRisk (fun (θ : sparseVectors p s) (a : EuclideanSpace ℝ (Fin p)) ↦
                ENNReal.ofReal (‖a - θ.1‖ ^ 2))
              ((gaussianLocationKernel (EuclideanSpace ℝ (Fin p)) σ).comap Subtype.val
                measurable_subtype_coe) ≤
            ENNReal.ofReal (C * σ ^ 2 * s * Real.log (p / s)) := sorry

end Layer5

/-! ## Layer 6: multiple testing -/

section Layer6

variable {m : ℕ} {Ω : Type*} [MeasurableSpace Ω]

/-- **6.1** The false discovery proportion `|R ∩ I₀| / max(|R|, 1)`. -/
def falseDiscoveryProportion (I₀ R : Finset (Fin m)) : ℝ :=
  ((R ∩ I₀).card : ℝ) / max (R.card : ℝ) 1

/-- **6.1** A valid (super-uniform) p-value. -/
def IsValidPValue (μ : Measure Ω) (q : Ω → ℝ) : Prop :=
  ∀ t ∈ Icc (0 : ℝ) 1, μ.real {ω | q ω ≤ t} ≤ t

/-- **6.1** The step-up count with thresholds `αβ(k)/m`: the largest `k ≤ m` with at least `k`
p-values at most `αβ(k)/m`. -/
def stepUpCount (β : ℕ → ℝ) (α : ℝ) (x : Fin m → ℝ) : ℕ :=
  ((Finset.range (m + 1)).filter
    (fun k ↦ k ≤ (Finset.univ.filter (fun i ↦ x i ≤ α * β k / m)).card)).sup id

/-- **6.1** The rejection set of the step-up procedure. -/
def stepUpRejections (β : ℕ → ℝ) (α : ℝ) (x : Fin m → ℝ) : Finset (Fin m) :=
  if stepUpCount β α x = 0 then ∅
  else Finset.univ.filter (fun i ↦ x i ≤ α * β (stepUpCount β α x) / m)

/-- The Benjamini–Hochberg count: the largest `k ≤ m` with at least `k` p-values at most
`kα/m`. Local copy: owned by `MathematicalStatisticsFoundations`, 9.3. -/
def benjaminiHochbergCount (α : ℝ) (x : Fin m → ℝ) : ℕ :=
  ((Finset.range (m + 1)).filter
    (fun k : ℕ ↦ k ≤ (Finset.univ.filter (fun i ↦ x i ≤ (k : ℝ) * α / m)).card)).sup id

/-- **6.1** The step-up count with `β(k) = k` is the Benjamini–Hochberg count. -/
theorem stepUpCount_id_eq_bhCount (α : ℝ) (x : Fin m → ℝ) :
    stepUpCount (fun k ↦ (k : ℝ)) α x = benjaminiHochbergCount α x := sorry

/-- An increasing set of p-value vectors. -/
def IsIncreasingSet (D : Set (Fin m → ℝ)) : Prop :=
  ∀ x y, x ∈ D → x ≤ y → y ∈ D

/-- **6.1** Weak positive regression dependence on the null coordinates. -/
def IsWPRD (μ : Measure Ω) (p : Ω → Fin m → ℝ) (I₀ : Finset (Fin m)) : Prop :=
  ∀ i ∈ I₀, ∀ D : Set (Fin m → ℝ), MeasurableSet D → IsIncreasingSet D →
    MonotoneOn (fun u ↦ μ.real ({ω | p ω ∈ D} ∩ {ω | p ω i ≤ u}) / μ.real {ω | p ω i ≤ u})
      {u | 0 < μ.real {ω | p ω i ≤ u}}

/-- **6.1** Positive regression dependence on the subset of null coordinates (Dickhaus,
Def 5.1): a version of the conditional law of `p` given `pᵢ` is monotone on increasing sets. -/
def IsPRDS (μ : Measure Ω) [IsFiniteMeasure μ] (p : Ω → Fin m → ℝ) (I₀ : Finset (Fin m)) :
    Prop :=
  ∀ i ∈ I₀, ∃ κ : Kernel ℝ (Fin m → ℝ),
    condDistrib p (fun ω ↦ p ω i) μ =ᵐ[μ.map (fun ω ↦ p ω i)] κ ∧
      ∀ D : Set (Fin m → ℝ), MeasurableSet D → IsIncreasingSet D → Monotone (fun t ↦ κ t D)

/-- **6.1** Independence of each null p-value from the others gives PRDS. -/
theorem isPRDS_of_indepFun {μ : Measure Ω} [IsProbabilityMeasure μ] {p : Ω → Fin m → ℝ}
    (hp : Measurable p) {I₀ : Finset (Fin m)}
    (hind : ∀ i ∈ I₀, IndepFun (fun ω ↦ p ω i) (fun ω (j : {j // j ≠ i}) ↦ p ω j) μ) :
    IsPRDS μ p I₀ := sorry

/-- **6.1** PRDS gives weak positive regression dependence. -/
theorem isWPRD_of_isPRDS {μ : Measure Ω} [IsProbabilityMeasure μ] {p : Ω → Fin m → ℝ}
    (hp : Measurable p) {I₀ : Finset (Fin m)} (h : IsPRDS μ p I₀) : IsWPRD μ p I₀ := sorry

/-- **6.2** The Benjamini–Hochberg procedure controls the false discovery rate under weak
positive regression dependence (Giraud, Thm 10.5; Dickhaus, Thm 5.3). -/
theorem bh_fdr_le {μ : Measure Ω} [IsProbabilityMeasure μ] {p : Ω → Fin m → ℝ}
    (hp : Measurable p) {I₀ : Finset (Fin m)} {α : ℝ} (hα : α ∈ Ioo (0 : ℝ) 1)
    (hvalid : ∀ i ∈ I₀, IsValidPValue μ (fun ω ↦ p ω i)) (hW : IsWPRD μ p I₀) :
    ∫ ω, falseDiscoveryProportion I₀ (stepUpRejections (fun k ↦ (k : ℝ)) α (p ω)) ∂μ ≤
      α * I₀.card / m := sorry

/-- **6.2** Exactness under independent uniform null p-values. -/
theorem bh_fdr_eq {μ : Measure Ω} [IsProbabilityMeasure μ] {p : Ω → Fin m → ℝ}
    (hp : Measurable p) {I₀ : Finset (Fin m)} {α : ℝ} (hα : α ∈ Ioo (0 : ℝ) 1)
    (hunif : ∀ i ∈ I₀, ∀ t ∈ Icc (0 : ℝ) 1, μ.real {ω | p ω i ≤ t} = t)
    (hind : ∀ i ∈ I₀, IndepFun (fun ω ↦ p ω i) (fun ω (j : {j // j ≠ i}) ↦ p ω j) μ) :
    ∫ ω, falseDiscoveryProportion I₀ (stepUpRejections (fun k ↦ (k : ℝ)) α (p ω)) ∂μ =
      α * I₀.card / m := sorry

/-- **6.3** The general step-up bound under arbitrary dependence (Giraud, Thm 10.2). -/
theorem stepUp_fdr_le {μ : Measure Ω} [IsProbabilityMeasure μ] {p : Ω → Fin m → ℝ}
    (hp : Measurable p) {I₀ : Finset (Fin m)} {α : ℝ} (hα : 0 < α) {β : ℕ → ℝ}
    (hβ : Monotone β) (hβ0 : ∀ k, 0 ≤ β k)
    (hvalid : ∀ i ∈ I₀, IsValidPValue μ (fun ω ↦ p ω i)) :
    ∫ ω, falseDiscoveryProportion I₀ (stepUpRejections β α (p ω)) ∂μ ≤
      α * I₀.card / m *
        (∑ j ∈ Finset.Ico 1 m, β j / (j * (j + 1)) + β m / m) := sorry

/-- **6.3** The Benjamini–Yekutieli procedure controls the false discovery rate for every
joint law of valid null p-values (Dickhaus, Thm 5.5). -/
theorem by_fdr_le {μ : Measure Ω} [IsProbabilityMeasure μ] {p : Ω → Fin m → ℝ}
    (hp : Measurable p) {I₀ : Finset (Fin m)} {α : ℝ} (hα : 0 < α)
    (hvalid : ∀ i ∈ I₀, IsValidPValue μ (fun ω ↦ p ω i)) :
    ∫ ω, falseDiscoveryProportion I₀
        (stepUpRejections (fun k ↦ k / ∑ j ∈ Finset.Icc 1 m, (j : ℝ)⁻¹) α (p ω)) ∂μ ≤
      α * I₀.card / m := sorry

end Layer6

/-! ## Layer 7: low-rank and structured matrices -/

section Layer7

open scoped Matrix.Norms.L2Operator

variable {n d₁ d₂ : ℕ}

/-- The squared Frobenius norm `∑ᵢⱼ Aᵢⱼ²`. -/
def frobNormSq {a b : Type*} [Fintype a] [Fintype b] (A : Matrix a b ℝ) : ℝ :=
  ∑ i, ∑ j, A i j ^ 2

/-- The trace-regression observation operator `Θ ↦ (⟪Xᵢ, Θ⟫_F)ᵢ`. -/
def traceObs (Xs : Fin n → Matrix (Fin d₁) (Fin d₂) ℝ) (Θ : Matrix (Fin d₁) (Fin d₂) ℝ) :
    EuclideanSpace ℝ (Fin n) :=
  WithLp.toLp 2 (fun i ↦ frobInner (Xs i) Θ)

/-- The nuclear-norm penalized least-squares objective of trace regression. -/
def traceObjective (Xs : Fin n → Matrix (Fin d₁) (Fin d₂) ℝ) (y : EuclideanSpace ℝ (Fin n))
    (lam : ℝ) (Θ : Matrix (Fin d₁) (Fin d₂) ℝ) : ℝ :=
  ‖y - traceObs Xs Θ‖ ^ 2 / (2 * n) + lam * nuclearNorm Θ

/-- The component `Δ'' = P_{U⊥} Δ P_{V⊥}` of `Δ` relative to `Θ*`, with `U` the column space and
`V` the row space of `Θ*`. -/
def lowRankCompl (T D : Matrix (Fin d₁) (Fin d₂) ℝ) :
    EuclideanSpace ℝ (Fin d₂) →ₗ[ℝ] EuclideanSpace ℝ (Fin d₁) :=
  ((LinearMap.range (Matrix.toEuclideanLin T))ᗮ.starProjection).toLinearMap ∘ₗ
    Matrix.toEuclideanLin D ∘ₗ
      ((LinearMap.ker (Matrix.toEuclideanLin T)).starProjection).toLinearMap

/-- The nuclear cone `C(Θ*) = {Δ | nuclear(Δ'') ≤ 3 nuclear(Δ')}`. -/
def InNuclearCone (T D : Matrix (Fin d₁) (Fin d₂) ℝ) : Prop :=
  TauCeti.UnitarilyInvariantSeminorm.nuclear ℝ _ _ (lowRankCompl T D) ≤
    3 * TauCeti.UnitarilyInvariantSeminorm.nuclear ℝ _ _
      (Matrix.toEuclideanLin D - lowRankCompl T D)

/-- **7.1** The deterministic theorem for nuclear-norm trace regression. -/
theorem nuclear_trace_regression_det (hn : 0 < n) (Xs : Fin n → Matrix (Fin d₁) (Fin d₂) ℝ)
    (Θs : Matrix (Fin d₁) (Fin d₂) ℝ) {r : ℕ} (hr : Θs.rank ≤ r) (w : EuclideanSpace ℝ (Fin n))
    {lam κ : ℝ} (hlam : 0 < lam) (hκ : 0 < κ)
    (hG : 2 * ‖(n : ℝ)⁻¹ • ∑ i, w i • Xs i‖ ≤ lam)
    (hrsc : ∀ D, InNuclearCone Θs D → κ * frobNormSq D ≤ ‖traceObs Xs D‖ ^ 2 / n)
    {Θh : Matrix (Fin d₁) (Fin d₂) ℝ} (hΘh : IsMinOn (traceObjective Xs (traceObs Xs Θs + w) lam)
      univ Θh) :
    InNuclearCone Θs (Θh - Θs) ∧ √(frobNormSq (Θh - Θs)) ≤ 3 * lam * √(2 * r) / (2 * κ) := sorry

/-- **7.1** Nuclear-norm trace regression for the Gaussian ensemble (Wainwright, Cor 10.10, with
universal constants). -/
theorem nuclear_trace_regression_gaussian :
    ∃ c₀ c C c₁ c₂ : ℝ, 0 < c₀ ∧ 0 < c ∧ 0 < C ∧ 0 < c₁ ∧ 0 < c₂ ∧
      ∀ {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ] (n d₁ d₂ r : ℕ)
        (Xs : Ω → Fin n → Matrix (Fin d₁) (Fin d₂) ℝ) (w : Ω → EuclideanSpace ℝ (Fin n))
        (Θs : Matrix (Fin d₁) (Fin d₂) ℝ) (σ δ : ℝ),
        iIndepFun (fun ijk : Fin n × Fin d₁ × Fin d₂ ↦ fun ω ↦ Xs ω ijk.1 ijk.2.1 ijk.2.2) μ →
        (∀ i j k, HasLaw (fun ω ↦ Xs ω i j k) (gaussianReal 0 1) μ) →
        iIndepFun (fun i ω ↦ w ω i) μ →
        (∀ i, HasLaw (fun ω ↦ w ω i) (gaussianReal 0 (σ ^ 2).toNNReal) μ) →
        IndepFun Xs w μ → 0 < σ → Θs.rank ≤ r → c * r * (d₁ + d₂) < n → 0 < δ → δ ≤ 1 →
        μ {ω | ¬ ∀ Θh, IsMinOn (traceObjective (Xs ω) (traceObs (Xs ω) Θs + w ω)
            (c₀ * σ * (√((d₁ + d₂ : ℝ) / n) + δ))) univ Θh →
              frobNormSq (Θh - Θs) ≤ C * σ ^ 2 * (r * (d₁ + d₂) / n + r * δ ^ 2)} ≤
          ENNReal.ofReal (c₁ * Real.exp (-c₂ * n * δ ^ 2)) := sorry

/-- **7.2** The hard-threshold operator `T_λ`. -/
def hardThreshold {p : ℕ} (lam : ℝ) (M : Matrix (Fin p) (Fin p) ℝ) : Matrix (Fin p) (Fin p) ℝ :=
  Matrix.of fun j k ↦ if lam < |M j k| then M j k else 0

/-- The `0–1` support pattern of a matrix. -/
def supportPattern {p : ℕ} (M : Matrix (Fin p) (Fin p) ℝ) : Matrix (Fin p) (Fin p) ℝ :=
  Matrix.of fun j k ↦ if M j k ≠ 0 then 1 else 0

/-- **7.2** The deterministic thresholding bound (Wainwright, Thm 6.23; Bickel–Levina). -/
theorem norm_hardThreshold_sub_le {p s : ℕ} {Sig Sh : Matrix (Fin p) (Fin p) ℝ} (hSig : Sig.IsSymm)
    (hs : ∀ j, (Finset.univ.filter (fun k ↦ Sig j k ≠ 0)).card ≤ s) {lam : ℝ}
    (h : ∀ j k, |Sh j k - Sig j k| ≤ lam) :
    ‖hardThreshold lam Sh - Sig‖ ≤ 2 * lam * ‖supportPattern Sig‖ ∧
      ‖supportPattern Sig‖ ≤ s := sorry

/-- **7.2** Thresholded covariance estimation with sub-Gaussian coordinates, at
`δ = √((log p)/n)`. -/
theorem hardThreshold_covariance_prob :
    ∃ c₀ c₁ c₂ : ℝ, 0 < c₀ ∧ 0 < c₁ ∧ 0 < c₂ ∧
      ∀ {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ] (n p s : ℕ)
        (x : Fin n → Ω → EuclideanSpace ℝ (Fin p)) (Sig : Matrix (Fin p) (Fin p) ℝ) (σ : ℝ≥0),
        iIndepFun x μ → (∀ i, Measurable (x i)) →
        (∀ i j, HasSubgaussianMGF (fun ω ↦ x i ω j) (σ ^ 2) μ) →
        (∀ i j k, ∫ ω, x i ω j * x i ω k ∂μ = Sig j k) → Sig.IsSymm →
        (∀ j, (Finset.univ.filter (fun k ↦ Sig j k ≠ 0)).card ≤ s) → Real.log p < n →
        1 - c₁ * (p : ℝ) ^ (-c₂) ≤ μ.real {ω |
          ‖hardThreshold ((σ : ℝ) ^ 2 * (c₀ + 1) * √(Real.log p / n))
              (Matrix.of fun j k ↦ (n : ℝ)⁻¹ * ∑ i, x i ω j * x i ω k) - Sig‖ ≤
            2 * (c₀ + 1) * s * (σ : ℝ) ^ 2 * √(Real.log p / n)} := sorry

/-- **7.3** Gaussian regression of one coordinate on the others: the residual of the regression
with coefficients `-Θⱼₖ/Θⱼⱼ` is `N(0, 1/Θⱼⱼ)` and independent of the other coordinates. -/
theorem gaussian_regression_coeff {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    [IsProbabilityMeasure μ] {p : ℕ} {Sig : Matrix (Fin p) (Fin p) ℝ} (hSig : Sig.PosDef)
    {x : Ω → EuclideanSpace ℝ (Fin p)} (hx : HasLaw x (multivariateGaussian 0 Sig) μ) (j : Fin p) :
    HasLaw (fun ω ↦ x ω j + ∑ k ∈ Finset.univ.erase j, Sig⁻¹ j k / Sig⁻¹ j j * x ω k)
        (gaussianReal 0 (1 / Sig⁻¹ j j).toNNReal) μ ∧
      IndepFun (fun ω ↦ x ω j + ∑ k ∈ Finset.univ.erase j, Sig⁻¹ j k / Sig⁻¹ j j * x ω k)
        (fun ω (k : {k // k ≠ j}) ↦ x ω k) μ := sorry

/-- The neighbourhood `N(j) = {k ≠ j | Θⱼₖ ≠ 0}` of `j` in the graph of `Θ = Σ⁻¹`. -/
def neighbourhood {p : ℕ} (Sig : Matrix (Fin p) (Fin p) ℝ) (j : Fin p) : Finset (Fin p) :=
  Finset.univ.filter (fun k ↦ k ≠ j ∧ Sig⁻¹ j k ≠ 0)

/-- **7.3** Neighbourhood selection by node-wise lasso (Wainwright, Thm 11.12, with the corrected
condition on the edges). The data matrix has rows `x i ω`; the regression of coordinate `j` uses
the design of the other coordinates. -/
theorem neighbourhood_selection :
    ∃ c₀ c₁ c₂ c₃ : ℝ, 0 < c₀ ∧ 0 < c₁ ∧ 0 < c₂ ∧ 0 < c₃ ∧
      ∀ {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ] (n p m : ℕ)
        (Sig : Matrix (Fin p) (Fin p) ℝ) (x : Fin n → Ω → EuclideanSpace ℝ (Fin p))
        (α b δ : ℝ),
        Sig.PosDef → (∀ j, Sig j j ≤ 1) → iIndepFun x μ →
        (∀ i, HasLaw (x i) (multivariateGaussian 0 Sig) μ) →
        (∀ j, (neighbourhood Sig j).card ≤ m) → c₁ * m * Real.log p ≤ n →
        0 < α → α ≤ 1 → 1 ≤ b → 0 < δ → δ ≤ 1 →
        (∀ j, ∀ k ∉ neighbourhood Sig j, k ≠ j →
          ∑ l : neighbourhood Sig j, |∑ l' : neighbourhood Sig j,
            Sig k l' * ((Sig.submatrix (Subtype.val : neighbourhood Sig j → Fin p)
              Subtype.val)⁻¹) l' l| ≤ 1 - α) →
        (∀ j, ∀ k : neighbourhood Sig j, ∑ l : neighbourhood Sig j,
          |((Sig.submatrix (Subtype.val : neighbourhood Sig j → Fin p) Subtype.val)⁻¹) k l| ≤ b) →
        μ {ω | ¬ ∀ βh : (j : Fin p) → EuclideanSpace ℝ {k // k ≠ j},
            (∀ j, IsLassoSolution (Matrix.of fun i (k : {k // k ≠ j}) ↦ x i ω k)
              (WithLp.toLp 2 (fun i ↦ x i ω j))
              (c₀ / α * (√(Real.log p / n) + δ)) (βh j)) →
            ∀ j k (hjk : j ≠ k),
              ((βh j ⟨k, hjk.symm⟩ ≠ 0 ∨ βh k ⟨j, hjk⟩ ≠ 0) → Sig⁻¹ j k ≠ 0) ∧
              (7 * b * (c₀ / α * (√(Real.log p / n) + δ)) * max (Sig⁻¹ j j) (Sig⁻¹ k k) ≤
                  |Sig⁻¹ j k| → βh j ⟨k, hjk.symm⟩ ≠ 0 ∧ βh k ⟨j, hjk⟩ ≠ 0)} ≤
          ENNReal.ofReal (c₂ * Real.exp (-c₃ * n * min (δ ^ 2) (1 / m))) := sorry

/-- **7.4** The graphical lasso objective `tr(ΘΣ̂) - log det Θ + λ ∑_{j ≠ k} |Θⱼₖ|`. -/
def glassoObjective {p : ℕ} (Sh : Matrix (Fin p) (Fin p) ℝ) (lam : ℝ)
    (Θ : Matrix (Fin p) (Fin p) ℝ) : ℝ :=
  (Θ * Sh).trace - Real.log Θ.det + lam * ∑ j, ∑ k, if j ≠ k then |Θ j k| else 0

/-- **7.4** Existence and uniqueness of the graphical lasso estimate. -/
theorem existsUnique_graphicalLasso {p : ℕ} {Sh : Matrix (Fin p) (Fin p) ℝ}
    (hSh : Sh.PosSemidef) (hdiag : ∀ j, 0 < Sh j j) {lam : ℝ} (hlam : 0 < lam) :
    ∃! Θh, Θh.PosDef ∧ IsMinOn (glassoObjective Sh lam) {Θ | Θ.PosDef} Θh := sorry

/-- **7.4** The deterministic Frobenius bound for the graphical lasso (Wainwright, Prop 11.9). -/
theorem graphicalLasso_frobenius_det {p m : ℕ} {Θs Sh : Matrix (Fin p) (Fin p) ℝ}
    (hΘs : Θs.PosDef) (hm : ∀ j, (Finset.univ.filter (fun k ↦ Θs j k ≠ 0)).card ≤ m) {lam : ℝ}
    (hlam : 0 < lam) (hev : ∀ j k, |Sh j k - Θs⁻¹ j k| ≤ lam / 2)
    (hsmall : 3 * (‖Θs‖ + 1) ^ 2 * lam * √(m * p) < 1) {Θh : Matrix (Fin p) (Fin p) ℝ}
    (hΘh : Θh.PosDef) (hmin : IsMinOn (glassoObjective Sh lam) {Θ | Θ.PosDef} Θh) :
    frobNormSq (Θh - Θs) ≤ 9 * (‖Θs‖ + 1) ^ 4 * m * p * lam ^ 2 := sorry

/-- **7.4** The covariance-error event `maxⱼₖ |Σ̂ⱼₖ - Σⱼₖ| ≤ λ/2` for sub-Gaussian coordinates,
at `λ = c₀σ²(√((log p)/n) + δ)`. This is the `hev` hypothesis of
`graphicalLasso_frobenius_det` only; the smallness hypothesis `hsmall` is separate and
deterministic. -/
theorem graphicalLasso_covarianceEvent_prob :
    ∃ c₀ c₁ c₂ : ℝ, 0 < c₀ ∧ 0 < c₁ ∧ 0 < c₂ ∧
      ∀ {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ] (n p : ℕ)
        (x : Fin n → Ω → EuclideanSpace ℝ (Fin p)) (Sig : Matrix (Fin p) (Fin p) ℝ) (σ : ℝ≥0)
        (δ : ℝ), iIndepFun x μ → (∀ i, Measurable (x i)) →
        (∀ i j, HasSubgaussianMGF (fun ω ↦ x i ω j) (σ ^ 2) μ) →
        (∀ i j k, ∫ ω, x i ω j * x i ω k ∂μ = Sig j k) → Real.log p < n → 0 < δ → δ ≤ 1 →
        1 - c₁ * Real.exp (-c₂ * n * δ ^ 2) ≤ μ.real {ω | ∀ j k,
          |(n : ℝ)⁻¹ * ∑ i, x i ω j * x i ω k - Sig j k| ≤
            c₀ * (σ : ℝ) ^ 2 * (√(Real.log p / n) + δ) / 2} := sorry

end Layer7

/-! ## Layer 8: principal components -/

section Layer8

/-- A leading unit eigenvector of a symmetric operator: a unit maximizer of the Rayleigh
quotient. -/
def IsLeadingUnitEigenvector {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (M : E →ₗ[ℝ] E) (u : E) : Prop :=
  ‖u‖ = 1 ∧ ∀ v, ⟪v, M v⟫ ≤ ⟪u, M u⟫ * ‖v‖ ^ 2

/-- **8.1** Davis–Kahan for the leading eigenvector (Wainwright, Thm 8.5). -/
theorem leading_eigenvector_perturbation {E : Type*} [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] [FiniteDimensional ℝ E] {Sig P : E →L[ℝ] E} (hSig : IsSelfAdjoint Sig)
    (hP : IsSelfAdjoint P) {θ : E} (hθ : ‖θ‖ = 1) {γ ν : ℝ} (hγ : Sig θ = γ • θ) (hν : 0 < ν)
    (hgap : ∀ u, ⟪u, θ⟫ = 0 → ⟪u, Sig u⟫ ≤ (γ - ν) * ‖u‖ ^ 2) (hPν : ‖P‖ < ν / 2) :
    ∃ θh, IsLeadingUnitEigenvector ((Sig + P : E →L[ℝ] E) : E →ₗ[ℝ] E) θh ∧ 0 ≤ ⟪θh, θ⟫ ∧
      (∀ u, IsLeadingUnitEigenvector ((Sig + P : E →L[ℝ] E) : E →ₗ[ℝ] E) u → u = θh ∨ u = -θh) ∧
      ‖θh - θ‖ ≤ 2 * ‖P θ - ⟪θ, P θ⟫ • θ‖ / (ν - 2 * ‖P‖) := sorry

/-- **8.2** The leading sample eigenvector in the spiked sub-Gaussian ensemble (Wainwright,
Cor 8.7). The observations are `xᵢ = √ν ξᵢ θ + wᵢ`. -/
theorem spiked_leading_eigenvector :
    ∃ c₀ c₁ c₂ : ℝ, 0 < c₀ ∧ 0 < c₁ ∧ 0 < c₂ ∧
      ∀ {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ] (n p : ℕ)
        (θ : EuclideanSpace ℝ (Fin p)) (ν δ : ℝ) (ξ : Fin n → Ω → ℝ)
        (w : Fin n → Ω → EuclideanSpace ℝ (Fin p)),
        ‖θ‖ = 1 → 0 < ν → p < n → (ν + 1) / ν ^ 2 * (p / n) ≤ 1 / 128 → 0 < δ →
        (∀ i, Measurable (ξ i) ∧ Measurable (w i)) →
        iIndepFun (fun i ω ↦ (ξ i ω, w i ω)) μ → (∀ i, IndepFun (ξ i) (w i) μ) →
        (∀ i, HasSubgaussianMGF (ξ i) 1 μ) → (∀ i, ∫ ω, ξ i ω ^ 2 ∂μ = 1) →
        (∀ i, IsSubgaussianVector μ (w i) 1) →
        (∀ i u v, ∫ ω, ⟪u, w i ω⟫ * ⟪v, w i ω⟫ ∂μ = ⟪u, v⟫) →
        μ {ω | ¬ ∀ θh, IsLeadingUnitEigenvector (Matrix.toEuclideanLin (Matrix.of fun j k ↦
              (n : ℝ)⁻¹ * ∑ i, (√ν * ξ i ω * θ j + w i ω j) * (√ν * ξ i ω * θ k + w i ω k))) θh →
            0 ≤ ⟪θh, θ⟫ → ‖θh - θ‖ ≤ c₀ * √((ν + 1) / ν ^ 2 * (p / n)) + δ} ≤
          ENNReal.ofReal (c₁ * Real.exp (-c₂ * n * min (√ν * δ) (ν * δ ^ 2))) := sorry

/-- The limiting squared overlap of the leading sample eigenvector with the spike direction. -/
def spikeOverlap (y ℓ : ℝ) : ℝ :=
  ((ℓ - 1) ^ 2 - y) / ((ℓ - 1) * (ℓ - 1 + y))

/-- **8.3** The overlap of RandomMatrices §7.3 is `spikeOverlap`. -/
theorem spikeOverlap_eq {y ℓ : ℝ} (hy : 0 ≤ y) (hℓ : 1 < ℓ) :
    (1 - y / (ℓ - 1) ^ 2) / (1 + y / (ℓ - 1)) = spikeOverlap y ℓ := sorry

/-- **8.3** Above the threshold the overlap lies strictly between `0` and `1`. -/
theorem spikeOverlap_mem_Ioo {y ℓ : ℝ} (hy : 0 < y) (hℓ : 1 + √y < ℓ) :
    spikeOverlap y ℓ ∈ Ioo (0 : ℝ) 1 := sorry

/-- **8.3** The overlap tends to `0` at the threshold and to `1` for large spikes. -/
theorem tendsto_spikeOverlap {y : ℝ} (hy : 0 < y) :
    Tendsto (spikeOverlap y) (𝓝[>] (1 + √y)) (𝓝 0) ∧
      Tendsto (spikeOverlap y) atTop (𝓝 1) := sorry

/-- **8.3** The Tracy–Widom centring and scaling of the largest sample-covariance eigenvalue. -/
theorem tendsto_tracyWidom_centering {p : ℕ → ℕ} {y : ℝ} (hy : 0 < y)
    (hp : Tendsto (fun n ↦ (p n : ℝ) / n) atTop (𝓝 y)) :
    Tendsto (fun n : ℕ ↦ (√((n : ℝ) - 1) + √(p n : ℝ)) ^ 2 / n) atTop (𝓝 ((1 + √y) ^ 2)) ∧
      Tendsto (fun n : ℕ ↦ (n : ℝ) ^ ((2 : ℝ) / 3) *
          ((√((n : ℝ) - 1) + √(p n : ℝ)) *
            (((n : ℝ) - 1) ^ (-(1 : ℝ) / 2) + (p n : ℝ) ^ (-(1 : ℝ) / 2)) ^ ((1 : ℝ) / 3) / n))
        atTop (𝓝 ((1 + √y) * (1 + 1 / √y) ^ ((1 : ℝ) / 3))) := sorry

end Layer8

#check @HasSubgaussianMGF.measure_ge_le
#check @ProbabilityTheory.minimaxRisk
#check @TauCeti.Probability.chiSquaredMeasure
#check @TauCeti.UnitarilyInvariantSeminorm.nuclear_apply

end TauCetiRoadmap.MathematicalStatisticsHighDimensional
