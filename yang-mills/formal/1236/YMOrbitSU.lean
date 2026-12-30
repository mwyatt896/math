import YMOrbitLaw
import YMTriangularHaar
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
open MeasureTheory YMRotations YMTransport YMFlip YMTriangularHaar
noncomputable section
namespace YMOrbitSU
local instance : MeasurableSpace Q := borel Q
local instance : BorelSpace Q := ⟨rfl⟩
local instance : CompactSpace Q := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)
local instance : CompactSpace SU := YMTransport.onto.compactSpace YMTransport.cont
local instance : IsTopologicalGroup SU where
  continuous_mul := by
    apply Continuous.subtype_mk
    exact (continuous_subtype_val.comp continuous_fst).mul (continuous_subtype_val.comp continuous_snd)
  continuous_inv := by
    apply Continuous.subtype_mk
    exact continuous_subtype_val.star
local instance : MeasurableSpace SU := borel SU
local instance : BorelSpace SU := ⟨rfl⟩


theorem mass : YMRadial.moment 0 0 = Real.pi / 2 := by
  simpa [YMRadial.moment, YMRadial.density] using integral_sqrt_one_sub_sq

/-- Normalized SU(2) matrix Haar under the real half-trace. -/
theorem semicircle (f : ℝ → ℝ) (hf : Continuous f) :
    (∫ A, f (τ A) ∂YMHaar.normalized SU) =
      (2 / Real.pi) * ∫ x in (-1:ℝ)..1, f x * Real.sqrt (1-x^2) := by
  rw [matrixLaw, ← YMOrbitLaw.law f hf, mass]
  field_simp

theorem tilted (t : ℝ) (k : ℕ) :
    normalized t k = YMRadial.normalized t k := normalize YMOrbitLaw.law t k

theorem positive (t : ℝ) : 0 < matrixMoment t 0 := massPos YMOrbitLaw.law t

theorem joint :
    let m := fun s : Int => normalized (0.447 * (s : ℝ))
    let response := (neighbors.map fun e =>
      |m (score (fun _ => 1) e) 1 / 2 - m (score flip e) 1 / 2|).sum
    1.20119 < response ∧ response < 1.20120 := by
  exact YMTriangularHaar.joint YMOrbitLaw.law

#print axioms mass
#print axioms semicircle
#print axioms tilted
#print axioms positive
#print axioms joint
end YMOrbitSU
