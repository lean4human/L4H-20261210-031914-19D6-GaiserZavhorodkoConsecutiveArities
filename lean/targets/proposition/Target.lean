import Mathlib.Data.Rat.Lemmas
import Mathlib.Algebra.BigOperators.Group.List.Basic

/-- Gaiser–Zavhorodko Open Problem 5.2 for consecutive arities with `ℓ ≥ 5`.
The least forcing endpoint is `3 * ℓ * (ℓ + 1)`. -/
def wishpool_target_prop : Prop :=
  let inColour (n : ℕ) (colour : ℕ → Bool) (b : Bool) (x : ℕ) : Prop :=
    0 < x ∧ x ≤ n ∧ colour x = b
  let forces (ℓ n : ℕ) : Prop :=
    ∀ colour : ℕ → Bool,
      (∃ (x : List ℕ) (y : ℕ), x.length = ℓ + 1 ∧ x.sum = y ∧
        (∀ a ∈ x, inColour n colour true a) ∧ inColour n colour true y) ∨
      (∃ (u : List ℕ) (v : ℕ), u.length = ℓ ∧
        (u.map fun d : ℕ => (1 : ℚ) / d).sum = (1 : ℚ) / v ∧
        (∀ d ∈ u, inColour n colour false d) ∧ inColour n colour false v)
  ∀ ℓ : ℕ, 5 ≤ ℓ →
    forces ℓ (3 * ℓ * (ℓ + 1)) ∧
      ∀ n < 3 * ℓ * (ℓ + 1), ¬ forces ℓ n
