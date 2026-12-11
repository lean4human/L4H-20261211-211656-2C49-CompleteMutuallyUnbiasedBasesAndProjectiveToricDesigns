import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) (hd : 0 < d),
    (¬ ∃ p k : ℕ, Nat.Prime p ∧ 0 < k ∧ d = p ^ k) →
    let completeMubs : Prop :=
      ∃ vectors : Fin (d * (d + 1)) → Fin d → ℂ,
        (∀ a, Finset.univ.sum (fun j : Fin d => Complex.normSq (vectors a j)) = 1) ∧
        (∀ a b, a ≠ b →
          let overlap : ℝ := Complex.normSq
            (Finset.univ.sum fun j : Fin d => star (vectors a j) * vectors b j)
          overlap ≠ 1 ∧ (overlap = 0 ∨ overlap = 1 / (d : ℝ)))
    let nonSubgroupDesign : Prop :=
      ∃ X : Finset (Fin d → Real.Angle),
        X.card = d ^ 2 ∧
        (∀ x ∈ X, x ⟨0, hd⟩ = 0) ∧
        (∀ a₁ a₂ b₁ b₂ : Fin d,
          let moment : ℂ := X.sum fun x =>
            (Real.Angle.toCircle (x a₁ + x a₂ - x b₁ - x b₂) : ℂ)
          let matching : Prop := (a₁ = b₁ ∧ a₂ = b₂) ∨ (a₁ = b₂ ∧ a₂ = b₁)
          (matching → moment = (X.card : ℂ)) ∧ (¬ matching → moment = 0)) ∧
        ¬ ∃ H : AddSubgroup (Fin d → Real.Angle),
          (H : Set (Fin d → Real.Angle)) = (X : Set (Fin d → Real.Angle))
    completeMubs ↔ nonSubgroupDesign
