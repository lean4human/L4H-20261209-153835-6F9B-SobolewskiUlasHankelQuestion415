import Mathlib

/-- The number of ones in the binary expansion of a natural number. -/
def sobolewskiUlasBinaryDigitSum (n : ℕ) : ℕ :=
  (Nat.digits 2 n).sum

/-- The integer Hankel determinant H(m, 1) of the binary digit-sum sequence. -/
noncomputable def sobolewskiUlasBinaryHankelDet (m : ℕ) : ℤ :=
  Matrix.det
    ((fun i j => (sobolewskiUlasBinaryDigitSum (i.val + j.val) : ℤ)) :
      Matrix (Fin m) (Fin m) ℤ)

/-- A finite 2-kernel is the standard characterization of 2-automaticity. -/
def sobolewskiUlasHasFiniteTwoKernel (a : ℕ → ℤ) : Prop :=
  Set.Finite {b : ℕ → ℤ | ∃ e r : ℕ, r < 2 ^ e ∧ b = (fun n => a (2 ^ e * n + r))}

/-- Sobolewski–Ulas, arXiv:2607.09376v1, Question 4.15. -/
def wishpool_target_prop : Prop :=
  ∀ k : ℕ, 1 ≤ k →
    sobolewskiUlasHasFiniteTwoKernel
      (fun n => sobolewskiUlasBinaryHankelDet (n + 1) % ((2 : ℤ) ^ k))
