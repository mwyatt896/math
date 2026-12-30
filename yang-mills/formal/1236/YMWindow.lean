import YMTiltGap
import Mathlib.Analysis.Complex.Trigonometric
namespace YMWindow
theorem window : 0 < 1 - 6*(1 - Real.exp (-2*0.091)) := by
  have h := Real.exp_bound' (x := 0.182) (by norm_num) (by norm_num) (n := 5) (by decide)
  have he : Real.exp 0.182 < 6 / 5 :=
    lt_of_le_of_lt h (by norm_num [Finset.sum_range_succ, Nat.factorial])
  rw [show (-2*0.091 : ℝ) = -0.182 by norm_num, Real.exp_neg]
  have hi := (lt_inv_comm₀ (by norm_num : (0 : ℝ) < 5/6) (Real.exp_pos 0.182)).mpr
    (by norm_num; linarith : Real.exp 0.182 < (5/6:ℝ)⁻¹)
  linarith
theorem outside : 1 - 6*(1 - Real.exp (-2*0.447)) < 0 := by
  rw [show (-2*0.447 : ℝ) = -0.894 by norm_num, Real.exp_neg]
  have hi := (inv_lt_comm₀ (Real.exp_pos 0.894) (by norm_num : (0 : ℝ) < 5/6)).mpr
    (by norm_num; linarith [Real.add_one_le_exp 0.894] : (5/6:ℝ)⁻¹ < Real.exp 0.894)
  linarith
#print axioms window
#print axioms outside
end YMWindow
