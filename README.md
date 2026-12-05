# Erdős Problem 395: the $1/n$ bound is sharp, in Lean 4

[Erdős Problem 395](https://www.erdosproblems.com/395) asks whether, for unit complex numbers
$z_1, \ldots, z_n$ and uniformly random signs $\epsilon_i \in \{-1, 1\}$,

$$\Pr\Big[\,\big|\epsilon_1 z_1 + \cdots + \epsilon_n z_n\big| \le \sqrt 2\,\Big] \gg \frac1n .$$

He, Juškevičius, Narayanan and Spiro proved that it does. This repository contains a
machine-checked proof that the bound $1/n$ cannot be improved: with $z_k = 1$ for
$k \le \lfloor n/2 \rfloor$ and $z_k = i$ otherwise, the probability is at most $8/n$.

The statement is `Erdos395.erdos_395.variants.sharp` of
[google-deepmind/formal-conjectures](https://github.com/google-deepmind/formal-conjectures/blob/4cd9f908559b43f5c381bd90efdee87d94377ad2/FormalConjectures/ErdosProblems/395.lean),
where it is stated without proof. The definition `signedSumCount` and the statement are copied
verbatim.

## Layout

- `Challenge.lean`: the definition and the statement, with `sorry`. This is the part to audit.
- `Solution.lean`: the same statement, proved.
- `Erdos395Sharp/Defs.lean`: the definition, with the same imports as `Challenge.lean`.
- `Erdos395Sharp/Sharp.lean`: the argument.
- `comparator.json`, `formalization.yaml`: [Palomar](https://palomar-registry.org/) metadata.

## The argument

If $|\sum_j \epsilon_j z_j| \le \sqrt 2$, the real part is a sum of $m = \lfloor n/2 \rfloor$
signs and the imaginary part a sum of $k = n - m$ signs, and the squares of these two integers
add up to at most $2$, so each lies in $\{-1, 0, 1\}$. Hence the number of good sign patterns is
at most $B_m B_k$, where $B_m$ counts sign vectors of length $m$ with sum in $\{-1,0,1\}$.
By an elementary central binomial estimate, $(2a+1)\binom{2a}{a}^2 \le 4^{2a}$, so
$(m+1) B_m^2 \le 4 \cdot 4^m$, and therefore $n \cdot \#\{\text{good}\} \le 8 \cdot 2^n$.

## Checking

```text
lake exe cache get
lake build
./scripts/verify-comparator.sh
```

Lean `v4.37.0-rc1`, Mathlib pinned in `lake-manifest.json`. The theorem depends only on
`propext`, `Classical.choice` and `Quot.sound`.

## Provenance and disclosure

The proof was written by AI agents and checked by Lean; no human edited the Lean source, and no
human has reviewed the mathematics line by line. It was first written for formal-conjectures
(pull request google-deepmind/formal-conjectures#9290) and moved here, unchanged apart from
the theorem's name in `Erdos395Sharp/Sharp.lean`, because long proofs are kept outside that
repository. Details are in `formalization.yaml`.

Palomar submissions go through <https://submit.palomar-registry.org/>.

## References

- X. He, T. Juškevičius, B. Narayanan, S. Spiro, *The Reverse Littlewood–Offord problem of
  Erdős*, arXiv:2408.11034 (2024).
- W. Carnielli, P. K. Carolino, *Adjusting a conjecture of Erdős*, Contrib. Discrete Math.
  (2011), 154–159.
- P. Erdős, *On a lemma of Littlewood and Offord*, Bull. Amer. Math. Soc. (1945), 898–902.
