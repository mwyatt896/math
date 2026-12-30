import Layer1308
import Mathlib.Tactic.FinCases
set_option autoImplicit false
noncomputable section
namespace Backfill1332

abbrev Star := Fin 3 → Fin 6 → ℝ
abbrev Rows := Fin 15 → ℝ

/-- Outward edge coordinates in the three imaginary quaternion directions.
Rows 0–11 are elementary squares, rows 12–14 are rectangles. -/
def jac (x : Star) : Rows :=
  ![x 0 3 - x 0 0, x 0 4 - x 0 0, x 0 2 - x 0 1, x 0 5 - x 0 1,
    x 1 4 - x 1 2, x 1 4 - x 1 3, x 1 2 - x 1 0, x 1 5 - x 1 3,
    x 2 5 - x 2 0, x 2 3 - x 2 1, x 2 4 - x 2 1, x 2 5 - x 2 2,
    x 0 2 - x 0 0, x 1 4 - x 1 1, x 2 5 - x 2 3]

def solve (b : Rows) : Star :=
  ![![0, b 12 - b 2, b 12, b 0, b 1, b 12 - b 2 + b 3],
    ![0, b 6 + b 4 - b 13, b 6, b 6 + b 4 - b 5, b 6 + b 4, b 6 + b 4 - b 5 + b 7],
    ![0, b 8 - b 14 - b 9, b 8 - b 11, b 8 - b 14, b 8 - b 14 - b 9 + b 10, b 8]]

theorem allRows (b : Rows) : jac (solve b) = b := by
  funext i
  fin_cases i <;> simp [jac,solve]

theorem modGauge (x : Star) (a : Fin 3) (i : Fin 6) :
    solve (jac x) a i = x a i - x a 0 := by
  fin_cases a <;> fin_cases i <;> simp [jac,solve]

theorem fullRank : Function.Surjective jac := fun b => ⟨solve b,allRows b⟩

theorem kernel (x : Star) (h : jac x = 0) (a : Fin 3) (i : Fin 6) :
    x a i = x a 0 := by
  have z := modGauge x a i
  rw [h] at z
  have t : solve 0 a i = 0 := by fin_cases a <;> fin_cases i <;> simp [solve]
  exact sub_eq_zero.mp (z.symm.trans t)

#print axioms allRows
#print axioms modGauge
#print axioms fullRank
#print axioms kernel
end Backfill1332
