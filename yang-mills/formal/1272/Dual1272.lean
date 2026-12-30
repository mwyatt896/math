import Repair1262
set_option autoImplicit false
noncomputable section
open YangMills MeasureTheory WyattYM.Scale WyattColor.Erasure
open scoped RealInnerProductSpace
namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g) (N j : ℕ)

/-- Any common-exterior reading invisible from D rules out a portion of
the endpoint even if every color may be applied in any order. -/
theorem dualBound (D : A.Links1262 N j) (q y u : Field A N j)
    (hq : AEStronglyMeasurable[record g D] q (law A N j))
    (hu : A.predict1262 N j D u = 0)
    (vis : A.visible1262 N j u) (cs : List Color) :
    2 * ⟪y,u⟫ - ‖u‖^2 ≤ ‖A.sweep1262 N j q cs - y‖^2 := by
  have h : ⟪A.sweep1262 N j q cs,u⟫ = 0 := by
    rw [A.keeps1262 N j q u vis,A.predictionPairing N j D u q hq,hu,inner_zero_right]
  have p := sq_nonneg ‖A.sweep1262 N j q cs - y + u‖
  rw [norm_add_sq_real,inner_sub_left,h] at p
  linarith only [p]

theorem commonDual (D : A.Links1262 N j) (q y u : Field A N j)
    (hq : AEStronglyMeasurable[record g D] q (law A N j))
    (hu : A.predict1262 N j D u = 0)
    (vis : A.visible1262 N j u) (vy : A.visible1262 N j y) (cs : List Color) :
    A.credit1262 N j q y cs ≤ ‖y-u‖^2 := by
  rw [A.creditIdentity N j q y vy,norm_sub_sq_real y u]
  linarith only [A.dualBound N j D q y u hq hu vis cs]

/-- Two different visible readings with the same D projection give one
and the same credit, even for an asymmetric sweep. -/
theorem mirrorIdentity (D : A.Links1262 N j) (q y w : Field A N j)
    (hq : AEStronglyMeasurable[record g D] q (law A N j))
    (heq : A.predict1262 N j D y = A.predict1262 N j D w)
    (vis : A.visible1262 N j y) (vw : A.visible1262 N j w)
    (hn : ‖y‖^2 = ‖w‖^2) (cs : List Color) :
    2 * (A.credit1262 N j q y cs - ⟪y,w⟫) +
      2 * ‖A.sweep1262 N j q cs - (1/2 : ℝ) • (y+w)‖^2 =
      ‖y‖^2 - ⟪y,w⟫ := by
  have h : ⟪q,w⟫ = ⟪q,y⟫ := by
    rw [A.predictionPairing N j D y q hq,A.predictionPairing N j D w q hq,heq]
  unfold credit1262
  rw [norm_sub_sq_real,real_inner_smul_right,inner_add_right,A.keeps1262 N j q y vis,
      A.keeps1262 N j q w vw,h,norm_smul,mul_pow,Real.norm_eq_abs,
      abs_of_pos (by norm_num : (0:ℝ)<1/2),norm_add_sq_real]
  linarith only [hn]

theorem farCorrection (o r y w u v : Field A N j)
    (hy : ⟪o-y,r⟫ = 0) (hw : ⟪o,r-w⟫ = 0)
    (hu : ⟪o-u,r-w⟫ = 0) (hv : ⟪u-y,r-v⟫ = 0)
    (hn : ‖u-y‖ = ‖v-w‖) :
    ⟪y,w⟫ - ⟪o,r⟫ = ⟪u-y,v-w⟫ ∧ |⟪y,w⟫ - ⟪o,r⟫| ≤ ‖u-y‖^2 := by
  have e : ⟪y,w⟫ - ⟪o,r⟫ = ⟪u-y,v-w⟫ := by
    simp only [inner_sub_left,inner_sub_right] at hy hw hu hv ⊢
    linarith only [hy,hw,hu,hv]
  refine ⟨e, ?_⟩
  rw [e,sq]
  exact (abs_real_inner_le_norm (u-y) (v-w)).trans_eq (by rw [hn])

#print axioms dualBound
#print axioms commonDual
#print axioms mirrorIdentity
#print axioms farCorrection
end WyattYM.Selection

