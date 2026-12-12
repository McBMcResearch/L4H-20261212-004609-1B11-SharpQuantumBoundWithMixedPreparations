import Mathlib

def wishpool_target_prop : Prop :=
  let positive := fun (d : ℕ) (A : Matrix (Fin d) (Fin d) ℂ) =>
    (∀ i j, A i j = star (A j i)) ∧
      ∀ v : Fin d → ℂ,
        0 ≤ Complex.re (Finset.sum Finset.univ (fun i =>
          star (v i) * Finset.sum Finset.univ (fun j => A i j * v j)))
  let povm := fun (d : ℕ) (E : ZMod 3 → Matrix (Fin d) (Fin d) ℂ) =>
    (∀ b, positive d (E b)) ∧
      Finset.sum Finset.univ E = (1 : Matrix (Fin d) (Fin d) ℂ)
  let fibreSum := fun (d : ℕ) (ρ : ZMod 3 × ZMod 3 → Matrix (Fin d) (Fin d) ℂ)
      (a k : ZMod 3) =>
    Finset.sum ((Finset.univ : Finset (ZMod 3 × ZMod 3)).filter
      (fun x => x.1 + a * x.2 = k)) ρ
  let score := fun (d : ℕ) (ρ : ZMod 3 × ZMod 3 → Matrix (Fin d) (Fin d) ℂ)
      (E₁ E₂ : ZMod 3 → Matrix (Fin d) (Fin d) ℂ) =>
    (1 / 18 : ℝ) * Finset.sum Finset.univ (fun x =>
      Complex.re (Matrix.trace (ρ x * E₁ x.1)) +
      Complex.re (Matrix.trace (ρ x * E₂ x.2)))
  let feasibleScores : Set ℝ := {s |
    ∃ (d : ℕ) (ρ : ZMod 3 × ZMod 3 → Matrix (Fin d) (Fin d) ℂ)
      (E₁ E₂ : ZMod 3 → Matrix (Fin d) (Fin d) ℂ),
      0 < d ∧
      (∀ x, positive d (ρ x) ∧ Matrix.trace (ρ x) = 1) ∧
      povm d E₁ ∧ povm d E₂ ∧
      (∀ (a k : ZMod 3), (a = 1 ∨ a = 2) →
        fibreSum d ρ a k = fibreSum d ρ a 0) ∧
      s = score d ρ E₁ E₂ }
  ∃ bound : ℝ,
    (∀ s ∈ feasibleScores, s ≤ bound) ∧
    ∀ ε : ℝ, 0 < ε → ∃ s ∈ feasibleScores, bound - ε < s
