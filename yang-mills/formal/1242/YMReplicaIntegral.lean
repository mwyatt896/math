import YMReplicaShell
import HaarBackfill
import Mathlib.MeasureTheory.Integral.Prod

open scoped RealInnerProductSpace
open MeasureTheory
noncomputable section
namespace YMReplicaIntegral

variable {X : Type*} [MeasurableSpace X]

theorem fixed (μ : Measure X) [IsProbabilityMeasure μ] (f : X → ℝ) (hi : Integrable f μ)
    (hi₂ : Integrable (fun y => (f y)^2) μ) :
    (∫ p : X × X, (f p.1 - f p.2)^2 ∂μ.prod μ)/2 =
      (∫ y, (f y)^2 ∂μ) - (∫ y, f y ∂μ)^2 := by
  have h (p : X × X) : (f p.1 - f p.2)^2 =
      (f p.1)^2 + (f p.2)^2 - 2*(f p.1*f p.2) := by ring
  simp_rw [h]
  have a : Integrable (fun p : X × X => (f p.1)^2) (μ.prod μ) := hi₂.comp_fst μ
  have b : Integrable (fun p : X × X => (f p.2)^2) (μ.prod μ) := hi₂.comp_snd μ
  have c : Integrable (fun p : X × X => f p.1*f p.2) (μ.prod μ) := hi.mul_prod hi
  erw [integral_sub (a.add b) (c.const_mul 2), integral_const_mul, integral_prod_mul,
     integral_add a b, integral_prod _ a, integral_prod_symm _ b]
  simp only [integral_const, probReal_univ, one_smul]
  ring

variable [TopologicalSpace X] [CompactSpace X] [BorelSpace X]
  (μ : Measure X) [IsProbabilityMeasure μ]
  (K : X → Measure X) [∀ x, IsProbabilityMeasure (K x)]

def avg (K : X → Measure X) (f : X → ℝ) (x : X) := ∫ y, f y ∂K x

def half (K : X → Measure X) (f : X → ℝ) (x : X) :=
  (∫ p : X × X, (f p.1 - f p.2)^2 ∂(K x).prod (K x))/2

theorem identity (f : X → ℝ) (hf : Continuous f)
    (feller : ∀ g, Continuous g → Continuous (avg K g))
    (stationary : ∀ g, Continuous g → (∫ x, avg K g x ∂μ) = ∫ x, g x ∂μ) :
    (∫ x, half K f x ∂μ) = (∫ x, (f x)^2 ∂μ) - ∫ x, (avg K f x)^2 ∂μ := by
  have ic (ρ : Measure X) [IsProbabilityMeasure ρ] {g : X → ℝ} (h : Continuous g) :
      Integrable g ρ := h.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have eq (x : X) : half K f x = avg K (fun y => (f y)^2) x - (avg K f x)^2 :=
    fixed (K x) f (ic _ hf) (ic _ (hf.pow 2))
  simp_rw [eq]
  erw [integral_sub (ic μ (feller _ (hf.pow 2))) (ic _ ((feller f hf).pow 2)),
    stationary _ (hf.pow 2)]
  rfl

/-- The identification of the stationary reading and predictor with slice
Hilbert norms is explicit and requires no kernel smoothness beyond Feller. -/
theorem test {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (T : E →L[ℝ] E) (z : E) (k : ℕ)
    (f : X → ℝ) (hf : Continuous f)
    (feller : ∀ g, Continuous g → Continuous (avg K g))
    (stationary : ∀ g, Continuous g → (∫ x, avg K g x ∂μ) = ∫ x, g x ∂μ)
    (read : (∫ x, (f x)^2 ∂μ) = ‖z‖^2)
    (pred : (∫ x, (avg K f x)^2 ∂μ) = ‖(T^k) z‖^2)
    {η δ : ℝ} (replicas : η * ‖z‖^2 - δ^3 ≤ ∫ x, half K f x ∂μ) :
    η * ‖z‖^2 - δ^3 ≤ ‖z‖^2 - ‖(T^k) z‖^2 := by
  rwa [identity μ K f hf feller stationary, read, pred] at replicas

#print axioms fixed
#print axioms identity
#print axioms test
end YMReplicaIntegral
