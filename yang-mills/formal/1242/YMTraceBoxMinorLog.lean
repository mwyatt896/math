import YMTraceBoxMinor
import YMBoxPilot

/-! Transfer comparison via two-copy minors, with no trace decomposition. -/
open MeasureTheory
noncomputable section
namespace YMTraceBox.Minors

theorem logBound {u v : ℝ} (hu : 1 ≤ u) (hv : 1 ≤ v)
    (bound : 2*(v-1) ≤ (u-1)^2*v) (small : Real.log u ≤ 1/4) :
    Real.log v ≤ 4*(Real.log u)^2 := by
  have hp := Real.log_nonneg hu
  have up : 0 < u := by linarith
  have lo := Real.log_le_sub_one_of_pos (inv_pos.mpr up)
  rw [Real.log_inv] at lo
  have he : u * u⁻¹ = 1 := mul_inv_cancel₀ up.ne'
  have hb : u - 1 ≤ 2 * Real.log u := by
    nlinarith [mul_le_mul_of_nonneg_left lo up.le, mul_le_mul_of_nonneg_right small (sub_nonneg.mpr hu)]
  have sqb := pow_le_pow_left₀ (sub_nonneg.mpr hu) hb 2
  have hx : (u-1)^2 ≤ 1 := by nlinarith
  have hy := mul_le_mul_of_nonneg_right hx (sub_nonneg.mpr hv)
  have vl := Real.log_le_sub_one_of_pos (show 0 < v by linarith)
  linarith only [vl,hy,bound,sqb]

theorem logSquare {a b c : ℝ} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (hba : b ≤ a^2) (hcb : c ≤ b^2)
    (bound : 2*(b^2-c) ≤ (a^2-b)^2)
    (small : 2 * Real.log a - Real.log b ≤ 1/4) :
    2 * Real.log b - Real.log c ≤ 4*(2 * Real.log a - Real.log b)^2 := by
  have e {x y : ℝ} (hx : 0 < x) (hy : 0 < y) :
      2 * Real.log x - Real.log y = Real.log (x^2/y) := by
    rw [Real.log_div (by positivity) hy.ne', Real.log_pow]
    norm_num
  rw [e ha hb] at small
  rw [e ha hb, e hb hc]
  refine logBound ((one_le_div hb).mpr hba) ((one_le_div hc).mpr hcb) ?_ small
  field_simp
  linarith only [bound]

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [MeasurableSpace X]
    [BorelSpace X] [SecondCountableTopology X] [T2Space X]
    (μ : Measure X) [IsProbabilityMeasure μ]

/-- A half-slab kernel suffices for two successive doubling estimates. -/
theorem halfSlab {K : X × X → ℝ} (h : Continuous K)
    {a b c : ℝ} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (first : a = diag μ (sqK μ K))
    (second : b = diag μ (sqK μ (sqK μ K)))
    (third : c = diag μ (sqK μ (sqK μ (sqK μ K)))) :
    0 ≤ 2 * Real.log a - Real.log b ∧
    (2 * Real.log a - Real.log b ≤ 1/4 →
      2 * Real.log b - Real.log c ≤ 4*(2 * Real.log a - Real.log b)^2) := by
  subst a b c
  have lo := Real.log_le_log hb (traceBound μ h)
  rw [Real.log_pow, Nat.cast_ofNat] at lo
  exact ⟨sub_nonneg.mpr lo, logSquare ha hb hc (traceBound μ h)
    (traceBound μ (sqCont μ h)) (minorDoubled μ h)⟩

#print axioms logBound
#print axioms logSquare
#print axioms halfSlab
end YMTraceBox.Minors

