import Mathlib

open scoped BigOperators ComplexOrder MatrixOrder Matrix

/-- Partial transpose on the second factor of the fixed product basis. -/
def AlsingBirrittellaSandwichTarget.partialTranspose {A B : Type*}
    (ρ : Matrix (A × B) (A × B) ℂ) : Matrix (A × B) (A × B) ℂ :=
  fun x y => ρ (x.1, y.2) (y.1, x.2)

/-- The trace norm is the real trace of the positive square root of Aᴴ * A. -/
noncomputable def AlsingBirrittellaSandwichTarget.traceNorm {m n R : Type*}
    [Fintype m] [Fintype n] [RCLike R] (A : Matrix m n R) : ℝ :=
  open Classical in
  RCLike.re (CFC.sqrt (Aᴴ * A)).trace

/-- Density matrix of the specified pure-state ensemble. -/
noncomputable def AlsingBirrittellaSandwichTarget.ensembleState {d K : ℕ}
    (p : Fin K → ℝ) (C : Fin K → Matrix (Fin d) (Fin d) ℂ) :
    Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ :=
  ∑ i, (p i : ℂ) • Matrix.vecMulVec (Function.uncurry (C i)) (star (Function.uncurry (C i)))

noncomputable def AlsingBirrittellaSandwichTarget.exactLogNegativity {d : ℕ}
    (ρ : Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ) : ℝ :=
  Real.logb 2 (AlsingBirrittellaSandwichTarget.traceNorm
    (AlsingBirrittellaSandwichTarget.partialTranspose ρ))

/-- Equations (11a) and (11b) for a pure amplitude matrix. -/
noncomputable def AlsingBirrittellaSandwichTarget.pureApproxNegativity {d : ℕ}
    (C : Matrix (Fin d) (Fin d) ℂ) : ℝ :=
  (1 / 2) * ∑ n, ∑ m, if m = n then 0 else ‖C n n * C m m - C n m * C m n‖

noncomputable def AlsingBirrittellaSandwichTarget.pureApproxLogNegativity {d : ℕ}
    (C : Matrix (Fin d) (Fin d) ℂ) : ℝ :=
  Real.logb 2 (1 + 2 * AlsingBirrittellaSandwichTarget.pureApproxNegativity C)

/-- Equations (17b) and (17c) for the mixed-state density matrix. -/
noncomputable def AlsingBirrittellaSandwichTarget.mixedApproxNegativity {d : ℕ}
    (ρ : Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ) : ℝ :=
  (1 / 2) * ∑ n, ∑ m, if m = n then 0 else ‖ρ (n, n) (m, m) - ρ (n, m) (m, n)‖

noncomputable def AlsingBirrittellaSandwichTarget.mixedApproxLogNegativity {d : ℕ}
    (ρ : Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ) : ℝ :=
  Real.logb 2 (1 + 2 * AlsingBirrittellaSandwichTarget.mixedApproxNegativity ρ)

/-- Equation (22) and its upper equality for real positive Hermitian amplitudes. -/
def wishpool_target_prop : Prop :=
  ∀ (d K : ℕ) (p : Fin K → ℝ) (C : Fin K → Matrix (Fin d) (Fin d) ℂ),
    (∀ i, 0 ≤ p i) → ∑ i, p i = 1 →
    (∀ i, (C i).PosSemidef ∧ (C i * (C i)ᴴ).trace = 1) →
      (∑ i, p i * AlsingBirrittellaSandwichTarget.pureApproxLogNegativity (C i) ≤
          AlsingBirrittellaSandwichTarget.exactLogNegativity
            (AlsingBirrittellaSandwichTarget.ensembleState p C) ∧
        AlsingBirrittellaSandwichTarget.exactLogNegativity
            (AlsingBirrittellaSandwichTarget.ensembleState p C) ≤
          AlsingBirrittellaSandwichTarget.mixedApproxLogNegativity
            (AlsingBirrittellaSandwichTarget.ensembleState p C)) ∧
      ((∀ i, (C i)ᵀ = C i) →
        AlsingBirrittellaSandwichTarget.exactLogNegativity
            (AlsingBirrittellaSandwichTarget.ensembleState p C) =
          AlsingBirrittellaSandwichTarget.mixedApproxLogNegativity
            (AlsingBirrittellaSandwichTarget.ensembleState p C))
