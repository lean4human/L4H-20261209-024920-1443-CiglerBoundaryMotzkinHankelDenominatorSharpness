import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Algebra.MvPolynomial.Basic
import Mathlib.Algebra.Polynomial.Degree.Defs
import Mathlib.Algebra.Divisibility.Units

open Polynomial

/-- The coefficient ring ℤ[t,s], with t at index 0 and s at index 1. -/
abbrev CiglerBoundaryHankel.Base := MvPolynomial (Fin 2) ℤ

open CiglerBoundaryHankel

noncomputable def CiglerBoundaryHankel.tVar : Base := MvPolynomial.X 0
noncomputable def CiglerBoundaryHankel.sVar : Base := MvPolynomial.X 1

/-- The weighted path sum to height k, decomposed by the last step. -/
noncomputable def CiglerBoundaryHankel.motzkin : ℕ → ℕ → Base
  | 0, k => if k = 0 then 1 else 0
  | n + 1, k =>
      (if k = 0 then 0 else motzkin n (k - 1)) +
        (if k = 0 then sVar else tVar) * motzkin n k + motzkin n (k + 1)

/-- The determinant of size n from the height-zero column with shift m. -/
noncomputable def CiglerBoundaryHankel.hankelDet (m n : ℕ) : Base :=
  (Matrix.of fun i j : Fin n => motzkin (m + i + j) 0).det

noncomputable def CiglerBoundaryHankel.lucas : ℕ → Base
  | 0 => 2
  | 1 => tVar
  | r + 2 => tVar * lucas (r + 1) - lucas r

/-- The denominator factor A_{0,r}(x,t). -/
noncomputable def CiglerBoundaryHankel.factorA (r : ℕ) : Base[X] :=
  if r = 0 then 1 - X else 1 - C (lucas r) * X + X ^ 2

noncomputable def CiglerBoundaryHankel.denominator (m : ℕ) : Base[X] :=
  ∏ j ∈ Finset.range (m / 2 + 1), factorA (m - 2 * j) ^ (1 + j * (m - j))

/-- Denominator sharpness for equation (2.3) of arXiv:2204.09910v4.
    The TrureTuring dossier asks if the specified denominator is reduced. -/
def wishpool_target_prop : Prop :=
  ∀ m : ℕ, 1 ≤ m → ∃ R : Base[X],
    (R : PowerSeries Base) = (denominator m : PowerSeries Base) * PowerSeries.mk (hankelDet m) ∧
      R.natDegree = (m + 1).choose 3 + 1 ∧
      IsRelPrime R (denominator m)
