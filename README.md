# A sharp difference threshold for generalized Sidon subsets of symmetric sets

For a finite set `F` of integers with `F = s - F` and every positive difference occurring at most `2g + 1` times, Lean 4 proofs of:

- `optimum`: for `g >= 1`, the largest `B₂[g]` subset of `F` has `min(|F|, |F|/2 + g)` elements, where a `B₂[g]` set has at most `g` unordered representations of every sum (a diagonal counts once) and `starts F d` counts the pairs at difference `d > 0`.
- `on_fiber`: the same formula holds for the largest `B₂[g]` subset of any fiber `A ∩ (s - A)` of a set `A` with the same difference cap.

Theorem 1.2 of the paper (symmetric sets at difference cap `2g + 2` whose largest `B₂[g]` subset is `o(n)`, with the `g = 1` bound `O(n^(5/6) (log n)^(1/6))`), the comparison lower bound of the paper's Section 4, and the cap-four example are written proofs with finite checks outside Lean; the cap-four failure example in `Solution.lean` (`half_can_fail_at_four`) is a different, smaller set.

## Prior work

The extraction question for sets with at most two representations of each difference is the Sárközy–Sós problem. The paper credits the earlier bounded-difference manuscript (Zenodo 10.5281/zenodo.24765948), which gives a finite implementation and the Sidon exponent `5/6`; Lewko–Lewko for obstructions to positive-density extraction without symmetry; Saxton–Thomason's container method; and Kohayakawa–Lee–Rödl–Samotij for the sparse random Sidon theorem. Priority for the exact formula at the odd cap `2g + 1` is unconfirmed.

## Files

- `Challenge.lean` - definitions (`fiber`, `half`, `starts`) and the two statements (with deliberate `sorry`).
- `Solution.lean` - the proofs; the source file of the paper's Lean development.
- `comparator.json`, `formalization.yaml`, `lean-toolchain`, `lakefile.toml`,
  `lake-manifest.json`, `LICENSE` (Apache-2.0).

## How to check

    lake build Challenge Solution

`#print axioms` reports only `propext`, `Classical.choice`, `Quot.sound`.

## Authorship and disclosure

The proofs and their Lean formalization were produced by OpenAI Codex (GPT-6), directed by
Jamar Johnson (GitHub alchemist2014), 2026-12-12.
The author directed the work; the Lean build and the axioms were checked by automated tools.
Correctness rests on the Lean kernel check, not on the model.

Paper: https://alchemist2014.github.io/papers/a-sharp-difference-threshold-for-generalized-sidon-subsets-of/ (DOI: https://doi.org/10.5281/zenodo.25128415)
