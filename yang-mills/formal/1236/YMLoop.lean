import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.Ring

namespace YMLoop
variable {R : Type*}

theorem traceProduct [CommRing R] (X Y : Matrix (Fin 2) (Fin 2) R) (hY : Y.det = 1) :
    X.trace * Y.trace = (X * Y).trace + (X * Y⁻¹).trace := by
  rw [Matrix.inv_def, hY, Ring.inverse_one, one_smul, Matrix.adjugate_fin_two]
  simp [Matrix.trace_fin_two, Matrix.mul_apply, Fin.sum_univ_two]
  ring

variable [Field R]

def normalized (X : Matrix (Fin 2) (Fin 2) R) : R := X.trace / 2

theorem skein [CharZero R] (X Y : Matrix (Fin 2) (Fin 2) R) (hY : Y.det = 1) :
    2 * normalized X * normalized Y = normalized (X * Y) + normalized (X * Y⁻¹) := by
  unfold normalized
  rw [← add_div, ← traceProduct X Y hY]
  ring

#print axioms traceProduct
#print axioms skein
end YMLoop
