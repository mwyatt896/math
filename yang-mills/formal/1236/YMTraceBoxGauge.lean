import YMTraceBoxPower
import Mathlib.MeasureTheory.Group.Integral

noncomputable section
open MeasureTheory YMRotations
namespace YMTraceBox
local instance : MeasurableSpace Q := borel Q
local instance : BorelSpace Q := ⟨rfl⟩
local instance : CompactSpace Q := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)

variable {X G : Type} [TopologicalSpace X] [CompactSpace X] [SecondCountableTopology X]
    [MeasurableSpace X] [BorelSpace X] (μ : Measure X) [IsFiniteMeasure μ]
    [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [SecondCountableTopology G] [MeasurableSpace G] [BorelSpace G]

/-- Independent gauge averages at the two ends of a time step reduce to one
Haar average over the temporal links. -/
theorem twoToOne (ν : Measure G) [IsProbabilityMeasure ν] [Measure.IsMulLeftInvariant ν]
    (P : X → X → G → ℝ) (hp : Continuous (fun z : X × X × G => P z.1 z.2.1 z.2.2)) :
    (∫ z : (X × G) × (X × G), P z.1.1 z.2.1 (z.1.2⁻¹ * z.2.2) ∂(μ.prod ν).prod (μ.prod ν)) =
    ∫ x, ∫ y, ∫ g, P x y g ∂ν ∂μ ∂μ := by
  let F := fun z : (X × G) × (X × G) => P z.1.1 z.2.1 (z.1.2⁻¹ * z.2.2)
  have fc : Continuous F := hp.comp
    (show Continuous (fun z : (X × G) × (X × G) => (z.1.1,z.2.1,z.1.2⁻¹ * z.2.2)) by fun_prop)
  have inner (a : X × G) : (∫ b, F (a,b) ∂μ.prod ν) = ∫ y, ∫ g, P a.1 y g ∂ν ∂μ := by
    rw [integral_prod (fun b => F (a,b)) ((fc.comp (continuous_const.prodMk continuous_id)).integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _))]
    apply integral_congr_ae
    filter_upwards with y
    exact integral_mul_left_eq_self (P a.1 y) a.2⁻¹
  rw [integral_prod F (fc.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))]
  rw [integral_prod _ ((fc.integrable_of_hasCompactSupport
    (HasCompactSupport.of_compactSpace _)).integral_prod_left)]
  simp_rw [inner]
  simp

theorem exchange (x y : Q) : coord 0 (x*y) = coord 0 (y*x) := by
  change (x.val*y.val).re = (y.val*x.val).re
  rw [Quaternion.re_mul, Quaternion.re_mul]
  ring

theorem relative (x y a b c d : Q) :
    coord 0 ((a*x*b⁻¹)*(c*y*d⁻¹)⁻¹) =
      coord 0 (x*(b⁻¹*d)*y⁻¹*(a⁻¹*c)⁻¹) := by
  calc
    _ = coord 0 (a * (x * (b⁻¹ * (d * (y⁻¹ * c⁻¹))))) := by simp [mul_assoc]
    _ = _ := by rw [exchange]; simp [mul_assoc]

variable {I V : Type} [Fintype I] [Fintype V]

/-- The temporal Wilson kernel on an arbitrary finite spatial graph, in
unit-quaternion SU(2) coordinates. A continuous spatial half-weight can be
included in f. No gauge invariance is required of the testing function. -/
theorem temporal (src tgt : I → V) {β : ℝ} (hb : 0 ≤ β)
    (U : I → X → Q) (hu : ∀ i, Continuous (U i)) (f : X → ℝ) (hf : Continuous f) :
    0 ≤ ∫ x, ∫ y, ∫ g : V → Q,
      f x * f y * Real.exp (β * ∑ i, coord 0 (U i x * g (tgt i) * (U i y)⁻¹ * (g (src i))⁻¹))
        ∂YMHaar.normalized (V → Q) ∂μ ∂μ := by
  let ν := YMHaar.normalized (V → Q)
  let W := fun i (z : X × (V → Q)) => z.2 (src i) * U i z.1 * (z.2 (tgt i))⁻¹
  have hw (i : I) : Continuous (W i) := by unfold W; fun_prop
  have h := kinetic (μ.prod ν) hb (fun z => f z.1) (hf.comp continuous_fst) W hw
  let P := fun x y (g : V → Q) => f x * f y *
    Real.exp (β * ∑ i, coord 0 (U i x * g (tgt i) * (U i y)⁻¹ * (g (src i))⁻¹))
  have hp : Continuous (fun z : X × X × (V → Q) => P z.1 z.2.1 z.2.2) := by
    unfold P
    refine ((hf.comp continuous_fst).mul (hf.comp (continuous_fst.comp continuous_snd))).mul
      (Continuous.rexp (continuous_const.mul (continuous_finsetSum _ (fun i _ => ?_))))
    apply (continuous_coord 0).comp
    fun_prop
  apply le_trans _ (twoToOne μ ν P hp).le
  simp only [W, relative] at h
  exact h

#print axioms twoToOne
#print axioms exchange
#print axioms relative
#print axioms temporal
end YMTraceBox

