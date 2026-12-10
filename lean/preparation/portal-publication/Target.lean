import Mathlib

open scoped BigOperators

def wishpool_target_prop : Prop :=
  ∀ (r : Fin 4 → ℕ), (∀ i, 0 < r i) → Finset.univ.gcd r = 1 →
    (∑ i, (1 / r i : ℚ)) ^ 2 = 3 * (∑ i, (1 / r i : ℚ) ^ 2) →
    ∀ (p : ℕ), p.Prime → p % 3 = 1 →
      ∀ (k : ℕ), 0 < k → ∀ (i : Fin 4), p ^ k ∣ r i →
        (Finset.univ.filter fun j => j ≠ i ∧ p ^ k ∣ r j).card = 1 ∨
        (Finset.univ.filter fun j => j ≠ i ∧ p ^ k ∣ r j).card = 2
