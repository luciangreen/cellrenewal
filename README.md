# cellrenewal

Cell-population renewal dynamics

Iterates a cell-population model in which d% of cells (floored) die each period and R new cells are made. It returns the whole trajectory. This is the kind of simple model used to reason about renewal keeping a body steady.

Based on: Immortality, Medicine

## Usage

```prolog
?- consult('cellrenewal.pl').

?- run(renew(0,10,0,3), Out).
Out = [0,0,0,0].

?- run(renew(1000,10,100,4), Out).
Out = [1000,1000,1000,1000,1000].

?- run(renew(500,20,100,2), Out).
Out = [500,500,500].

```

## Tests and proof

```
swipl run_tests.pl
```

Runs the 200 input/output pairs in `io.pl`, checking that each answer is correct and is the only answer, then checks the lemmas in `lemmas.pl` on every pair. See `PROOF.md` for the correctness and termination proof.

## Files

- `cellrenewal.pl` — the program (`run/2` is the entry point)
- `io.pl` — 200 input/output pairs
- `lemmas.pl` — machine-checked lemmas
- `run_tests.pl` — test and lemma runner
- `PROOF.md` — proof of correctness and termination
