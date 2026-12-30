import YMLoop
import Mathlib.Analysis.Complex.Basic
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Tactic.Linarith

open MeasureTheory
noncomputable section
namespace YMEntries

abbrev Mat := Matrix (Fin 2) (Fin 2) ℂ
def reading (M : Mat) : ℝ := (YMLoop.normalized M).re

theorem entry (X Y : Mat) (hY : Y.det = 1) (hreal : X.trace.im = 0) :
    reading X * reading Y = (reading (X * Y) + reading (X * Y⁻¹))/2 := by
  have hx : (YMLoop.normalized X).im = 0 := by
    simp [YMLoop.normalized, hreal]
  have h := congrArg Complex.re (YMLoop.skein X Y hY)
  simp [Complex.mul_re, Complex.mul_im, hx] at h
  unfold reading
  linarith

theorem integrated {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) (X Y : Ω → Mat)
    (hY : ∀ x, (Y x).det = 1) (hreal : ∀ x, (X x).trace.im = 0)
    (hp : Integrable (fun x => reading (X x * Y x)) μ)
    (hm : Integrable (fun x => reading (X x * (Y x)⁻¹)) μ) :
    (∫ x, reading (X x) * reading (Y x) ∂μ) =
      ((∫ x, reading (X x * Y x) ∂μ) + (∫ x, reading (X x * (Y x)⁻¹) ∂μ))/2 := by
  have h := fun x => entry (X x) (Y x) (hY x) (hreal x)
  rw [funext h, integral_div, integral_add hp hm]

#print axioms entry
#print axioms integrated
end YMEntries
