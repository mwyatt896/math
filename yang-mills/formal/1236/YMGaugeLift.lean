import Mathlib.MeasureTheory.Function.LocallyIntegrable
import YMHaarShift
import YMGauge
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Tactic.Linarith

open Function MeasureTheory
namespace YMGaugeLift
variable {E G V : Type} [Fintype E] [DecidableEq E]

theorem unique (D : (E → G) → ℝ)
    (hD : ∀ x i u, D (update x i u) = D x) (x y : E → G) : D x = D y := by
  have aux (s : Finset E) : ∀ z : E → G, (∀ i, i ∉ s → z i = y i) → D z = D y := by
    induction s using Finset.induction_on with
    | empty =>
      intro z hz
      rw [show z = y from funext fun i => hz i (by simp)]
    | @insert i s _ ih =>
      intro z hz
      rw [← hD z i (y i)]
      apply ih
      intro j hj
      by_cases he : j = i
      · subst j; simp
      · rw [update_of_ne he]
        exact hz j (by simp [he, hj])
  exact aux Finset.univ x (by simp)

variable (T : E → G → G) (f : (E → G) → ℝ) (r : E → (E → G) → ℝ)
  (lifted : ∀ i x u, f (update x i u) - f x = r i (update x i u) - r i x)
  (equiv : ∀ i x u, r i (fun j => T j (update x i u j)) - r i (fun j => T j (x j)) =
      r i (update x i u) - r i x)
include lifted equiv

theorem defect (x y : E → G) :
    f (fun j => T j (x j)) - f x = f (fun j => T j (y j)) - f y := by
  apply unique (fun z => f (fun j => T j (z j)) - f z) _ x y
  intro z i u
  have eq : (fun j => T j (update z i u j)) =
      update (fun j => T j (z j)) i (T i u) := by
    funext j
    by_cases h : j = i
    · subst j; simp
    · simp [update_of_ne h]
  have h := lifted i (fun j => T j (z j)) (T i u)
  rw [← eq] at h
  linarith [lifted i z u, equiv i z u]

theorem anchored (y : E → G) (hy : f (fun j => T j (y j)) = f y) (x : E → G) :
    f (fun j => T j (x j)) = f x := by
  have h := defect T f r lifted equiv x y
  rw [hy, sub_self] at h
  exact sub_eq_zero.mp h

theorem normalized [MeasurableSpace (E → G)] (μ : Measure (E → G)) [IsProbabilityMeasure μ]
    (hf : Integrable f μ) (ht : Integrable (fun x => f (fun j => T j (x j))) μ)
    (hm : (∫ x, f (fun j => T j (x j)) ∂μ) = ∫ x, f x ∂μ) (x : E → G) :
    f (fun j => T j (x j)) = f x := by
  have h := integral_congr_ae (μ := μ) (Filter.Eventually.of_forall
    (fun y => defect T f r lifted equiv y x))
  rw [integral_sub ht hf, hm, sub_self, integral_const, probReal_univ, one_smul] at h
  exact sub_eq_zero.mp h.symm

omit lifted equiv in
theorem gauge [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [MeasurableSpace G] [BorelSpace G] [SecondCountableTopology G]
    (src dst : E → V) (g : V → G) (hf : Continuous f)
    (hl : ∀ i x u, f (update x i u) - f x = r i (update x i u) - r i x)
    (he : ∀ i x u, r i (YMGauge.gauge src dst g (update x i u)) -
      r i (YMGauge.gauge src dst g x) = r i (update x i u) - r i x) (x : E → G) :
    f (YMGauge.gauge src dst g x) = f x := by
  let μ := YMHaar.normalized (E → G)
  have hp : MeasurePreserving (YMGauge.gauge src dst g) μ μ :=
    YMHaarShift.shift (fun i => g (src i)) (fun i => (g (dst i))⁻¹)
  have hi : Integrable f μ :=
    hf.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  apply normalized (fun i v => g (src i) * v * (g (dst i))⁻¹) f r hl he μ hi
  · exact (hf.comp (show Continuous (YMGauge.gauge src dst g) by unfold YMGauge.gauge; fun_prop)).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  · change (∫ y, f (YMGauge.gauge src dst g y) ∂μ) = ∫ y, f y ∂μ
    exact (integral_map hp.measurable.aemeasurable hf.aestronglyMeasurable).symm.trans
      (by rw [hp.map_eq])

#print axioms gauge
#print axioms unique
#print axioms defect
#print axioms anchored
#print axioms normalized
end YMGaugeLift
