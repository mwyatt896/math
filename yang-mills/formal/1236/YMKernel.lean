import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
open MeasureTheory
noncomputable section
namespace YMKernel
variable {X : Type} (K : X → X → ℝ) (h : X → ℝ) (l : ℝ)

def P (x y : X) := (l * h x)⁻¹ * (K x y * h y)

theorem balance (hs : ∀ x y, K x y = K y x) (hh : ∀ x, 0 < h x)
    (hl : 0 < l) (Z : ℝ) (x y : X) :
    (h x ^ 2 / Z) * P K h l x y = (h y ^ 2 / Z) * P K h l y x := by
  unfold P
  rw [hs y x]
  by_cases hz : Z = 0
  · simp [hz]
  have hx := hh x
  have hy := hh y
  field_simp

variable [MeasurableSpace X] (μ : Measure X)

theorem row (hh : ∀ x, 0 < h x) (hl : 0 < l)
    (eig : ∀ x, (∫ y, K x y * h y ∂μ) = l * h x) (x : X) :
    (∫ y, P K h l x y ∂μ) = 1 := by
  unfold P
  rw [integral_const_mul, eig, inv_mul_cancel₀ (mul_pos hl (hh x)).ne']

theorem stationary (hs : ∀ x y, K x y = K y x) (hh : ∀ x, 0 < h x)
    (hl : 0 < l) (eig : ∀ x, (∫ y, K x y * h y ∂μ) = l * h x)
    (Z : ℝ) (y : X) :
    (∫ x, (h x ^ 2 / Z) * P K h l x y ∂μ) = h y ^ 2 / Z := by
  simp_rw [fun x => balance K h l hs hh hl Z x y]
  rw [integral_const_mul, row K h l μ hh hl eig, mul_one]

theorem normalized (hz : 0 < ∫ x, h x ^ 2 ∂μ) :
    (∫ x, h x ^ 2 / (∫ z, h z ^ 2 ∂μ) ∂μ) = 1 := by
  rw [integral_div, div_self hz.ne']

#print axioms balance
#print axioms row
#print axioms stationary
#print axioms normalized
end YMKernel
