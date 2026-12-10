import Mathlib.RingTheory.PowerSeries.Substitution

open PowerSeries

/-- The Jacobi theta series used in OEIS A378581. -/
noncomputable def hannaA378581Theta : PowerSeries ℤ := by
  classical
  exact mk fun n => if n = 0 then 1 else if IsSquare n then 2 else 0

/-- The normalized product substitution equation in OEIS A378581. -/
def hannaA378581IsGF (A : PowerSeries ℤ) : Prop :=
  constantCoeff A = 1 ∧ A.subst (X * A) = hannaA378581Theta

/-- Hanna's A378581 residue conjecture at all positive indices. -/
def wishpool_target_prop : Prop :=
  (∃ A : PowerSeries ℤ, hannaA378581IsGF A) ∧
    ∀ (A : PowerSeries ℤ), hannaA378581IsGF A →
      ∀ (n : ℕ), 0 < n →
        (coeff n A % 4 = 2 ↔ IsSquare n) ∧
          (coeff n A % 4 = 0 ↔ ¬ IsSquare n)
