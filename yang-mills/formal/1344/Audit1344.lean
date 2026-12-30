import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
set_option autoImplicit false
namespace Audit1344
variable {R : Type} [CommRing R] {n : ℕ}
variable (P : Matrix (Fin n) (Fin n.succ) R)
def augment (v : Fin n.succ → R) : Matrix (Fin n.succ) (Fin n.succ) R :=
  Matrix.of (fun i => Fin.cases v (fun k => P k) i)
def witness (v : Fin n.succ → R) : R :=
  ∑ j : Fin n.succ, (-1) ^ (j : ℕ) * v j * (P.submatrix id j.succAbove).det
theorem expansion (v : Fin n.succ → R) : witness P v = (augment P v).det := by
  rw [Matrix.det_succ_row_zero]
  rfl
theorem kills (i : Fin n) : witness P (P i) = 0 := by
  rw [expansion]
  apply Matrix.det_zero_of_row_eq (Fin.succ_ne_zero i)
  rfl
theorem detects (v : Fin n.succ → R) (h : (augment P v).det ≠ 0) :
    witness P v ≠ 0 := by
  rw [expansion]
  exact h
#print axioms expansion
#print axioms kills
#print axioms detects
end Audit1344
