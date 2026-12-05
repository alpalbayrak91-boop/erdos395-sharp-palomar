/-
Copyright 2026 Alp Albayrak. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Erdos395Sharp

@[expose] public section

/-!
# Erdős Problem 395: the $1/n$ bound is sharp, proved

The statement is that of `Challenge.lean`; the proof is in `Erdos395Sharp.Sharp`.
-/

namespace Erdos395

/--
The bound of $1/n$ in [erdős_395](https://www.erdosproblems.com/395) is the best possible, as
shown by taking $z_k=1$ for $1\leq k\leq n/2$ and $z_k=i$ otherwise.

This is `Erdos395.erdos_395.variants.sharp` of `google-deepmind/formal-conjectures`
(`FormalConjectures/ErdosProblems/395.lean`).
-/
theorem erdos_395.variants.sharp : ∃ C : ℝ, ∀ n : ℕ, 0 < n → ∃ z : Fin n → ℂ,
    (∀ i, ‖z i‖ = 1) ∧ (signedSumCount z √2 : ℝ) / 2 ^ n ≤ C / n :=
  Sharp.sharp_bound

end Erdos395
