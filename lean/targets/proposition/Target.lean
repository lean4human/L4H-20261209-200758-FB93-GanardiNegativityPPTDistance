import Mathlib.Analysis.Matrix.Order
import Mathlib.Analysis.Matrix.PosDef
import Mathlib.Analysis.SpecialFunctions.ContinuousFunctionalCalculus.Abs

open Matrix
open scoped ComplexOrder MatrixOrder

/-- Partial transposition in the computational basis of the second factor. -/
def GanardiPPTDistance.partialTransposeB {dA dB : ℕ}
    (A : Matrix (Fin dA × Fin dB) (Fin dA × Fin dB) ℂ) :
    Matrix (Fin dA × Fin dB) (Fin dA × Fin dB) ℂ :=
  fun (i, j) (k, l) => A (i, l) (k, j)

/-- A density matrix is positive semidefinite and has trace one. -/
def GanardiPPTDistance.IsDensity {dA dB : ℕ}
    (A : Matrix (Fin dA × Fin dB) (Fin dA × Fin dB) ℂ) : Prop :=
  A.PosSemidef ∧ A.trace = 1

/-- The trace norm is the real trace of the positive square root of Aᴴ * A. -/
noncomputable def GanardiPPTDistance.traceNorm {dA dB : ℕ}
    (A : Matrix (Fin dA × Fin dB) (Fin dA × Fin dB) ℂ) : ℝ :=
  open MatrixOrder in
  RCLike.re (CFC.sqrt (Aᴴ * A)).trace

/-- Conjecture 1 for arbitrary finite local dimensions. -/
def wishpool_target_prop : Prop :=
  ∀ (dA dB : ℕ) (ρ : Matrix (Fin dA × Fin dB) (Fin dA × Fin dB) ℂ),
    GanardiPPTDistance.IsDensity ρ →
    sInf {t : ℝ | ∃ σ : Matrix (Fin dA × Fin dB) (Fin dA × Fin dB) ℂ,
        GanardiPPTDistance.IsDensity σ ∧
        (GanardiPPTDistance.partialTransposeB σ).PosSemidef ∧
        t = GanardiPPTDistance.traceNorm
          (GanardiPPTDistance.partialTransposeB ρ -
            GanardiPPTDistance.partialTransposeB σ) / 2} =
      (GanardiPPTDistance.traceNorm (GanardiPPTDistance.partialTransposeB ρ) - 1) / 2
