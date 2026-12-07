/-
Two AISTATS 2019 counterexamples for Hadamard Response
(Acharya, Sun & Zhang): the zero row has empty support, and a
`3 / 4` subset overlap injects a `p`-dependent false-hit bias.
-/
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

namespace VerifiedHadamardResponse.HadamardResponseSoundnessExtractor

/-- Row `0` of `H_8` has empty positive-parity support, so it is not a `K / 2 = 4` block. -/
theorem row_zero_has_empty_positive_parity_subset :
    (List.finRange 8).countP (fun col =>
        (((0 &&& 1) * (col.val &&& 1) +
              ((0 >>> 1) &&& 1) * ((col.val >>> 1) &&& 1) +
              ((0 >>> 2) &&& 1) * ((col.val >>> 2) &&& 1)) %
            2 ==
          1)) =
        0 ∧
      (0 : Nat) ≠ 4 := by
  decide

/-- The empty positive-parity count on row `0` is not the design block size `4`. -/
theorem row_zero_count_misses_half_block :
    (List.finRange 8).countP (fun col =>
        (((0 &&& 1) * (col.val &&& 1) +
              ((0 >>> 1) &&& 1) * ((col.val >>> 1) &&& 1) +
              ((0 >>> 2) &&& 1) * ((col.val >>> 2) &&& 1)) %
            2 ==
          1)) ≠
      4 := by
  decide

/-- A `3 / 4` overlap makes the false-hit rate `1 / 4 + (1 / 2) * p`, which is not `1 / 2` at `p = 4 / 5`. -/
theorem unbalanced_overlap_injects_cross_item_bias (p : ℚ) :
    (3 / 4 : ℚ) * p + (1 / 4) * (1 - p) = (1 / 4 : ℚ) + (1 / 2) * p ∧
      ((1 / 4 : ℚ) + (1 / 2) * (4 / 5) = 13 / 20) ∧
        ((13 / 20 : ℚ) ≠ 1 / 2) := by
  constructor
  · ring
  · norm_num

end VerifiedHadamardResponse.HadamardResponseSoundnessExtractor
