import Dual1272
set_option autoImplicit false
noncomputable section
open YangMills MeasureTheory WyattYM.Scale WyattColor.Erasure
open scoped RealInnerProductSpace
namespace Uniform1284

theorem propagate (z : ℕ → ℝ) {a : ℝ} (ha : 0 ≤ a) (n : ℕ)
    (step : ∀ i < n, z (i+1) ≤ a * z i) :
    z n ≤ a^n * z 0 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ', mul_assoc]
    exact (step n (by omega)).trans
      (mul_le_mul_of_nonneg_left (ih fun i hi => step i (by omega)) ha)

theorem overlap {f t y a : ℝ} (hy : 0 ≤ y) (ha : 0 ≤ a)
    (h : f^2 ≤ t * y) (b : t ≤ a * f) : f ≤ a * y := by
  by_cases hf : 0 < f
  · apply le_of_mul_le_mul_left _ hf
    rw [← sq, ← mul_assoc, mul_comm f a]
    exact h.trans (mul_le_mul_of_nonneg_right b hy)
  exact (le_of_not_gt hf).trans (mul_nonneg ha hy)

end Uniform1284

namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g) (N j : ℕ)
theorem cutDecay1284 (D : A.Links1262 N j) (y L : Field A N j)
    (vis : A.visible1262 N j y) (cs : List Color)
    (a e : ℝ) (ha : 0 ≤ a)
    (bound : ‖A.sweep1262 N j (A.predict1262 N j D y) cs‖^2 ≤
      a * ‖A.predict1262 N j D y‖^2)
    (far : ‖L‖^2 ≤ ‖A.predict1262 N j D y‖^2 + e) :
    ‖L‖^2 ≤ a * ‖y‖^2 + e := by
  refine far.trans (add_le_add_left ?_ _)
  refine Uniform1284.overlap (sq_nonneg _) ha ?_ bound
  have p := abs_real_inner_le_norm
    (A.sweep1262 N j (A.predict1262 N j D y) cs) y
  rw [A.keeps1262 N j _ y vis, A.predictionOverlap, abs_of_nonneg (sq_nonneg _)] at p
  rw [← mul_pow]
  exact pow_le_pow_left₀ (sq_nonneg _) p 2

#print axioms Uniform1284.propagate
#print axioms Uniform1284.overlap
#print axioms cutDecay1284
end WyattYM.Selection
