# Proof: cellrenewal

## Specification

`run(renew(n₀, d, r, T), Tr)`: Tr = [n₀, …, n_T] with n_{t+1} = n_t − ⌊n_t·d/100⌋ + r.

## Proof

**Termination.** T decreases to 0.

**Monotone-orbit theorem.** f(n) = n − ⌊nd/100⌋ + r is nondecreasing for 0 ≤ d ≤ 100. Going from n to n+1 increases n by 1 and ⌊nd/100⌋ by at most 1. For a nondecreasing map, if n₁ ≥ n₀ then n₂ = f(n₁) ≥ f(n₀) = n₁, and by induction the whole orbit is nondecreasing. The case n₁ ≤ n₀ is symmetric. The `monotone_orbit` lemma checks this on all 200 trajectories.

**Non-negativity.** ⌊nd/100⌋ ≤ n, so n_{t+1} ≥ r ≥ 0.

**Determinism.** Cut at T = 0.

## Lemmas (machine-checked on all 200 pairs)

- `length`
- `monotone_orbit`
- `never_negative`

## Mechanical evidence

1. `run_tests.pl` checks that `run/2` gives exactly one answer for each of the 200 inputs, and that it equals the expected output. The expected outputs were computed from an independent reference specification, not from this code.
2. Every lemma above holds on all 200 pairs.
3. The runner prints `PROVED` only if both checks pass.
