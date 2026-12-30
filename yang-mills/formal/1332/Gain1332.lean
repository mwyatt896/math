import Dual1320
set_option autoImplicit false
noncomputable section
open YangMills MeasureTheory WyattYM.Scale WyattColor.Erasure
open scoped RealInnerProductSpace
namespace Gain1332
variable {E ι : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [Fintype ι]

def fit (u : ι → E) (a : ι → ℝ) := ∑ i, a i • u i
def normal (u : ι → E) (F : E) (a : ι → ℝ) : Prop :=
  ∀ i, ∑ j, a j * ⟪u i,u j⟫ = ⟪u i,F⟫

theorem attain (u : ι → E) (F : E) : ∃ a, normal u F a := by
  let V := Submodule.span ℝ (Set.range u)
  letI : FiniteDimensional ℝ V := FiniteDimensional.span_of_finite ℝ (Set.finite_range u)
  obtain ⟨a,ha⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp (V.starProjection_apply_mem F)
  refine ⟨a,fun i => ?_⟩
  have p : u i ∈ V := Submodule.subset_span (Set.mem_range_self i)
  have h : ⟪u i,F - V.starProjection F⟫ = 0 :=
    Submodule.sub_starProjection_mem_orthogonal (K:=V) F _ p
  rw [inner_sub_right, ← ha,inner_sum] at h
  simp only [real_inner_smul_right] at h
  exact (sub_eq_zero.mp h).symm

theorem pairing (u : ι → E) (F : E) {a : ι → ℝ} (ha : normal u F a) (c : ι → ℝ) :
    ⟪fit u c,fit u a⟫ = ⟪fit u c,F⟫ := by
  unfold fit
  rw [sum_inner, sum_inner]
  apply Finset.sum_congr rfl
  intro i _
  rw [real_inner_smul_left, real_inner_smul_left, inner_sum]
  simp only [real_inner_smul_right]
  rw [ha i]

theorem optimum (u : ι → E) (F : E) {a : ι → ℝ} (ha : normal u F a) (c : ι → ℝ) :
    2*⟪fit u c,F⟫ - ‖fit u c‖^2 =
      (∑ i, a i * ⟪u i,F⟫) - ‖fit u c-fit u a‖^2 := by
  have p := pairing u F ha a
  rw [real_inner_self_eq_norm_sq] at p
  have h : ⟪fit u a,F⟫ = ∑ i, a i * ⟪u i,F⟫ := by
    simp only [fit,sum_inner,real_inner_smul_left]
  rw [norm_sub_sq_real, pairing u F ha c,p,h]
  ring

theorem fittedUnique (u : ι → E) (F : E) {a b : ι → ℝ}
    (ha : normal u F a) (hb : normal u F b) : fit u a = fit u b := by
  have h := pairing u F ha a
  have k := pairing u F hb b
  have m := pairing u F hb a
  have n := pairing u F ha b
  rw [real_inner_self_eq_norm_sq] at h k
  rw [real_inner_comm] at n
  apply sub_eq_zero.mp
  apply norm_eq_zero.mp
  have t : ‖fit u a - fit u b‖^2 = 0 := by
    rw [norm_sub_sq_real]
    linarith
  exact sq_eq_zero_iff.mp t

variable {g : GaugeGroup} (A : WyattYM.Selection g) (N j : ℕ)
def innov (D : A.Links1262 N j) (H : ι → Field A N j) (i : ι) :=
  H i - A.predict1262 N j D (H i)

theorem combine (D : A.Links1262 N j) (H : ι → Field A N j) (c : ι → ℝ) :
    fit H c - A.predict1262 N j D (fit H c) = fit (innov A N j D H) c := by
  let T : Field A N j →ₗ[ℝ] Field A N j :=
    (lpMeas ℝ ℝ (record g D) 2 (law A N j)).subtype.comp
      (condExpL2 ℝ ℝ (ambient (g:=g) D)).toLinearMap
  change fit H c - T (fit H c) = fit (fun i => H i - T (H i)) c
  simp only [fit,map_sum,map_smul,smul_sub,Finset.sum_sub_distrib]

theorem wilsonOptimal (D : A.Links1262 N j) (F : Field A N j) (H : ι → Field A N j) :
    let u := innov A N j D H
    ∃ a, normal u F a ∧ ∀ c, A.earned1320 N j D F (fit H c) =
      (∑ i, a i * ⟪u i,F⟫) - ‖fit u c-fit u a‖^2 := by
  let u := innov A N j D H
  obtain ⟨a,ha⟩ := attain u F
  refine ⟨a,ha,fun c => ?_⟩
  dsimp only [WyattYM.Selection.earned1320]
  rw [combine]
  exact optimum u F ha c

theorem wilsonLoss (C D : A.Links1262 N j) (F : Field A N j) (H : ι → Field A N j)
    (hm : ∀ i, AEStronglyMeasurable[record g C] (H i) (law A N j))
    (sep : A.predict1262 N j D (A.predict1262 N j C F) = A.predict1262 N j D F) :
    let u := innov A N j D H
    ∀ a, normal u F a →
      (∑ i, a i * ⟪u i,F⟫) ≤ ‖A.predict1262 N j C F‖^2 - ‖A.predict1262 N j D F‖^2 := by
  intro u a ha
  have hfit : fit H a ∈ lpMeas ℝ ℝ (record g C) 2 (law A N j) := by
    unfold fit
    exact Submodule.sum_mem _ (fun i _ => Submodule.smul_mem _ _
      (mem_lpMeas_iff_aestronglyMeasurable.mpr (hm i)))
  have p := A.innovation1320 N j C D F (fit H a) (mem_lpMeas_iff_aestronglyMeasurable.mp hfit) sep
  dsimp only [WyattYM.Selection.earned1320] at p
  rw [combine] at p
  have hx := optimum u F ha a
  rw [sub_self,norm_zero,zero_pow (by decide : 2 ≠ 0),sub_zero] at hx
  rw [p]
  rw [show 2*⟪fit (innov A N j D H) a,F⟫ - ‖fit (innov A N j D H) a‖^2 = ∑ i, a i * ⟪u i,F⟫ from hx]
  exact le_add_of_nonneg_right (sq_nonneg _)

#print axioms attain
#print axioms pairing
#print axioms optimum
#print axioms fittedUnique
#print axioms combine
#print axioms wilsonOptimal
#print axioms wilsonLoss
end Gain1332
