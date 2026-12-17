import Mathlib

/--
Fixed-length finite-exception question from The Formal Conjectures Authors,
Erdos931.erdos_931.variants.additional_condition (lines 45–55 at commit
9bc65daced6ad17f08f3fada894af359ce75c38b).
-/
def wishpool_target_prop : Prop :=
  let primeDivisors (n k : ℕ) : Finset ℕ :=
    Nat.primeFactors ((Finset.Icc 1 k).prod (fun i => n + i))
  ∀ k₁ k₂ : ℕ, 3 ≤ k₂ → k₂ ≤ k₁ →
    Set.Finite {offsets : ℕ × ℕ |
      offsets.1 + k₁ ≤ offsets.2 ∧
      offsets.2 ≤ 2 * (offsets.1 + k₁) ∧
      primeDivisors offsets.1 k₁ = primeDivisors offsets.2 k₂}
