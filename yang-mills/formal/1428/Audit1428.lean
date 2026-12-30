import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
namespace Audit1428
theorem single (s h : ℝ) (_hs : s^2 ≤ 1)
    (hh : (1-s^2)/(1+s^2) ≤ h) : 1-4*s^2 ≤ h^2 := by
  have hl : 1-2*s^2 ≤ (1-s^2)/(1+s^2) := by
    rw [le_div_iff₀ (by positivity)]
    nlinarith [sq_nonneg (s^2)]
  nlinarith [sq_nonneg (h-1)]
theorem tensor {ι : Type} (I : Finset ι) (h : ι → ℝ) (hh : ∀ i ∈ I, (h i)^2 ≤ 1) :
    1 - ∑ i ∈ I, (1-(h i)^2) ≤ (∏ i ∈ I, h i)^2 := by
  classical
  induction I using Finset.induction_on with
  | empty => simp
  | @insert i I hi ih =>
    have hx := hh i (by simp)
    have hn : ∀ j ∈ I, (h j)^2 ≤ 1 := fun j hj => hh j (Finset.mem_insert_of_mem hj)
    have pos : 0 ≤ ∑ j ∈ I, (1-(h j)^2) := Finset.sum_nonneg fun j hj => sub_nonneg.mpr (hn j hj)
    rw [Finset.sum_insert hi, Finset.prod_insert hi, mul_pow]
    nlinarith only [mul_le_mul_of_nonneg_left (ih hn) (sq_nonneg (h i)),
      mul_nonneg (sub_nonneg.mpr hx) pos]
theorem cost (v d h : ℝ) (hv : 0 ≤ v) (hh : 15/16 ≤ h) (hd : h*v ≤ d) :
    v ≤ 16/15*d := by nlinarith
#print axioms single
#print axioms tensor
#print axioms cost
end Audit1428
