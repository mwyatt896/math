import YMHaarShift
import YMLaw
import Mathlib.MeasureTheory.Measure.Haar.Unique
import Mathlib.MeasureTheory.Group.Integral

open MeasureTheory TopologicalSpace
noncomputable section
namespace YMOneFace
variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [CompactSpace G] [MeasurableSpace G] [BorelSpace G]
  [SecondCountableTopology G]

local notation "H" => YMHaar.normalized G

def mean (f : G → ℝ) (β : ℝ) :=
  ∫ u, f u ∂YMMeasure.law H (fun u => β * f u)

omit [SecondCountableTopology G] in
theorem change (tr : G → ℝ) (ht : Continuous tr) (β : ℝ)
    (p : G → G) (hp : Continuous p)
    (inv : ∀ f : G → ℝ, (∫ u, f (p u) ∂H) = ∫ u, f u ∂H) :
    mean (fun u => tr (p u)) β = mean tr β := by
  unfold mean
  rw [YMLaw.integral_law H (fun u => β * tr (p u)) (continuous_const.mul (ht.comp hp)),
      YMLaw.integral_law H (fun u => β * tr u) (continuous_const.mul ht)]
  exact congrArg₂ (· / ·) (inv (fun u => tr u * Real.exp (β * tr u)))
    (inv (fun u => Real.exp (β * tr u)))

theorem four (tr : G → ℝ) (ht : Continuous tr) (β : ℝ) (a b c d : G) :
    mean (fun u => tr (u*b*c⁻¹*d⁻¹)) β = mean tr β ∧
    mean (fun u => tr (a*u*c⁻¹*d⁻¹)) β = mean tr β ∧
    mean (fun u => tr (a*b*u⁻¹*d⁻¹)) β = mean tr β ∧
    mean (fun u => tr (a*b*c⁻¹*u⁻¹)) β = mean tr β := by
  letI : Measure.IsMulRightInvariant H := ⟨fun b => (YMHaarShift.right b).map_eq⟩
  letI : Measure.IsInvInvariant H := by
    constructor
    symm
    apply (Measure.haarMeasure_eq_iff (YMHaar.whole G) _).mpr
    change (Measure.map (fun x : G => x⁻¹) H) Set.univ = 1
    rw [Measure.map_apply measurable_inv MeasurableSet.univ, Set.preimage_univ, measure_univ]
  have right (f : G → ℝ) (k : G) : (∫ u, f (u*k) ∂H) = ∫ u, f u ∂H :=
    integral_mul_right_eq_self f k
  have left (f : G → ℝ) (k : G) : (∫ u, f (k*u) ∂H) = ∫ u, f u ∂H :=
    integral_mul_left_eq_self f k
  refine ⟨change tr ht β (fun u => u*b*c⁻¹*d⁻¹) (by fun_prop) ?_,
    change tr ht β (fun u => a*u*c⁻¹*d⁻¹) (by fun_prop) ?_,
    change tr ht β (fun u => a*b*u⁻¹*d⁻¹) (by fun_prop) ?_,
    change tr ht β (fun u => a*b*c⁻¹*u⁻¹) (by fun_prop) ?_⟩
  · intro f
    simpa only [mul_assoc] using right f (b*(c⁻¹*d⁻¹))
  · intro f
    exact (left (fun v => f (v*c⁻¹*d⁻¹)) a).trans
      (by simpa only [mul_assoc] using right f (c⁻¹*d⁻¹))
  · intro f
    exact (integral_inv_eq_self (fun v => f (a*b*v*d⁻¹)) H).trans
      ((left (fun v => f (v*d⁻¹)) (a*b)).trans (right f d⁻¹))
  · intro f
    exact (integral_inv_eq_self (fun v => f (a*b*c⁻¹*v)) H).trans (left f _)

#print axioms change
#print axioms four
end YMOneFace
