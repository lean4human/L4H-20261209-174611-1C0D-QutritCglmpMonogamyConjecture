import Mathlib

open Matrix
open scoped Kronecker ComplexOrder

abbrev CglmpQutritPair := Matrix (Fin 3 × Fin 3) (Fin 3 × Fin 3) ℂ

abbrev CglmpQutritTriple :=
  Matrix (Fin 3 × Fin 3 × Fin 3) (Fin 3 × Fin 3 × Fin 3) ℂ

abbrev CglmpQutritAngles := (Fin 2 → Fin 3 → ℝ) × (Fin 2 → Fin 3 → ℝ)

noncomputable def cglmpRootOfUnity : ℂ := Complex.exp (2 * Real.pi * Complex.I / 3)

/-- The three-dimensional discrete Fourier transform. -/
noncomputable def cglmpFourier : Matrix (Fin 3) (Fin 3) ℂ :=
  fun j k => cglmpRootOfUnity ^ (j.val * k.val) / (Real.sqrt 3 : ℂ)

/-- The diagonal phase matrix of equation (5). -/
noncomputable def cglmpPhase (φ : Fin 3 → ℝ) : Matrix (Fin 3) (Fin 3) ℂ :=
  diagonal fun j => Complex.exp (-(Complex.I * (φ j : ℂ)))

/-- The Born probability of one joint outcome, as in equation (6). -/
noncomputable def cglmpJointProb (ρ : CglmpQutritPair)
    (A B : Matrix (Fin 3) (Fin 3) ℂ) (j k : Fin 3) : ℝ :=
  (trace ((single j j 1 ⊗ₖ single k k 1) * (A ⊗ₖ B) * ρ * (Aᴴ ⊗ₖ Bᴴ))).re

noncomputable def cglmpEventProb (ρ : CglmpQutritPair)
    (A B : Matrix (Fin 3) (Fin 3) ℂ) (E : Fin 3 → Fin 3 → Prop) [DecidableRel E] : ℝ :=
  ∑ a, ∑ b, if E a b then cglmpJointProb ρ A B a b else 0

/-- Equation (4), with outcome arithmetic in Fin 3. -/
noncomputable def cglmpExpression (ρ : CglmpQutritPair)
    (A₁ A₂ B₁ B₂ : Matrix (Fin 3) (Fin 3) ℂ) : ℝ :=
  cglmpEventProb ρ A₁ B₁ (fun a b => a = b) +
    cglmpEventProb ρ A₂ B₁ (fun a b => b = a + 1) +
    cglmpEventProb ρ A₂ B₂ (fun a b => a = b) +
    cglmpEventProb ρ A₁ B₂ (fun a b => b = a) -
    cglmpEventProb ρ A₁ B₁ (fun a b => a = b - 1) -
    cglmpEventProb ρ A₂ B₁ (fun a b => b = a) -
    cglmpEventProb ρ A₂ B₂ (fun a b => a = b - 1) -
    cglmpEventProb ρ A₁ B₂ (fun a b => b = a - 1)

noncomputable def cglmpAtAngles (ρ : CglmpQutritPair) (θ : CglmpQutritAngles) : ℝ :=
  cglmpExpression ρ (cglmpFourier * cglmpPhase (θ.1 0)) (cglmpFourier * cglmpPhase (θ.1 1))
    (cglmpFourierᴴ * cglmpPhase (θ.2 0)) (cglmpFourierᴴ * cglmpPhase (θ.2 1))

/-- The maximum over the twelve real angles in equation (7). -/
def IsQutritCglmpMaximum (ρ : CglmpQutritPair) (b : ℝ) : Prop :=
  IsGreatest (Set.range (cglmpAtAngles ρ)) b

noncomputable def cglmpMarginalAB (ρ : CglmpQutritTriple) : CglmpQutritPair :=
  fun x y => ∑ c : Fin 3, ρ (x.1, x.2, c) (y.1, y.2, c)

noncomputable def cglmpMarginalBC (ρ : CglmpQutritTriple) : CglmpQutritPair :=
  fun x y => ∑ a : Fin 3, ρ (a, x.1, x.2) (a, y.1, y.2)

noncomputable def cglmpMarginalAC (ρ : CglmpQutritTriple) : CglmpQutritPair :=
  fun x y => ∑ b : Fin 3, ρ (x.1, b, x.2) (y.1, b, y.2)

/-- The qutrit CGLMP monogamy conjecture in Section V, including equation (35). -/
def wishpool_target_prop : Prop :=
  ∀ ρ : CglmpQutritTriple, ρ.PosSemidef → ρ.trace = 1 →
    ∀ bAB bBC bAC : ℝ,
      IsQutritCglmpMaximum (cglmpMarginalAB ρ) bAB →
      IsQutritCglmpMaximum (cglmpMarginalBC ρ) bBC →
      IsQutritCglmpMaximum (cglmpMarginalAC ρ) bAC →
      (2 < bAB → bBC ≤ 2 ∧ bAC ≤ 2) ∧ (2 < bBC → bAC ≤ 2)
