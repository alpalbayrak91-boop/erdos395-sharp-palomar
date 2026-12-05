/-
Copyright 2026 Alp Albayrak. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Tactic

@[expose] public section

/-!
# Erdős Problem 395: the $1/n$ bound is sharp

For unit complex numbers $z_1,\ldots,z_n$, Erdős Problem 395
([erdosproblems.com/395](https://www.erdosproblems.com/395)) asks whether the probability that
$\lvert \epsilon_1z_1+\cdots+\epsilon_nz_n\rvert \leq \sqrt{2}$, for uniformly random signs
$\epsilon_i \in \{-1,1\}$, is $\gg 1/n$. He, Juškevičius, Narayanan and Spiro proved that it is.
The statement below says that $1/n$ cannot be improved: taking $z_k = 1$ for $k \le n/2$ and
$z_k = i$ otherwise, the probability is $\ll 1/n$.

The definition `signedSumCount` and the statement are copied verbatim from
`FormalConjectures/ErdosProblems/395.lean` in `google-deepmind/formal-conjectures`. They use only
Mathlib notions.
-/

namespace Erdos395

/-- The number of sign patterns $\epsilon \in \{-1,1\}^n$ with
$\lvert \epsilon_1z_1+\cdots+\epsilon_nz_n\rvert \leq r$. -/
noncomputable def signedSumCount {n : ℕ} (z : Fin n → ℂ) (r : ℝ) : ℕ :=
  {ε : Fin n → ℤ | (∀ i, ε i = -1 ∨ ε i = 1) ∧ ‖∑ i, (ε i : ℂ) * z i‖ ≤ r}.ncard

/--
The bound of $1/n$ in [erdős_395](https://www.erdosproblems.com/395) is the best possible, as
shown by taking $z_k=1$ for $1\leq k\leq n/2$ and $z_k=i$ otherwise.

This is `Erdos395.erdos_395.variants.sharp` of `google-deepmind/formal-conjectures`
(`FormalConjectures/ErdosProblems/395.lean`).
-/
theorem erdos_395.variants.sharp : ∃ C : ℝ, ∀ n : ℕ, 0 < n → ∃ z : Fin n → ℂ,
    (∀ i, ‖z i‖ = 1) ∧ (signedSumCount z √2 : ℝ) / 2 ^ n ≤ C / n := by
  sorry

end Erdos395
