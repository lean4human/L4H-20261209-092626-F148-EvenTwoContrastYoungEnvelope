import Mathlib.Analysis.Matrix.Order

open Matrix
open scoped ComplexOrder MatrixOrder

/-- Michelson contrast for a nonzero positive semidefinite matrix. -/
noncomputable def youngMichelsonContrast {n : ℕ} (T : Matrix (Fin n) (Fin n) ℂ) : ℝ :=
  (sSup (spectrum ℝ T) - sInf (spectrum ℝ T)) /
    (sSup (spectrum ℝ T) + sInf (spectrum ℝ T))

/-- Relative violations of item 8 for triples with the prescribed contrasts. -/
def youngTwoContrastValues (n : ℕ) (δ η : ℝ) : Set ℝ :=
  {v | ∃ (ρ A B : Matrix (Fin n) (Fin n) ℂ),
    ρ.PosDef ∧ A ≠ 0 ∧ B ≠ 0 ∧
    youngMichelsonContrast ρ = δ ∧
    youngMichelsonContrast (CFC.abs A) = η ∧
    youngMichelsonContrast (CFC.abs B) = η ∧
    0 < ((ρ * (Aᴴ * A)).trace.re + (ρ * (Bᴴ * B)).trace.re) / 2 ∧
    v = ((ρ * CFC.abs (A * Bᴴ)).trace.re -
          ((ρ * (Aᴴ * A)).trace.re + (ρ * (Bᴴ * B)).trace.re) / 2) /
        (((ρ * (Aᴴ * A)).trace.re + (ρ * (Bᴴ * B)).trace.re) / 2)}

/-- Abed–Nikolaeva–Novikov, Conjecture 11.1, final clause. -/
def wishpool_target_prop : Prop :=
  ∀ (r : ℕ), 1 ≤ r →
    ∀ (δ : ℝ), 0 ≤ δ → δ < 1 →
      ∀ (η : ℝ), 0 ≤ η → η ≤ 1 →
        (youngTwoContrastValues (2 * r) δ η).Nonempty ∧
        BddAbove (youngTwoContrastValues (2 * r) δ η) ∧
        sSup (youngTwoContrastValues (2 * r) δ η) = 4 * δ * η / (1 + η ^ 2 - 2 * δ * η)
