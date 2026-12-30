import YMSlab
import YMGrid
import Mathlib.Topology.Algebra.Group.Basic
open MeasureTheory YMGrid Edge
namespace YMSeven
def edge : Fin 7 → Edge := ![bottomL,bottomR,topL,topR,west,shared,east]
variable {G X : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [TopologicalSpace X] [CompactSpace X] [MeasurableSpace X] [BorelSpace X]
  [SecondCountableTopology X] (μ : Measure X) [IsProbabilityMeasure μ]
theorem pair (U : X → Edge → G) (hu : ∀ i, Continuous (fun x => U x i))
    (τ : G → ℝ) (ht : Continuous τ) (hb : ∀ g, |τ g| ≤ 1) (β a b : ℝ) :
    let S := fun z : X × X => β * ∑ i : Fin 7, τ (U z.1 (edge i) * (U z.2 (edge i))⁻¹)
    let ν := YMMeasure.law (μ.prod μ) S
    let F := fun x => a * τ (left (U x)) + b * τ (rectangle (U x))
    let f := fun x => F x - ∫ y, F y ∂μ
    Real.exp (-2*(|β| * 7)) * (∫ z, (f z.1)^2 + (f z.2)^2 ∂ν) ≤
      ∫ z, (f z.1 - f z.2)^2 ∂ν := by
  intro S ν F f
  have hs : Continuous S := by
    unfold S
    apply continuous_const.mul
    apply continuous_finsetSum
    intro i _
    exact ht.comp (((hu _).comp continuous_fst).mul ((hu _).comp continuous_snd).inv)
  have hF : Continuous F := by
    unfold F left rectangle
    fun_prop
  apply YMSlab.floor μ S hs _ _ f (hF.sub continuous_const)
  · unfold f
    rw [integral_sub (hF.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))
      (integrable_const _), integral_const]
    simp
  · intro z
    unfold S
    rw [abs_mul]
    apply mul_le_mul_of_nonneg_left _ (abs_nonneg _)
    refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
    refine (Finset.sum_le_sum (fun i _ => hb _)).trans ?_
    norm_num
#print axioms pair
end YMSeven
