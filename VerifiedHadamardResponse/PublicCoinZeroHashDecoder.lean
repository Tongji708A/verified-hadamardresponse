/-
Universal cross-item hit rate and debiased frequency estimator for Hadamard
Response (Acharya, Sun & Zhang, AISTATS 2019).
-/
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

namespace VerifiedHadamardResponse.PublicCoinZeroHashDecoder

/-- A distinct item hits `S_x` with probability `1 / 2`, independent of `p`. -/
theorem distinct_item_hit_rate_is_always_one_half (p : ℝ) :
    (1 / 2 : ℝ) * p + (1 / 2 : ℝ) * (1 - p) = 1 / 2 := by
  ring

/-- Invert expected hits in `S_x` to recover the true frequency `nx`. -/
theorem hadamard_debiased_frequency_exact (N nx p : ℝ) (hp : p - 1 / 2 ≠ 0) :
    let c := nx * p + (N - nx) * (1 / 2)
    (c - N / 2) / (p - 1 / 2) = nx := by
  dsimp
  rw [div_eq_iff hp]
  ring

/-- High-privacy variance prefactor in terms of `E = exp ε`. -/
theorem high_privacy_variance_factor_matches_4E_over_E_minus_1_sq
    (E : ℝ) (hSum : E + 1 ≠ 0) (hDiff : E - 1 ≠ 0) :
    (1 / 4 : ℝ) / ((E / (E + 1) - 1 / 2) ^ 2) =
      ((E + 1) ^ 2) / ((E - 1) ^ 2) := by
  have hform : E / (E + 1) - 1 / 2 = (E - 1) / (2 * (E + 1)) := by
    field_simp [hSum]
    ring
  rw [hform]
  field_simp [hSum, hDiff]
  ring

end VerifiedHadamardResponse.PublicCoinZeroHashDecoder
