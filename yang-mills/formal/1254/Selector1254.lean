import Local1248
import Endpoint1248
set_option autoImplicit false
noncomputable section
open YangMills MeasureTheory WyattYM.Scale WyattColor.Erasure
open scoped RealInnerProductSpace

namespace Wyatt1254
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- Reflect in the hyperplane orthogonal to the sum of the vacua. -/
def fixCenter (h e x : E) : E := x - (⟪h+e,x⟫ / (1+⟪h,e⟫)) • (h+e)

theorem denominator {h e : E} (pos : 0 ≤ ⟪h,e⟫) : 1+⟪h,e⟫ ≠ 0 := by linarith

theorem mean (h e x : E) (he : ‖e‖ = 1) (pos : 0 ≤ ⟪h,e⟫) :
    ⟪e,fixCenter h e x⟫ = -⟪h,x⟫ := by
  unfold fixCenter
  rw [inner_sub_right, real_inner_smul_right, inner_add_left, inner_add_right,
    real_inner_comm h e, real_inner_self_eq_norm_sq, he]
  have hn := denominator pos
  field_simp
  ring

theorem gram (h e x y : E) (hh : ‖h‖ = 1) (he : ‖e‖ = 1) (pos : 0 ≤ ⟪h,e⟫) :
    ⟪fixCenter h e x,fixCenter h e y⟫ = ⟪x,y⟫ := by
  have hv : ⟪h+e,h+e⟫ = 2*(1+⟪h,e⟫) := by
    rw [real_inner_self_eq_norm_sq,norm_add_sq_real,hh,he]
    ring
  unfold fixCenter
  rw [inner_sub_left, real_inner_smul_left, inner_sub_right, inner_sub_right,
      real_inner_smul_right, real_inner_smul_right, hv, real_inner_comm x (h+e)]
  have hn := denominator pos
  field_simp
  ring

theorem square (h e x : E) (hh : ‖h‖ = 1) (he : ‖e‖ = 1) (pos : 0 ≤ ⟪h,e⟫) :
    ‖fixCenter h e x‖^2 = ‖x‖^2 := by
  simpa only [real_inner_self_eq_norm_sq] using gram h e x x hh he pos

end Wyatt1254
open Wyatt1254
namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g) (N j : ℕ)
abbrev Sees1254 (x : Field A N j) :=
  AEStronglyMeasurable[record g (ends A N j)] x (law A N j)

theorem seesFix (h e x : Field A N j) (vis : A.Sees1254 N j (h+e))
    (read : A.Sees1254 N j x) : A.Sees1254 N j (fixCenter h e x) := by
  haveI : Fact (record g (ends A N j) ≤ inferInstanceAs (MeasurableSpace _)) :=
    ⟨ambient _⟩
  let K := lpMeas ℝ ℝ (record g (ends A N j)) 2 (law A N j)
  have v : h+e ∈ K := mem_lpMeas_iff_aestronglyMeasurable.mpr vis
  have r : x ∈ K := mem_lpMeas_iff_aestronglyMeasurable.mpr read
  exact mem_lpMeas_iff_aestronglyMeasurable.mp (K.sub_mem r (K.smul_mem _ v))

theorem fixLoss (h e x : Field A N j) (vis : A.Sees1254 N j (h+e)) :
    loss A N j (fixCenter h e x) = loss A N j x := by
  funext c
  have hzero : A.realLoss N j c (h+e) = 0 := by
    rw [realLoss_apply]
    have z := endpoint A N j (h+e) (h+e) vis
    rw [sub_self, norm_zero] at z
    have l : ‖loss A N j (h+e) c‖^2 ≤ energy (loss A N j (h+e)) :=
      Finset.single_le_sum (f:=fun k => ‖loss A N j (h+e) k‖^2)
        (fun k _ => sq_nonneg _) (Finset.mem_univ c)
    apply norm_eq_zero.mp
    nlinarith [norm_nonneg (loss A N j (h+e) c)]
  rw [← realLoss_apply, ← realLoss_apply, fixCenter, map_sub, map_smul, hzero,
    smul_zero, sub_zero]

theorem repair {h e x y : Field A N j} (hh : ‖h‖ = 1) (he : ‖e‖ = 1)
    (pos : 0 ≤ ⟪h,e⟫) (vis : A.Sees1254 N j (h+e)) (center : ⟪h,x⟫ = 0)
    {S : A.T.H.Operator} {z : A.T.H.carrier} {ε : ℝ} (p : A.GramPair S z ε N j x y) :
    ⟪e,fixCenter h e x⟫ = 0 ∧
    A.GramPair S z ε N j (fixCenter h e x) (fixCenter h e y) ∧
    loss A N j (fixCenter h e x) = loss A N j x := by
  refine ⟨by rw [mean h e x he pos,center,neg_zero], ?_, A.fixLoss N j h e x vis⟩
  refine ⟨A.seesFix N j h e y vis p.read, ?_, ?_, ?_⟩
  · rw [square h e x hh he pos]
    exact p.mid
  · rw [square h e y hh he pos]
    exact p.edge
  · rw [gram h e x y hh he pos]
    exact p.cross

theorem projectedRepair {h e x : Field A N j} (hh : ‖h‖ = 1) (he : ‖e‖ = 1)
    (pos : 0 ≤ ⟪h,e⟫) (vis : A.Sees1254 N j (h+e)) (center : ⟪h,x⟫ = 0)
    {S : A.T.H.Operator} (sp : S.IsPositive) {z : A.T.H.carrier} {ε : ℝ} (hp : 0 < ε)
    (p : A.Projected S z ε N j x) :
    ⟪e,fixCenter h e x⟫ = 0 ∧ A.Projected S z ε N j (fixCenter h e x) ∧
    loss A N j (fixCenter h e x) = loss A N j x := by
  obtain ⟨y,py⟩ := (A.eliminate sp z ε hp N j x).mpr p
  obtain ⟨m,q,l⟩ := A.repair N j hh he pos vis center py
  exact ⟨m,(A.eliminate sp z ε hp N j _).mp ⟨_,q⟩,l⟩


set_option maxHeartbeats 1200000 in
/-- Exact cost of an imperfect selector, without assuming endpoint visibility. -/
theorem leak (h e x : Field A N j) :
    energy (fun c => loss A N j (fixCenter h e x) c - loss A N j x c) =
      (⟪h+e,x⟫ / (1+⟪h,e⟫))^2 * energy (loss A N j (h+e)) := by
  unfold energy
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro c _
  dsimp only
  rw [← realLoss_apply, ← realLoss_apply, ← realLoss_apply, fixCenter, map_sub, map_smul,
      sub_right_comm, sub_self, zero_sub, norm_neg, norm_smul, mul_pow, Real.norm_eq_abs,
      sq_abs]

theorem leakageBound (h e x y : Field A N j) (he : ‖e‖ = 1)
    (pos : 0 ≤ ⟪h,e⟫) (center : ⟪h,x⟫ = 0) (read : A.Sees1254 N j y) :
    energy (fun c => loss A N j (fixCenter h e x) c - loss A N j x c) ≤
      ‖x‖^2 * (8 * ‖(h+e)-y‖^2) := by
  rw [A.leak, inner_add_left,center,zero_add]
  have hs := abs_real_inner_le_norm e x
  rw [he,one_mul] at hs
  have hu : |⟪e,x⟫ / (1+⟪h,e⟫)| ≤ ‖x‖ := by
    rw [abs_div, abs_of_pos (show 0 < 1+⟪h,e⟫ by linarith)]
    exact (div_le_iff₀ (by linarith : 0 < 1+⟪h,e⟫)).mpr
      (hs.trans (by nlinarith [mul_nonneg (norm_nonneg x) pos]))
  have p := pow_le_pow_left₀ (abs_nonneg _) hu 2
  rw [sq_abs] at p
  exact mul_le_mul p (endpoint A N j (h+e) y read)
    (Finset.sum_nonneg fun _ _ => sq_nonneg _) (sq_nonneg _)

#print axioms leak
#print axioms leakageBound

end WyattYM.Selection
#print axioms Wyatt1254.denominator
#print axioms Wyatt1254.mean
#print axioms Wyatt1254.gram
#print axioms Wyatt1254.square
#print axioms WyattYM.Selection.seesFix
#print axioms WyattYM.Selection.fixLoss
#print axioms WyattYM.Selection.repair
#print axioms WyattYM.Selection.projectedRepair

