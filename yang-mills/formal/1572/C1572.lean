import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset

namespace C1572
open Finset

theorem graph (x y t : ℝ) (h : y^2 ≤ t^2*x^2) :
    (1+t^2)*y^2 ≤ t^2*(x^2+y^2) := by
  linarith

theorem band {ι : Type} (s : Finset ι) (a : ι → ℝ) :
    (∑ i ∈ s, a i)^2 ≤ (s.card : ℝ) * ∑ i ∈ s, (a i)^2 := by
  have hp : ∑ i ∈ s, ∑ j ∈ s, a i * a j ≤
      ∑ i ∈ s, ∑ j ∈ s, ((a i)^2 / 2 + (a j)^2 / 2) := by
    apply sum_le_sum
    intro i _
    apply sum_le_sum
    intro j _
    nlinarith [sq_nonneg (a i - a j)]
  simp only [← Finset.mul_sum, ← Finset.sum_mul, Finset.sum_add_distrib,
    Finset.sum_const, nsmul_eq_mul, div_eq_mul_inv] at hp
  linarith

theorem leak (x y c : ℝ) (h : y^2 ≤ c^2*x^2) (hx : 0 ≤ x) (hc : 0 ≤ c) :
    y ≤ c*x := by
  nlinarith [mul_nonneg hc hx]

#print axioms graph
#print axioms band
#print axioms leak
end C1572
