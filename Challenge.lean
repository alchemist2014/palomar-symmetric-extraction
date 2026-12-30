module

public import Mathlib

@[expose] public section

/-!
# A sharp difference threshold for generalized Sidon subsets of symmetric sets

For a finite set `A` of integers, `starts A d` counts the pairs at positive difference
`d` and `half B t` counts the unordered pairs of `B` with sum `t` (a diagonal once).
The statements below are Theorem 1.1 of the paper and its fiber corollary: if
`F = s - F` and every positive difference occurs at most `2*g+1` times with `g >= 1`,
the largest `B₂[g]` subset of `F` has `min (|F|, |F|/2 + g)` elements, and the same
formula holds inside any fiber `A ∩ (s - A)`.
-/

namespace SidonReflection
open Finset

def fiber (A : Finset ℤ) (s : ℤ) : Finset ℤ := A.filter (fun x => s-x ∈ A)
def half (A : Finset ℤ) (s : ℤ) : Finset ℤ := (fiber A s).filter (fun x => 2*x ≤ s)
def starts (A : Finset ℤ) (d : ℤ) : Finset ℤ := A.filter (fun x => x+d ∈ A)

end SidonReflection

namespace SymmetricExtraction
open Finset SidonReflection

theorem optimum (F : Finset ℤ) (s : ℤ) (g : ℕ) (hg : 1 ≤ g)
    (sym : ∀ x ∈ F, s-x ∈ F)
    (cap : ∀ d : ℤ, 0 < d → (starts F d).card ≤ 2*g+1) :
    IsGreatest {k : ℕ | ∃ B ⊆ F, (∀ t, (half B t).card ≤ g) ∧ B.card=k}
      (min F.card (F.card/2+g)) := by
  sorry

theorem on_fiber (A : Finset ℤ) (s : ℤ) (g : ℕ) (hg : 1 ≤ g)
    (cap : ∀ d : ℤ, 0 < d → (starts A d).card ≤ 2*g+1) :
    IsGreatest {k : ℕ | ∃ B ⊆ fiber A s, (∀ t, (half B t).card ≤ g) ∧ B.card=k}
      (min (fiber A s).card ((fiber A s).card/2+g)) := by
  sorry

end SymmetricExtraction
