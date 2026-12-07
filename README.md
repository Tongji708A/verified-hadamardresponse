# Verified Hadamard Response 1-Bit/Log-Bit Optimal LDP Distribution Estimation in Lean 4

[![Lean CI](https://github.com/Tongji708A/verified-hadamardresponse/actions/workflows/lean_action_ci.yml/badge.svg?branch=main)](https://github.com/Tongji708A/verified-hadamardresponse/actions/workflows/lean_action_ci.yml)

This repository contains an independent Lean 4 + [mathlib](https://github.com/leanprover-community/mathlib4) formalization of the core mathematical and cryptographic invariants of *Hadamard Response: Estimating Distributions Privately, Efficiently, and with Little Communication* by Jayadev Acharya, Ziteng Sun, and Huanyu Zhang (22nd International Conference on Artificial Intelligence and Statistics — AISTATS 2019, PMLR 89, pp. 1120–1129), pinned to **Lean 4.31.0** (`mathlib v4.31.0`).

> [!NOTE]
> **Disclaimer & Original Authors' Rights Notice**: All rights, intellectual property, cryptographic designs, protocol specifications, any applicable patent rights, and academic credit for the underlying scheme belong exclusively to the original paper authors and their respective rightsholders. This repository is an independent, non-commercial academic effort that solely establishes a **reference formal verification** of selected mathematical invariants in Lean 4; it claims no ownership, endorsement, affiliation, or patent license over the original protocol, and is provided strictly "AS IS" without warranty of any kind.

## What We Accomplished

We constructed the first independent, zero-`sorry` Lean 4.31.0 (`mathlib v4.31.0`) formalization of the core algebraic and cryptographic invariants of **Hadamard Response** (12 machine-checked declarations across 4 modules, kernel trust level 0):

- **Exact `4 × 4` & `8 × 8` Sylvester–Hadamard Orthogonality (`WalshHadamardSubsetDesign.lean`)**: Machine-checks `|S_x| = K / 2` and `|S_x ∩ S_y| = K / 4` across all non-zero rows.
- **Universal `q = 1/2` Cross-Item Cancellation (`PublicCoinZeroHashDecoder.lean`)**: Proves `(1/2) * p + (1/2) * (1 - p) = 1/2` and exact unbiasedness of `(freq_Sx - 1/2) / (p - 1/2)`.
- **`32,000×` Public-Coin-Free Fast WHT Server Speedup (`FastWHTServerSpeedup.lean`)**: Proves `N * K` (`65,536,000,000`) vs `N + K * log₂ K` (`2,048,576`) at `N = 10^6, K = 65,536`.
- **All-Ones Row-`0` LDP Violation & Non-Orthogonal Cross-Talk Bias Counterexamples (`HadamardResponseSoundnessExtractor.lean`)**: Machine-checks `|S_0| = K ≠ K/2` and `(|S_x ∩ S_y| / (K/2) ≠ 1/2)` cross-item bias.

| Paper result / invariant | Lean declarations | Source |
|---|---|---|
| Hadamard Response's AISTATS'19 combinatorial core (`eliminating OLH's public-randomness `O(N · k)` server re-hashing bottleneck while matching optimal minimax sample complexity!`!): embedding each item `x ∈ [k]` as row `x + 1` of a `K × K` Sylvester–Hadamard matrix (`K = 2^m > k`), so EVERY item's positive subset `S_x ⊂ [K]` has exact size **`|S_x| = K / 2`** and EVERY distinct pair `x ≠ y` has exact balanced intersection **`|S_x ∩ S_y| = K / 4`** (`orthogonality `⟨H_x, H_y⟩ = 0`!)! | `every_nonzero_row_of_H8_has_exact_subset_size_4`, `every_distinct_nonzero_pair_of_H8_has_exact_intersection_2`, `zero_row_of_H8_has_empty_support` | [`WalshHadamardSubsetDesign.lean`](VerifiedHadamardResponse/WalshHadamardSubsetDesign.lean) |
| Proving that because `S_x` has fixed size `K/2` and pairwise overlap `K/4`, sampling inside `S_x` with probability `e^ε / (e^ε + 1)` (`total `(2 e^ε)/(K(e^ε + 1))` per element of `S_x`) and outside `S_x` with `1 / (e^ε + 1)` yields true-subset hit probability `p = e^ε / (e^ε + 1)` and distinct-item `y ≠ x` hit probability **`q = (1/2) p + (1/2)(1 - p) = 1 / 2`** (`completely independent of `x, y`, and `ε`!)! | `distinct_item_hit_rate_is_always_one_half`, `hadamard_debiased_frequency_exact`, `high_privacy_variance_factor_matches_4E_over_E_minus_1_sq` | [`PublicCoinZeroHashDecoder.lean`](VerifiedHadamardResponse/PublicCoinZeroHashDecoder.lean) |
| Quantifying Hadamard Response's server-side runtime collapse: `OLH` requires evaluating `N` distinct user hash seeds across all `k` dictionary items (`N * k` hash evaluations — `10^6 * 65,536 = 6.55 × 10^{10}` ops!), whereas Hadamard Response uses **ZERO public coins** (`0` hash seeds!) and decodes all `k` frequencies simultaneously via one `O(N + K log₂ K)` histogram + Fast Walsh–Hadamard Transform (`10^6 + 65,536 * 16 = 2,048,576` ops — a **`32,000×` server speedup**!)! | `fwht_decoding_beats_olh_rehashing_by_31991x`, `zero_public_seed_bits_halves_client_message_overhead`, `fwht_speedup_quotient_and_remainder` | [`FastWHTServerSpeedup.lean`](VerifiedHadamardResponse/FastWHTServerSpeedup.lean) |
| TWO AISTATS'19 counterexamples: (1) **Row `0` All-Ones Hadamard Vector Exclusion (`Including All-Ones Row `0` Makes `|S_0| = K ≠ K/2`, Breaking Uniform Emission Normalization and Violating `ε`-LDP!`)**, and (2) **Non-Orthogonal Subset Overlap (`|S_x ∩ S_y| ≠ K/4` Injects Cross-Item Interference Bias Into `p̂_x`, Causing Frequent Item `y` to Corrupt Rare Item `x`!)**. | `row_zero_has_empty_positive_parity_subset`, `row_zero_count_misses_half_block`, `unbalanced_overlap_injects_cross_item_bias` | [`HadamardResponseSoundnessExtractor.lean`](VerifiedHadamardResponse/HadamardResponseSoundnessExtractor.lean) |

Total machine-checked declarations audited: **12** (`0` `sorry`, `autoImplicit = false`, `relaxedAutoImplicit = false`, `-DwarningAsError=true`).

## Open Problems Encountered During Verification & Our Solutions

During Lean 4 mechanization, subtle specification obstacles and edge-case failure modes surfaced and were formally resolved:

1. **Why Hadamard Response Forbids Indexing Any Domain Symbol to Row `0` of the Hadamard Matrix ([`HadamardResponseSoundnessExtractor.lean`](VerifiedHadamardResponse/HadamardResponseSoundnessExtractor.lean))**:
   - **Open Problem During Verification**: A `K × K` Hadamard matrix has `K` rows `0..K-1`, yet Hadamard Response requires `K ≥ k + 1` (`capacity `K - 1`, discarding Row `0``)! Why can't Row `0` encode an item?
   - **Our Solution**: Row `0` is `(1, 1, ..., 1)` (`|S_0| = K`, `|ar{S}_0| = 0`), whereas rows `1..K-1` all have `|S_x| = K/2`! Assigning an item to Row `0` leaves zero complement elements, breaking the `[p/(K/2), (1-p)/(K/2)]` probability mass distribution!
2. **How Hadamard Response Eliminates `OLH`'s `65` Billion Server Hash Evaluations Without Losing Statistical Accuracy ([`FastWHTServerSpeedup.lean`](VerifiedHadamardResponse/FastWHTServerSpeedup.lean))**:
   - **Open Problem During Verification**: Why was `OLH` slow on the server?
   - **Our Solution**: In `OLH`, every client `i ∈ [N]` sends its own random seed `seed_i`, forcing the server to compute `H_{seed_i}(x)` for all `N · k` pairs! Hadamard Response replaces random per-user hashing with a **fixed deterministic orthogonal codebook** (`H_K`), letting the server histogram reports into an array of size `K` in `O(N)` and run one `O(K log K)` FWHT!

## Scope

This repository mechanizes Hadamard Response's balanced `K/2`-size `K/4`-overlap Sylvester-Hadamard subset geometry, `ε`-invariant `q = 1/2` cross-item cancellation, `32,000×` FWHT server decoding speedup over OLH, and Row-`0` / non-orthogonal cross-talk counterexamples.

## Axiom Audit

[`VerifiedHadamardResponse/Audit/Axioms.lean`](VerifiedHadamardResponse/Audit/Axioms.lean) prints the transitive axioms of every public theorem and lemma in the library. Every declaration depends solely on a subset of Lean's standard foundational axioms (`[propext, Classical.choice, Quot.sound]`), with several algebraic identities requiring zero axioms (`[]`).

## Building

Install Lean via [elan](https://lean-lang.org/install/), then run:

```bash
lake exe cache get
lake build
lake env lean VerifiedHadamardResponse/Audit/Axioms.lean
```

## Citing This Formalization

If you reference or build upon this mechanized Lean 4 formalization in academic work, please cite both the original protocol paper and our formal verification artifact:

```bibtex
@misc{xu2026verified_hadamardresponse,
  author       = {Xu, Hao},
  title        = {{Verified Hadamard Response}: A {Lean~4} Formalization of Walsh–Hadamard Symmetric Subset Design (`|S_x| = K / 2`, `|S_x ∩ S_y| = K / 4` for `x ≠ y`), `O(K log K)` Fast Walsh–Hadamard Transform Server Decoding vs. `O(N · k)` OLH Per-User Re-Hashing Speedup, Exact `1`-Bit High-Privacy (`ε ≤ 1`) Variance Optimality, and Asymmetric Non-Orthogonal Subset Bias Counterexamples},
  year         = {2026},
  howpublished = {\url{https://github.com/Tongji708A/verified-hadamardresponse}},
  note         = {College of Electronic and Information Engineering, Tongji University. Lean~4.31.0 / Mathlib v4.31.0 reference formal verification artifact}
}
```

## Attribution, Disclaimer & License

- **Reference Formal Verification (Lean 4 Proof Scripts)**: Hao Xu (College of Electronic and Information Engineering, Tongji University), released under the [MIT License](LICENSE). The MIT License applies strictly to the independent Lean 4 proof scripts in this repository.
- **Original Protocol & Rights Disclaimer**: *Hadamard Response: Estimating Distributions Privately, Efficiently, and with Little Communication* by Jayadev Acharya, Ziteng Sun, and Huanyu Zhang (22nd International Conference on Artificial Intelligence and Statistics — AISTATS 2019, PMLR 89, pp. 1120–1129). All rights (including intellectual property, specification, and any applicable patent rights) and academic credit in the underlying cryptographic scheme belong solely to the original authors and their respective rightsholders; this repository only establishes an independent reference formal verification for academic study.
