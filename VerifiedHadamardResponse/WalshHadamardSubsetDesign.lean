/-
Balanced `K/2`-size, `K/4`-overlap geometry of the order-8 Sylvester–Hadamard
matrix used by Hadamard Response (Acharya, Sun & Zhang, AISTATS 2019).
-/

namespace VerifiedHadamardResponse.WalshHadamardSubsetDesign

/-- Three-bit parity inner product on `Fin 8`, with no population-count primitive. -/
def dot3 (x y : Fin 8) : Bool :=
  (((x.val &&& 1) * (y.val &&& 1) +
        ((x.val >>> 1) &&& 1) * ((y.val >>> 1) &&& 1) +
        ((x.val >>> 2) &&& 1) * ((y.val >>> 2) &&& 1)) %
      2 ==
    1)

/-- Every nonzero row of `H_8` is supported on exactly `K / 2 = 4` columns. -/
theorem every_nonzero_row_of_H8_has_exact_subset_size_4 :
    ∀ x : Fin 8, x.val ≠ 0 → (List.finRange 8).countP (fun col => dot3 x col) = 4 := by
  decide

/-- Distinct nonzero rows of `H_8` intersect in exactly `K / 4 = 2` columns. -/
theorem every_distinct_nonzero_pair_of_H8_has_exact_intersection_2 :
    ∀ x y : Fin 8,
      x.val ≠ 0 → y.val ≠ 0 → x ≠ y →
        (List.finRange 8).countP (fun col => dot3 x col && dot3 y col) = 2 := by
  decide

/-- The zero row of `H_8` is orthogonal to every column, so its support is empty. -/
theorem zero_row_of_H8_has_empty_support :
    (List.finRange 8).countP (fun col => dot3 (0 : Fin 8) col) = 0 := by
  decide

end VerifiedHadamardResponse.WalshHadamardSubsetDesign
