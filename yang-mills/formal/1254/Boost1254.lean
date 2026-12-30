import YM.Mink.Boost
import WyattDensePassage
import WyattTraceExcite
noncomputable section
open YM YangMills YM.Mink Filter
open scoped InnerProductSpace Topology
namespace WyattBoost
variable {H : HilbertSpace} {L : FieldLabels} (V : WightmanTheory H L)

def boost (e : Ray) : ProperLorentz := ⟨(e.boost (Real.log 2)).val, (e.boost (Real.log 2)).property⟩
def sym (e : Ray) := V.poincare.coordinates.symm (boost e, 0)
def null (e : Ray) (r : ℝ) : E4 := position (r • e.val) r

theorem twice (e : Ray) (r : ℝ) :
    (boost e).val.val (null e r) = null e (2*r) := by
  change e.shift (Real.log 2) _ = _
  have hs : Real.cosh (Real.log 2) + Real.sinh (Real.log 2) = 2 := by
    rw [Real.cosh_eq, Real.sinh_eq, Real.exp_log (by norm_num : (0:ℝ)<2)]
    ring
  have h : e.along (null e r) = r := by
    simp [Ray.along,null,real_inner_smul_left,e.property]
  apply ext_by
  · rw [Ray.newSpace,h]
    simp only [null,spatial_position,time_position,← add_smul]
    congr 1; linear_combination r*hs
  rw [Ray.newClock,h]
  simp only [null,time_position]
  linear_combination r*hs

theorem transport (e : Ray) (a : Spacetime) :
    (V.poincare.onStates (sym V e)).comp (V.translations.operator a) =
    (V.translations.operator ((boost e).val.val a)).comp (V.poincare.onStates (sym V e)) := by
  rw [← V.translationCompatibility,← V.translationCompatibility,
    ← V.poincare.composition,← V.poincare.composition]
  congr 1
  apply V.poincare.coordinates.injective
  apply Prod.ext
  · apply Subtype.ext
    rw [(V.poincare.productCoordinates _ _).1, (V.poincare.productCoordinates _ _).1,
      (V.poincare.translationCoordinates _).1,(V.poincare.translationCoordinates _).1,mul_one,one_mul]
  rw [(V.poincare.productCoordinates _ _).2, (V.poincare.productCoordinates _ _).2,
    (V.poincare.translationCoordinates _).1, (V.poincare.translationCoordinates _).2,
    (V.poincare.translationCoordinates _).2]
  simp [sym]


theorem invariant (x : H.carrier) (e : Ray) (c : ℂ)
    (hc : V.poincare.onStates (sym V e) x = c • x) (r : ℝ) :
    V.translations.operator (null e r) x = x := by
  by_cases hx : x = 0
  · simp [hx]
  have unit : ‖c‖ = 1 := by
    have h := V.poincare.unitary (sym V e) x
    rw [hc,norm_smul] at h
    exact mul_right_cancel₀ (norm_ne_zero_iff.mpr hx) (h.trans (one_mul _).symm)
  let f (a : Spacetime) := ‖V.translations.operator a x - x‖
  have step (t : ℝ) : f (null e (2*t)) = f (null e t) := by
    have h := V.poincare.unitary (sym V e) (V.translations.operator (null e t) x - x)
    have g := DFunLike.congr_fun (transport V e (null e t)) x
    simp only [ContinuousLinearMap.comp_apply,twice] at g
    rw [map_sub,g,hc,map_smul,← smul_sub,norm_smul,unit,one_mul] at h
    exact h
  let u (n : ℕ) := (1/2:ℝ)^n
  have eq (n : ℕ) : f (u n • null e r) = f (null e r) := by
    have sm (t : ℝ) : t • null e r = null e (t*r) := by
      apply ext_by <;> simp [null,mul_smul]
    rw [sm]
    induction n with
    | zero => simp [u]
    | succ n ih =>
      rw [← step,show 2*(u (n+1)*r) = u n*r by unfold u;rw [pow_succ];ring,ih]
  have tend : Tendsto u atTop (𝓝 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
  have cf : Continuous f := ((V.translations.stronglyContinuous x).sub continuous_const).norm
  have lim := (cf.tendsto _).comp (tend.smul_const (null e r))
  simp only [Function.comp_def,eq,zero_smul] at lim
  have h := tendsto_nhds_unique lim tendsto_const_nhds
  apply sub_eq_zero.mp
  apply norm_eq_zero.mp
  simpa [f,V.translations.identity] using h.symm

theorem decompose (a : E4) : ∃ (e d : Ray) (r s : ℝ), null e r + null d s = a := by
  have aux (v : Space3) : ∃ e : Ray, ‖v‖ • e.val = v := by
    by_cases hv : v = 0
    · exact ⟨Ray.fromAxis 0,by simp [hv]⟩
    have h := norm_pos_iff.mpr hv
    exact ⟨⟨‖v‖⁻¹ • v,by rw [norm_smul,Real.norm_eq_abs,abs_of_pos (inv_pos.mpr h),
      inv_mul_cancel₀ h.ne']⟩,smul_inv_smul₀ h.ne' _⟩
  obtain ⟨e,he⟩ := aux (YM.spatial a)
  let d : Ray := ⟨-e.val,by simp [e.property]⟩
  refine ⟨e,d,(YM.time a+‖YM.spatial a‖)/2,(YM.time a-‖YM.spatial a‖)/2,?_⟩
  apply ext_by
  · simp only [null,rest_add,spatial_position,d,smul_neg,← sub_eq_add_neg,← sub_smul]
    rw [show (YM.time a+‖YM.spatial a‖)/2-(YM.time a-‖YM.spatial a‖)/2 = ‖YM.spatial a‖ by ring,he]
  simp only [null,clock_add,time_position]
  ring

theorem independent (laws : V.Axioms) (x : H.carrier) (hx : x ≠ 0)
    (hz : ⟪V.fields.vacuum.1,x⟫_ℂ = 0) :
    ∃ e : Ray, ⟪V.fields.vacuum.1,V.poincare.onStates (sym V e) x⟫_ℂ = 0 ∧
      ∀ c : ℂ, V.poincare.onStates (sym V e) x ≠ c • x := by
  have cen (e : Ray) : ⟪V.fields.vacuum.1,V.poincare.onStates (sym V e) x⟫_ℂ = 0 := by
    let U : H.carrier →ₗᵢ[ℂ] H.carrier :=
      ⟨(V.poincare.onStates (sym V e)).toLinearMap,V.poincare.unitary _⟩
    have z := U.inner_map_map V.fields.vacuum.1 x
    change ⟪V.poincare.onStates _ V.fields.vacuum.1,V.poincare.onStates _ x⟫_ℂ = _ at z
    rwa [laws.w2.vacuumInvariant,hz] at z
  by_contra! contra
  have inv (e : Ray) (r : ℝ) : V.translations.operator (null e r) x = x := by
    obtain ⟨c,hc⟩ := contra e (cen e)
    exact invariant V x e c hc r
  have fixall (a : Spacetime) : V.translations.operator a x = x := by
    obtain ⟨e,d,r,s,eq⟩ := decompose a
    rw [← eq,← V.translations.add,ContinuousLinearMap.comp_apply,inv,inv]
  obtain ⟨c,h⟩ := laws.w0.uniqueVacuum x fixall
  rw [← h,inner_smul_right,inner_self_eq_norm_sq_to_K,laws.w1.domain.normalizedVacuum] at hz
  have hc : c = 0 := by simpa using hz
  apply hx
  rw [← h,hc,zero_smul]

theorem pair {g : GaugeGroup} (A : WyattYM.Selection g) :
    ∃ x ∈ A.wordCore, x ≠ 0 ∧ ∃ e : Ray,
      A.T.theory.poincare.onStates (sym A.T.theory e) x ∈ A.wordCore ∧
      ∀ d : ℂ, A.T.theory.poincare.onStates (sym A.T.theory e) x ≠ d • x := by
  obtain ⟨v,f,c,hs⟩ := A.tokenExcitation
  dsimp only at hs
  let F := A.T.theory.fields
  let u := A.T.project v
  let x := (F.field (A.T.toLabel u.1 u.2) f F.vacuum).1 - c • F.vacuum.1
  have hdom : x ∈ F.domain :=
    F.domain.sub_mem (F.field (A.T.toLabel u.1 u.2) f F.vacuum).2
      (F.domain.smul_mem c F.vacuum.2)
  have core (y : A.T.H.carrier) (hd : y ∈ F.domain) (hz : ⟪F.vacuum.1,y⟫_ℂ = 0) :
      y ∈ A.wordCore := by
    rw [A.wordCore_eq]
    refine ⟨y,hd,?_⟩
    change A.subtractVacuum y = y
    rw [A.subtractVacuum_apply,hz,zero_smul,sub_zero]
  have laws := A.limit.reconstruction.axioms
  obtain ⟨e,hc,he⟩ := independent A.T.theory laws x hs.1 hs.2
  exact ⟨x,core x hdom hs.2,hs.1,e,core _ (laws.w2.domainInvariant _ hdom) hc,he⟩

#print axioms twice
#print axioms transport
#print axioms invariant
#print axioms decompose
#print axioms independent
#print axioms pair
end WyattBoost

