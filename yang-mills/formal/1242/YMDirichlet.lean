import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring

namespace YMDirichlet
variable {X : Type} [Fintype X]

/-- Bilinear Dirichlet identity for a finite reversible transition matrix.
    Setting g = f gives the squared-difference formula. -/
theorem dirichlet (w : X → ℝ) (P : X → X → ℝ)
    (row : ∀ x, ∑ y, P x y = 1)
    (balance : ∀ x y, w x * P x y = w y * P y x) (f g : X → ℝ) :
    (∑ x, w x * f x * (g x - ∑ y, P x y * g y)) =
      (∑ x, ∑ y, w x * P x y * (f x - f y) * (g x - g y)) / 2 := by
  let A := fun x y => w x * P x y * f x * (g x - g y)
  have h (x : X) : w x * f x * (g x - ∑ y, P x y * g y) = ∑ y, A x y := by
    calc
      _ = w x * f x * ((∑ y, P x y) * g x - ∑ y, P x y * g y) := by rw [row, one_mul]
      _ = _ := by
        rw [Finset.sum_mul, ← Finset.sum_sub_distrib, Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro y _
        unfold A
        ring
  have pair (x y : X) : w x * P x y * (f x - f y) * (g x - g y) =
      A x y + A y x := by
    unfold A
    rw [balance y x]
    ring
  simp_rw [h, pair, Finset.sum_add_distrib]
  rw [Finset.sum_comm (f := fun x y => A y x)]
  ring

#print axioms dirichlet
end YMDirichlet
