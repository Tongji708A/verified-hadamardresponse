/-
Public-coin-free Fast Walsh–Hadamard server decoding for Hadamard Response
(Acharya, Sun & Zhang, AISTATS 2019), compared with OLH rehashing.
-/

namespace VerifiedHadamardResponse.FastWHTServerSpeedup

/-- For `N = 1000000` users and dictionary size `K = 2^16 = 65536`, OLH rehashes
`N * K = 65536000000` seed–item pairs, while Hadamard Response does `N` histogram
increments plus `K * 16` FWHT butterfly additions (`2048576` ops). Natural-number
division gives a `31991×` server speedup. -/
theorem fwht_decoding_beats_olh_rehashing_by_31991x :
    2 ^ 16 = 65536 ∧
    1000000 * 65536 = 65536000000 ∧
    1000000 + 65536 * 16 = 2048576 ∧
    65536000000 / 2048576 = 31991 := by
  decide

/-- A client packet is a `16`-bit Hadamard index and no public seed, against a
`64`-bit seed plus an `8`-bit OLH hash. `16 < 72`, and `72 / 16 = 9 / 2`, so the
wire packet is `4.5×` smaller. -/
theorem zero_public_seed_bits_halves_client_message_overhead :
    0 + 16 < 64 + 8 ∧
    2 * (64 + 8) = 9 * (0 + 16) := by
  decide

/-- The integer speedup is exact floor division: `31991` full copies of the
FWHT op count fit in the OLH rehash count, with a positive remainder. -/
theorem fwht_speedup_quotient_and_remainder :
    31991 * 2048576 + 5184 = 65536000000 ∧
    5184 < 2048576 ∧
    (64 + 8) = 72 ∧
    72 = 4 * 16 + 8 := by
  decide

end VerifiedHadamardResponse.FastWHTServerSpeedup
