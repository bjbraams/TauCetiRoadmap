module

public import Mathlib

/-!
# Mathieu functions and Hill's equation: target signatures

This file states the headline theorems of the roadmap against the pinned Mathlib, one or more per
layer. The definitive document is `README.md`, which states every target; this file states a
selection of them, and discharging it finishes neither a layer nor the roadmap.

The definitions below are roadmap-local copies of the definitions `README.md` pins; in Tau Ceti
they live in the namespace `TauCeti`. They are stated with their intended bodies so that the
conventions are checked by the compiler: the basic solutions by their initial values, the
characteristic values as ordered real roots of the four boundary functions, the signs
`ce_n(0) > 0`, `se_n′(0) > 0`, `me_ν(0) > 0`, and the modified functions `M^{(j)}_ν` by their
Hankel behaviour at `+∞`. The Bessel functions of the second kind and the Hankel functions are
local copies of the definitions of SpecialFunctionsBessel; `besselJLog` is the continued evaluation
of README Conventions that the global expansions of README 7.4 use. Theorems are stated with
`sorry`.
-/

@[expose] public section

noncomputable section

namespace TauCetiRoadmap.SpecialFunctionsMathieu

open Complex Filter Topology Set MeasureTheory intervalIntegral
open scoped Real Classical

/-! ## Shared conventions -/

/-- The `m`-th smallest element of a set of reals, counted from `0`. Used only for sets that are
closed, discrete, bounded below and infinite. -/
def nthLeast (S : Set ℝ) : ℕ → ℝ
  | 0 => sInf S
  | m + 1 => sInf (S ∩ Ioi (nthLeast S m))

/-- Local copy of SpecialFunctionsBessel's `Complex.besselY`: DLMF 10.2.3 off the integers,
10.2.4 at the integers. -/
def besselY (ν z : ℂ) : ℂ :=
  if ∃ n : ℤ, (n : ℂ) = ν then
    (deriv (fun μ => besselJ μ z) ν + Complex.cos (ν * π) * deriv (fun μ => besselJ μ z) (-ν)) /
      (π : ℂ)
  else (besselJ ν z * Complex.cos (ν * π) - besselJ (-ν) z) / Complex.sin (ν * π)

/-- `H⁽¹⁾_ν = J_ν + i Y_ν` (DLMF 10.4.3). -/
def hankelH1 (ν z : ℂ) : ℂ := besselJ ν z + I * besselY ν z

/-- `H⁽²⁾_ν = J_ν − i Y_ν` (DLMF 10.4.3). -/
def hankelH2 (ν z : ℂ) : ℂ := besselJ ν z - I * besselY ν z

/-- The continued evaluation `J_μ⟨L⟩` of README Conventions: `J_μ` at `e^L`, continued along the
logarithm `L` of its argument. Mathlib's `besselJ μ x = (x/2)^μ · G(x²)` with `G` entire, and the
factor `exp (μ (L − log e^L))` replaces the principal branch of `(x/2)^μ` by `exp (μ (L − log 2))`.
It agrees with `besselJ μ (exp L)` when `|Im L| < π`. `Y`, `H`, `I`, `K` are continued in the same way
in README. -/
def besselJLog (μ L : ℂ) : ℂ :=
  cexp (μ * (L - Complex.log (cexp L))) * besselJ μ (cexp L)

/-- README Conventions: `L ↦ J_μ⟨L⟩` is entire, so the global identities of README 7.4 can use it. -/
theorem differentiable_besselJLog (μ : ℂ) : Differentiable ℂ (besselJLog μ) := by
  sorry

/-! ## Layer 1: Hill's equation -/

/-- `w` solves Hill's equation `w″ + (λ + Q(x)) w = 0` (DLMF 28.29.1) on `ℝ`. -/
def IsHillSolution (Q : ℝ → ℝ) (lam : ℂ) (w : ℝ → ℂ) : Prop :=
  ContDiff ℝ 2 w ∧ ∀ x, deriv (deriv w) x + (lam + Q x) * w x = 0

/-- The basic solution `w_I(x, λ)` of Hill's equation: `w(0) = 1`, `w′(0) = 0`. -/
def hillWI (Q : ℝ → ℝ) (lam : ℂ) : ℝ → ℂ :=
  if h : ∃ w, IsHillSolution Q lam w ∧ w 0 = 1 ∧ deriv w 0 = 0 then h.choose else 0

/-- The basic solution `w_II(x, λ)` of Hill's equation: `w(0) = 0`, `w′(0) = 1`. -/
def hillWII (Q : ℝ → ℝ) (lam : ℂ) : ℝ → ℂ :=
  if h : ∃ w, IsHillSolution Q lam w ∧ w 0 = 0 ∧ deriv w 0 = 1 then h.choose else 0

/-- The discriminant `Δ(λ) = w_I(π, λ) + w_II′(π, λ)` (DLMF 28.29.15). -/
def hillDiscriminant (Q : ℝ → ℝ) (lam : ℂ) : ℂ :=
  hillWI Q lam π + deriv (hillWII Q lam) π

/-- The number of real roots `≤ t` of `f`, counted with multiplicity. -/
def realRootCount (f : ℂ → ℂ) (t : ℝ) : ℕ :=
  ∑ᶠ x ∈ {x : ℝ | x ≤ t}, analyticOrderNatAt f (x : ℂ)

/-- `λ_n`: the `n`-th root of `Δ − 2`, with multiplicity, counted from `0` (DLMF 28.29.16). -/
def hillPeriodicEigenvalue (Q : ℝ → ℝ) (n : ℕ) : ℝ :=
  sInf {t : ℝ | n + 1 ≤ realRootCount (fun lam => hillDiscriminant Q lam - 2) t}

/-- `μ_{n+1}`: the `n`-th root of `Δ + 2`, with multiplicity, counted from `0` (DLMF 28.29.17). -/
def hillAntiperiodicEigenvalue (Q : ℝ → ℝ) (n : ℕ) : ℝ :=
  sInf {t : ℝ | n + 1 ≤ realRootCount (fun lam => hillDiscriminant Q lam + 2) t}

variable {Q : ℝ → ℝ}

/-- README 1.1: the complex Wronskian of the basic solutions is `1`. -/
theorem hillWI_mul_deriv_hillWII_sub (hQ : Continuous Q) (hper : Function.Periodic Q π)
    (lam : ℂ) (x : ℝ) :
    hillWI Q lam x * deriv (hillWII Q lam) x - deriv (hillWI Q lam) x * hillWII Q lam x = 1 := by
  sorry

/-- DLMF 28.29.7–28.29.9: a Floquet solution with multiplier `e^{iπν}` exists iff
`2 cos πν = Δ(λ)`. -/
theorem exists_hillFloquet_iff (hQ : Continuous Q) (hper : Function.Periodic Q π) (lam ν : ℂ) :
    (∃ w, IsHillSolution Q lam w ∧ w ≠ 0 ∧ ∀ x, w (x + π) = cexp (π * I * ν) * w x) ↔
      2 * Complex.cos (π * ν) = hillDiscriminant Q lam := by
  sorry

/-- DLMF 28.29.18: `λ₀ < μ₁ ≤ μ₂ < λ₁ ≤ λ₂ < μ₃ ≤ ⋯`, with `μ_{n+1}` written
`hillAntiperiodicEigenvalue Q n`. -/
theorem hill_interlacing (hQ : Continuous Q) (hper : Function.Periodic Q π) (m : ℕ) :
    hillPeriodicEigenvalue Q (2 * m) < hillAntiperiodicEigenvalue Q (2 * m) ∧
      hillAntiperiodicEigenvalue Q (2 * m) ≤ hillAntiperiodicEigenvalue Q (2 * m + 1) ∧
      hillAntiperiodicEigenvalue Q (2 * m + 1) < hillPeriodicEigenvalue Q (2 * m + 1) ∧
      hillPeriodicEigenvalue Q (2 * m + 1) ≤ hillPeriodicEigenvalue Q (2 * m + 2) := by
  sorry

/-! ## Layer 2: Mathieu's equation in the complex domain -/

/-- `w` is an entire solution of Mathieu's equation `w″ + (a − 2q cos 2z) w = 0` (DLMF 28.2.1). -/
def IsMathieuSolution (a q : ℂ) (w : ℂ → ℂ) : Prop :=
  Differentiable ℂ w ∧ ∀ z, deriv (deriv w) z + (a - 2 * q * Complex.cos (2 * z)) * w z = 0

/-- The basic solution `w_I(z; a, q)`: `w(0) = 1`, `w′(0) = 0` (DLMF 28.2.5). -/
def mathieuWI (a q : ℂ) : ℂ → ℂ :=
  if h : ∃ w, IsMathieuSolution a q w ∧ w 0 = 1 ∧ deriv w 0 = 0 then h.choose else 0

/-- The basic solution `w_II(z; a, q)`: `w(0) = 0`, `w′(0) = 1` (DLMF 28.2.5). -/
def mathieuWII (a q : ℂ) : ℂ → ℂ :=
  if h : ∃ w, IsMathieuSolution a q w ∧ w 0 = 0 ∧ deriv w 0 = 1 then h.choose else 0

/-- README 2.1: `w_I` is entire in `(z, a, q)` jointly. -/
theorem analyticOnNhd_mathieuWI :
    AnalyticOnNhd ℂ (fun p : ℂ × ℂ × ℂ => mathieuWI p.2.1 p.2.2 p.1) univ := by
  sorry

/-- DLMF 28.2.14–28.2.16: a Floquet solution for `ν` exists iff `cos πν = w_I(π; a, q)`. -/
theorem exists_mathieuFloquet_iff (a q ν : ℂ) :
    (∃ w, IsMathieuSolution a q w ∧ w ≠ 0 ∧ ∀ z, w (z + π) = cexp (π * I * ν) * w z) ↔
      Complex.cos (π * ν) = mathieuWI a q π := by
  sorry

/-- DLMF 28.2.16, second equality: `w_I(π; a, q) = w_I(π; a, −q)`. -/
theorem mathieuWI_pi_neg (a q : ℂ) : mathieuWI a (-q) π = mathieuWI a q π := by
  sorry

/-- Ince's theorem (DLMF §28.5(i)): for `q ≠ 0`, two solutions of period `2π` are dependent. -/
theorem ince_theorem {a q : ℂ} (hq : q ≠ 0) {w₁ w₂ : ℂ → ℂ}
    (h₁ : IsMathieuSolution a q w₁) (h₂ : IsMathieuSolution a q w₂)
    (p₁ : Function.Periodic w₁ (2 * π)) (p₂ : Function.Periodic w₂ (2 * π)) :
    ∃ c₁ c₂ : ℂ, (c₁, c₂) ≠ (0, 0) ∧ ∀ z, c₁ * w₁ z + c₂ * w₂ z = 0 := by
  sorry

/-! ## Layer 3: characteristic values and periodic Mathieu functions -/

/-- `a_n(q)` for real `q` (Table 28.2.1, 28.2.21): the `⌊n/2⌋`-th real root of `w_I′(π/2; ·, q)`
for even `n`, of `w_I(π/2; ·, q)` for odd `n`. -/
def mathieuA (n : ℕ) (q : ℝ) : ℝ :=
  if Even n then nthLeast {a : ℝ | deriv (mathieuWI a q) (π / 2) = 0} (n / 2)
  else nthLeast {a : ℝ | mathieuWI a q (π / 2) = 0} (n / 2)

/-- `b_n(q)` for real `q` and `n ≥ 1` (Table 28.2.1, 28.2.22); `b_0 = 0` by convention. -/
def mathieuB (n : ℕ) (q : ℝ) : ℝ :=
  if n = 0 then 0
  else if Odd n then nthLeast {a : ℝ | deriv (mathieuWII a q) (π / 2) = 0} ((n - 1) / 2)
  else nthLeast {a : ℝ | mathieuWII a q (π / 2) = 0} ((n - 1) / 2)

/-- `ce_n(0, q) = (π / ∫₀^{2π} w_I²)^{1/2} > 0`. -/
def mathieuCeZero (n : ℕ) (q : ℝ) : ℝ :=
  √(π / ∫ x in (0 : ℝ)..2 * π, ‖mathieuWI (mathieuA n q) q x‖ ^ 2)

/-- `se_n′(0, q) = (π / ∫₀^{2π} w_II²)^{1/2} > 0`. -/
def mathieuSeDerivZero (n : ℕ) (q : ℝ) : ℝ :=
  √(π / ∫ x in (0 : ℝ)..2 * π, ‖mathieuWII (mathieuB n q) q x‖ ^ 2)

/-- `ce_n(z, q) = ce_n(0, q) w_I(z; a_n(q), q)` (DLMF 28.2.38, normalization 28.2.30). -/
def mathieuCe (n : ℕ) (q : ℝ) (z : ℂ) : ℂ :=
  mathieuCeZero n q * mathieuWI (mathieuA n q) q z

/-- `se_n(z, q) = se_n′(0, q) w_II(z; b_n(q), q)` (DLMF 28.2.39); `se_0 = 0`. -/
def mathieuSe (n : ℕ) (q : ℝ) (z : ℂ) : ℂ :=
  if n = 0 then 0 else mathieuSeDerivZero n q * mathieuWII (mathieuB n q) q z

/-- DLMF 28.2.25 for `q > 0`: `a_n < b_{n+1} < a_{n+1}`. README 4.2: proved after the expansions
in `q`, which fix the sign of `a_n − b_n`. -/
theorem mathieuA_lt_mathieuB_lt {q : ℝ} (hq : 0 < q) (n : ℕ) :
    mathieuA n q < mathieuB (n + 1) q ∧ mathieuB (n + 1) q < mathieuA (n + 1) q := by
  sorry

/-- DLMF 28.2.27: `a_{2n+1}(−q) = b_{2n+1}(q)`. -/
theorem mathieuA_odd_neg (n : ℕ) (q : ℝ) : mathieuA (2 * n + 1) (-q) = mathieuB (2 * n + 1) q := by
  sorry

/-- DLMF 28.2.30. -/
theorem integral_mathieuCe_sq (n : ℕ) (q : ℝ) :
    ∫ x in (0 : ℝ)..2 * π, mathieuCe n q x ^ 2 = π := by
  sorry

/-- DLMF 28.2.31. -/
theorem integral_mathieuCe_mul {m n : ℕ} (hmn : m ≠ n) (q : ℝ) :
    ∫ x in (0 : ℝ)..2 * π, mathieuCe m q x * mathieuCe n q x = 0 := by
  sorry

/-- DLMF 28.2.34: `ce_{2n}(z, −q) = (−1)ⁿ ce_{2n}(π/2 − z, q)`. -/
theorem mathieuCe_even_neg (n : ℕ) (q : ℝ) (z : ℂ) :
    mathieuCe (2 * n) (-q) z = (-1) ^ n * mathieuCe (2 * n) q (π / 2 - z) := by
  sorry

/-- DLMF §28.9: for real `q`, `ce_{2n}(·, q)` has exactly `n` zeros in `(0, π/2)`. -/
theorem ncard_zeros_mathieuCe_even (n : ℕ) (q : ℝ) :
    {x : ℝ | x ∈ Ioo 0 (π / 2) ∧ mathieuCe (2 * n) q x = 0}.ncard = n := by
  sorry

/-! ## Layer 4: Fourier series, expansions in `q` and continuation in `q` -/

/-- `A^n_k(q)`: the cosine coefficients of `ce_n(·, q)`, with `A^n_0` the mean (DLMF 28.4.1–2). -/
def mathieuFourierA (n k : ℕ) (q : ℝ) : ℝ :=
  if k = 0 then (1 / (2 * π)) * ∫ x in (0 : ℝ)..2 * π, (mathieuCe n q x).re
  else (1 / π) * ∫ x in (0 : ℝ)..2 * π, (mathieuCe n q x).re * Real.cos (k * x)

/-- DLMF 28.4.1: `ce_{2n}(z, q) = ∑ₘ A^{2n}_{2m}(q) cos 2mz` for all complex `z`. -/
theorem hasSum_mathieuCe_even (n : ℕ) (q : ℝ) (z : ℂ) :
    HasSum (fun m : ℕ => (mathieuFourierA (2 * n) (2 * m) q : ℂ) * Complex.cos (2 * m * z))
      (mathieuCe (2 * n) q z) := by
  sorry

/-- DLMF 28.6.1 through `q⁴`: `a₀` is the restriction of a function holomorphic at `0` with
Taylor coefficients `0, 0, −1/2, 0, 7/128`. -/
theorem exists_analyticAt_mathieuA_zero :
    ∃ F : ℂ → ℂ, AnalyticAt ℂ F 0 ∧ (∀ᶠ q : ℝ in 𝓝 0, F q = mathieuA 0 q) ∧
      F 0 = 0 ∧ deriv F 0 = 0 ∧ iteratedDeriv 2 F 0 = -1 ∧ iteratedDeriv 3 F 0 = 0 ∧
      iteratedDeriv 4 F 0 = 24 * (7 / 128) := by
  sorry

/-- The tail `q²/(k² − a − q²/((k+2)² − a − ⋯))` of the continued fractions of §28.6,
truncated after `N` levels. -/
def mathieuTail (a q : ℝ) : ℕ → ℕ → ℝ
  | _, 0 => 0
  | k, N + 1 => q ^ 2 / ((k : ℝ) ^ 2 - a - mathieuTail a q (k + 2) N)

/-- DLMF 28.6.16 at `n = 0`, with the factor `2` that the printed formula lacks:
`a₀ = −2q²/(4 − a₀ − q²/(16 − a₀ − ⋯))`. -/
theorem tendsto_mathieuTail_mathieuA_zero (q : ℝ) :
    Tendsto (fun N => -2 * mathieuTail (mathieuA 0 q) q 2 N) atTop (𝓝 (mathieuA 0 q)) := by
  sorry

/-- DLMF 28.7.2: `∑ₙ (a_{2n+1}(q) − (2n + 1)²) = q`. -/
theorem hasSum_mathieuA_odd_sub_sq (q : ℝ) :
    HasSum (fun n : ℕ => mathieuA (2 * n + 1) q - (2 * n + 1) ^ 2) q := by
  sorry

/-! ## Layer 5: second solutions -/

/-- `t_n(q) = (−1)ⁿ w_II(π; a_n(q), q) / (π ce_n(0, q))`, nonzero for `q ≠ 0`. -/
def mathieuFeT (n : ℕ) (q : ℝ) : ℝ :=
  (-1) ^ n * (mathieuWII (mathieuA n q) q π).re / (π * mathieuCeZero n q)

/-- `f_n(z, q) = w_II(z; a_n(q), q)/t_n(q) − z ce_n(z, q)` for `q ≠ 0` (DLMF 28.5.1), and
`f_n(·, 0) = 0` (README Conventions; for `n ≥ 1` the formula would divide by `t_n(0) = 0`). -/
def mathieuFeF (n : ℕ) (q : ℝ) (z : ℂ) : ℂ :=
  if q = 0 then 0 else mathieuWII (mathieuA n q) q z / mathieuFeT n q - z * mathieuCe n q z

/-- `C_n(q)` (DLMF 28.5.5), with the sign of `t_n(q)`, so that `fe_n′(0, q) > 0`; at `q = 0`,
`C_0(0) = √2` and `C_n(0) = 0` for `n ≥ 1`. -/
def mathieuFeC (n : ℕ) (q : ℝ) : ℝ :=
  if q = 0 then (if n = 0 then √2 else 0)
  else SignType.sign (mathieuFeT n q) *
    √(π / ∫ x in (0 : ℝ)..2 * π, ‖mathieuFeF n q x‖ ^ 2)

/-- `t′_n(q) = (−1)ⁿ w_I′(π; b_n(q), q) / (π se_n′(0, q))`. -/
def mathieuGeT (n : ℕ) (q : ℝ) : ℝ :=
  (-1) ^ n * (deriv (mathieuWI (mathieuB n q) q) π).re / (π * mathieuSeDerivZero n q)

/-- `g_n(z, q) = w_I(z; b_n(q), q)/t′_n(q) − z se_n(z, q)` for `q ≠ 0` (DLMF 28.5.2), and
`g_n(·, 0) = 0` (README Conventions). -/
def mathieuGeG (n : ℕ) (q : ℝ) (z : ℂ) : ℂ :=
  if q = 0 then 0 else mathieuWI (mathieuB n q) q z / mathieuGeT n q - z * mathieuSe n q z

/-- `S_n(q)` (DLMF 28.5.5), with the sign of `t′_n(q)`; `S_n(0) = 0`. -/
def mathieuGeS (n : ℕ) (q : ℝ) : ℝ :=
  if q = 0 then 0
  else SignType.sign (mathieuGeT n q) *
    √(π / ∫ x in (0 : ℝ)..2 * π, ‖mathieuGeG n q x‖ ^ 2)

/-- DLMF 28.5.6, second relation, corrected: `C_{2m+1}(−q) = −S_{2m+1}(q)`. -/
theorem mathieuFeC_odd_neg (m : ℕ) (q : ℝ) :
    mathieuFeC (2 * m + 1) (-q) = -mathieuGeS (2 * m + 1) q := by
  sorry

/-! ## Layer 6: noninteger order -/

/-- `λ_ν(q)` for real `ν` and `q` (DLMF 28.12): for `ν ∉ ℤ` the `⌊|ν|⌋`-th real root of
`w_I(π; ·, q) = cos πν`; `λ_m = a_m` for `m ≥ 0` and `λ_m = b_{−m}` for `m < 0` (28.12.3). -/
def mathieuLambda (ν q : ℝ) : ℝ :=
  if ∃ m : ℤ, (m : ℝ) = ν then
    (if 0 ≤ ν then mathieuA ⌊ν⌋₊ q else mathieuB ⌊-ν⌋₊ q)
  else nthLeast {a : ℝ | mathieuWI a q π = Real.cos (π * ν)} ⌊|ν|⌋₊

/-- The Floquet solution `w_I + i sin(πν)/w_II(π) · w_II` with `a = λ_ν(q)`, before normalization. -/
def mathieuMeRaw (ν q : ℝ) (z : ℂ) : ℂ :=
  mathieuWI (mathieuLambda ν q) q z +
    I * Real.sin (π * ν) / mathieuWII (mathieuLambda ν q) q π * mathieuWII (mathieuLambda ν q) q z

/-- `me_ν(z, q)` for real `ν ∉ ℤ` and real `q`, normalized by 28.12.5 with `me_ν(0, q) > 0`; for
`ν = ±n ∈ ℤ`, `me_n = √2 ce_n`, `me_{−n} = −√2 i se_n` (DLMF 28.12.11). -/
def mathieuMe (ν q : ℝ) (z : ℂ) : ℂ :=
  if ∃ m : ℤ, (m : ℝ) = ν then
    (if 0 ≤ ν then √2 * mathieuCe ⌊ν⌋₊ q z else -(√2 * I) * mathieuSe ⌊-ν⌋₊ q z)
  else √(π / ∫ x in (0 : ℝ)..π, ‖mathieuMeRaw ν q x‖ ^ 2) * mathieuMeRaw ν q z

/-- DLMF 28.12.5. -/
theorem integral_mathieuMe_mul_neg {ν : ℝ} (hν : ∀ m : ℤ, (m : ℝ) ≠ ν) (q : ℝ) :
    ∫ x in (0 : ℝ)..π, mathieuMe ν q x * mathieuMe ν q (-x) = π := by
  sorry

/-- README 6.1: for `q > 0`, `λ_ν(q) → b₁(q)` as `ν → 1⁻` and `→ a₁(q)` as `ν → 1⁺`. -/
theorem tendsto_mathieuLambda_one {q : ℝ} (hq : 0 < q) :
    Tendsto (fun ν => mathieuLambda ν q) (𝓝[<] 1) (𝓝 (mathieuB 1 q)) ∧
      Tendsto (fun ν => mathieuLambda ν q) (𝓝[>] 1) (𝓝 (mathieuA 1 q)) := by
  sorry

/-! ## Layer 7: modified Mathieu functions -/

/-- `w` is an entire solution of the modified equation `w″ − (a − 2q cosh 2z) w = 0`
(DLMF 28.20.1). -/
def IsModifiedMathieuSolution (a q : ℂ) (w : ℂ → ℂ) : Prop :=
  Differentiable ℂ w ∧ ∀ z, deriv (deriv w) z - (a - 2 * q * Complex.cosh (2 * z)) * w z = 0

/-- The solution of the modified equation with `a = λ_ν(h²)` asymptotic to `H(2h cosh x)` along
the real axis, for a Hankel function `H`. -/
def modifiedMathieuHankel (H : ℂ → ℂ → ℂ) (ν h : ℝ) : ℂ → ℂ :=
  if hw : ∃ w, IsModifiedMathieuSolution (mathieuLambda ν (h ^ 2)) (h ^ 2) w ∧
      Tendsto (fun x : ℝ => w x / H ν (2 * h * Real.cosh x)) atTop (𝓝 1) then hw.choose else 0

/-- `M^{(j)}_ν(z, h)`, `j = 1, …, 4` (DLMF 28.20.9–28.20.14), for real `ν` and `h > 0`. -/
def modifiedMathieuM (j : ℕ) (ν h : ℝ) (z : ℂ) : ℂ :=
  match j with
  | 1 => (modifiedMathieuHankel hankelH1 ν h z + modifiedMathieuHankel hankelH2 ν h z) / 2
  | 2 => (modifiedMathieuHankel hankelH1 ν h z - modifiedMathieuHankel hankelH2 ν h z) / (2 * I)
  | 3 => modifiedMathieuHankel hankelH1 ν h z
  | _ => modifiedMathieuHankel hankelH2 ν h z

/-- README 7.2 (DLMF §28.20(iii) prints `ζ^{1/2}`): `|M^{(3)}_ν(x, h)| (cosh x)^{1/2}` tends to
`(πh)^{−1/2}`, so the solutions of 28.20.2 behave like `ζ^{−1/2} e^{±2ihζ}`. -/
theorem tendsto_norm_modifiedMathieuM_three (ν : ℝ) {h : ℝ} (hh : 0 < h) :
    Tendsto (fun x : ℝ => ‖modifiedMathieuM 3 ν h x‖ * √(Real.cosh x)) atTop
      (𝓝 (1 / √(π * h))) := by
  sorry

/-- DLMF 28.28.11 for integer order, with the factor `e^{inπ/2} = iⁿ` in place of DLMF's
`e^{inπ}`, under 28.28.10. -/
theorem integral_exp_mul_mathieuCe (n : ℕ) {h : ℝ} (hh : 0 < h) {z : ℂ}
    (hz₁ : 0 < arg (h * (Complex.cosh z + 1))) (hz₂ : arg (h * (Complex.cosh z + 1)) < π)
    (hz₃ : 0 < arg (h * (Complex.cosh z - 1))) (hz₄ : arg (h * (Complex.cosh z - 1)) < π) :
    ∫ t in Ioi (0 : ℝ), cexp (2 * I * h * Complex.cosh z * Real.cosh t) * mathieuCe n (h ^ 2) (I * t) =
      π * I / 2 * I ^ n * mathieuCe n (h ^ 2) 0 * modifiedMathieuM 3 n h z := by
  sorry

/-- README 7.4: for `ν ∉ ℤ`, `h > 0` and `0 < |cosh z| < 1`, the `j = 1` series 28.23.2 diverges,
contrary to DLMF's "valid for all `z` when `j = 1`". Here `c` is the coefficient sequence
`c^ν_{2n}(h²)` of README 6.3. -/
theorem not_summable_besselJ_series {ν : ℝ} (hν : ∀ m : ℤ, (m : ℝ) ≠ ν) {h : ℝ} (hh : 0 < h)
    (c : ℤ → ℝ)
    (hc : ∀ n, c n = (1 / π) * (∫ x in (0 : ℝ)..π,
      mathieuMe ν (h ^ 2) x * cexp (-(I * (ν + 2 * n) * x))).re)
    {z : ℂ} (hz₀ : 0 < ‖Complex.cosh z‖) (hz₁ : ‖Complex.cosh z‖ < 1) :
    ¬ Summable (fun n : ℤ => (-1) ^ n * (c n : ℂ) * besselJ (ν + 2 * n) (2 * h * Complex.cosh z)) := by
  sorry

/-! ## Layer 8: Ince's equation -/

/-- DLMF 28.31.2–28.31.3: `W = w exp(−ξ cos 2z / 4)` maps solutions of Ince's equation
`w″ + ξ sin 2z w′ + (η − pξ cos 2z) w = 0` to solutions of the Whittaker–Hill equation
`W″ + (η − ξ²/8 − (p + 1) ξ cos 2z + (ξ²/8) cos 4z) W = 0`. -/
theorem whittakerHill_of_ince {ξ η p : ℂ} {w : ℂ → ℂ} (hw : Differentiable ℂ w)
    (hw' : Differentiable ℂ (deriv w))
    (h : ∀ z, deriv (deriv w) z + ξ * Complex.sin (2 * z) * deriv w z +
      (η - p * ξ * Complex.cos (2 * z)) * w z = 0) (z : ℂ) :
    let W := fun z => w z * cexp (-(ξ * Complex.cos (2 * z)) / 4)
    deriv (deriv W) z + (η - ξ ^ 2 / 8 - (p + 1) * ξ * Complex.cos (2 * z) +
      ξ ^ 2 / 8 * Complex.cos (4 * z)) * W z = 0 := by
  sorry

end TauCetiRoadmap.SpecialFunctionsMathieu
