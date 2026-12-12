import Mathlib

def wishpool_target_prop : Prop :=
  let abundancy : ℕ → ℚ := fun m =>
    (m.divisors.sum (fun d => (d : ℚ))) / (m : ℚ)
  let j : ℕ → ℚ := fun e => abundancy (2 ^ e - 1)
  let isRecord : ℕ → Prop := fun e =>
    0 < e ∧ ∀ i : ℕ, 0 < i → i < e → j i < j e
  ∀ p : ℕ, Nat.Prime p → Odd p →
    ∀ N : ℕ, ∃ e : ℕ, N < e ∧ isRecord e ∧ p ∣ e
