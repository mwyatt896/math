import WyattRun
open MeasureTheory Filter
open scoped Topology
noncomputable section
namespace WyattYM
variable {X : Type} [MetricSpace X] [CompactSpace X] [MeasurableSpace X] [BorelSpace X]
  (μ : Measure X) [IsProbabilityMeasure μ]

theorem phaseIntegrable {E : Type} [NormedAddCommGroup E] [SecondCountableTopology E]
    {f : X → E} (hf : Continuous f) : Integrable f μ :=
  hf.integrable_of_hasCompactSupport (isClosed_tsupport _).isCompact

theorem phaseContinuous (G : X → ℝ) (hc : Continuous G) (q : C(X,ℂ)) :
    ContinuousAt (fun p : C(X,ℂ) => ∫ i, ‖p i‖^2 * G i ∂μ) q := by
  apply continuousAt_of_dominated (F := fun (p : C(X,ℂ)) i => ‖p i‖^2 * G i)
    (bound := fun i => (‖q‖+1)^2 * ‖G i‖)
  · exact Eventually.of_forall (fun p => ((p.continuous.norm.pow 2).mul hc).aestronglyMeasurable)
  · filter_upwards [continuous_norm.continuousAt.eventually
      (gt_mem_nhds (show ‖q‖ < ‖q‖+1 by linarith))] with p hp
    refine Eventually.of_forall (fun i => ?_)
    rw [norm_mul,Real.norm_of_nonneg (sq_nonneg _)]
    exact mul_le_mul_of_nonneg_right
      (pow_le_pow_left₀ (norm_nonneg _) ((p.norm_coe_le_norm i).trans hp.le) _) (norm_nonneg _)
  · exact phaseIntegrable μ (continuous_const.mul hc.norm)
  · refine Eventually.of_forall (fun i => ?_)
    have h : Continuous (fun p : C(X,ℂ) => p i) := continuous_eval_const _
    exact ((h.norm.pow 2).mul continuous_const).continuousAt

variable [μ.IsOpenPosMeasure] (P : StarSubalgebra ℂ C(X,ℂ))
    (dense : ∀ (f : C(X,ℂ)) (ε : ℝ), 0 < ε → ∃ p ∈ P, ‖p - f‖ < ε)

include dense in
theorem phasePositive (x : X) (G : X → ℝ) (hc : Continuous G) (hx : 0 < G x) :
    ∃ p ∈ P, 0 < ∫ i, ‖p i‖^2 * G i ∂μ := by
  let f : C(X,ℂ) := ⟨fun i => (max (G i) 0 : ℝ),by fun_prop⟩
  have pos : 0 < ∫ i, ‖f i‖^2 * G i ∂μ := by
    have cont := (f.continuous.norm.pow 2).mul hc
    apply integral_pos_of_integrable_nonneg_nonzero (x:=x) cont (phaseIntegrable μ cont)
    · intro i
      rcases le_total 0 (G i) with h | h
      · exact mul_nonneg (sq_nonneg _) h
      · simp [f,max_eq_right h]
    · change ‖f x‖^2 * G x ≠ 0
      simp only [f,ContinuousMap.coe_mk,max_eq_left hx.le,Complex.norm_real,Real.norm_eq_abs,
        abs_of_pos hx]
      positivity
  have ev : ∀ᶠ p : C(X,ℂ) in 𝓝 f, 0 < ∫ i, ‖p i‖^2 * G i ∂μ :=
    (phaseContinuous μ G hc f).eventually (lt_mem_nhds pos)
  obtain ⟨r,hr,h⟩ := Metric.eventually_nhds_iff.mp ev
  obtain ⟨p,hp,near⟩ := dense f r hr
  exact ⟨p,hp,h (by rwa [dist_eq_norm])⟩

#print axioms phaseIntegrable
#print axioms phaseContinuous
#print axioms phasePositive

include dense in
theorem phaseNormalized (x : X) (G : X → ℝ) (hc : Continuous G) (hx : 0 < G x) :
    ∃ p ∈ P, (∫ i, ‖p i‖^2 ∂μ) = 1 ∧ 0 < ∫ i, ‖p i‖^2 * G i ∂μ := by
  obtain ⟨q,hq,h⟩ := phasePositive μ P dense x G hc hx
  have some : ∃ i, q i ≠ 0 := by
    by_contra! zero
    simp [zero] at h
  obtain ⟨i,hi⟩ := some
  let m := ∫ i, ‖q i‖^2 ∂μ
  have hm : 0 < m := by
    have hc' := q.continuous.norm.pow 2
    exact integral_pos_of_integrable_nonneg_nonzero (x:=i) hc' (phaseIntegrable μ hc')
      (fun _ => sq_nonneg _) (pow_ne_zero _ (norm_ne_zero_iff.mpr hi))
  let a : ℂ := ((Real.sqrt m)⁻¹ : ℝ)
  have ha : ‖a‖^2 = m⁻¹ := by
    rw [show a = _ from rfl,Complex.norm_real,Real.norm_eq_abs,sq_abs,inv_pow,Real.sq_sqrt hm.le]
  have point (i : X) : ‖(a • q) i‖^2 = m⁻¹ * ‖q i‖^2 := by
    rw [ContinuousMap.smul_apply,norm_smul,mul_pow,ha]
  refine ⟨a • q,P.smul_mem hq a,?_,?_⟩
  · simp only [point,integral_const_mul]
    exact inv_mul_cancel₀ hm.ne'
  · simp only [point,mul_assoc,integral_const_mul]
    exact mul_pos (inv_pos.mpr hm) h

#print axioms phaseNormalized

omit [μ.IsOpenPosMeasure] in
theorem phaseApprox (x : X) (G : X → ℝ) (hc : Continuous G)
    (p : C(X,ℂ)) (mass : (∫ i, ‖p i‖^2 ∂μ) = 1) (pos : 0 < ∫ i, ‖p i‖^2 * G i ∂μ)
    (F : C(X,ℂ)) {ε : ℝ} (test : ∀ i, G i ≤ ε - ‖F i - F x‖) :
    ‖(∫ i, (‖p i‖^2 : ℂ) * F i ∂μ) - F x‖ < ε := by
  have cp : Continuous (fun i => ‖p i‖^2) := p.continuous.norm.pow 2
  have cq : Continuous (fun i => (‖p i‖^2 : ℂ)) := by fun_prop
  have cf : Continuous (fun i => ‖F i - F x‖) := (F.continuous.sub continuous_const).norm
  have hb : 0 < ∫ i, ‖p i‖^2 * ε - ‖p i‖^2 * ‖F i - F x‖ ∂μ := by
    exact pos.trans_le (integral_mono (phaseIntegrable μ (cp.mul hc))
      (phaseIntegrable μ ((cp.mul continuous_const).sub (cp.mul cf)))
      (fun i => by
        change ‖p i‖^2 * G i ≤ ‖p i‖^2 * ε - ‖p i‖^2 * ‖F i - F x‖
        rw [← mul_sub]
        exact mul_le_mul_of_nonneg_left (test i) (sq_nonneg _)))
  rw [integral_sub (f:=fun i => ‖p i‖^2 * ε) (g:=fun i => ‖p i‖^2 * ‖F i - F x‖)
    (phaseIntegrable μ (cp.mul continuous_const))
    (phaseIntegrable μ (cp.mul cf)),integral_mul_const,mass,one_mul] at hb
  have scalar : (∫ i, (‖p i‖^2 : ℂ) ∂μ) = 1 := by
    simp only [← Complex.ofReal_pow,integral_complex_ofReal,mass,Complex.ofReal_one]
  have eq : (∫ i, (‖p i‖^2 : ℂ) * F i ∂μ) - F x =
      ∫ i, (‖p i‖^2 : ℂ) * (F i - F x) ∂μ := by
    simp only [mul_sub]
    rw [integral_sub (f:=fun i => (‖p i‖^2 : ℂ) * F i) (g:=fun i => (‖p i‖^2 : ℂ) * F x)
      (phaseIntegrable μ (cq.mul F.continuous))
      (phaseIntegrable μ (cq.mul continuous_const)),integral_mul_const,scalar,one_mul]
  rw [eq]
  refine (norm_integral_le_integral_norm _).trans_lt ?_
  simpa only [norm_mul,norm_pow,Complex.norm_real,Real.norm_eq_abs,abs_norm] using sub_pos.mp hb

#print axioms phaseApprox

include dense in
/-- A single polynomial square density of mass one selects the target
phase on any prescribed finite list of continuous observables. -/
theorem phaseFilter (x : X) {m : ℕ} (F : Fin m → C(X,ℂ)) {ε : ℝ} (hε : 0 < ε) :
    ∃ p ∈ P, (∫ i, ‖p i‖^2 ∂μ) = 1 ∧ ∀ k, ‖(∫ i, (‖p i‖^2 : ℂ) * F k i ∂μ) - F k x‖ < ε := by
  let G : X → ℝ := fun i => ε - ∑ k, ‖F k i - F k x‖
  have hc : Continuous G := by unfold G; fun_prop
  have hx : 0 < G x := by simpa [G]
  obtain ⟨p,hp,mass,pos⟩ := phaseNormalized μ P dense x G hc hx
  refine ⟨p,hp,mass,fun k => phaseApprox μ x G hc p mass pos (F k) (fun i => ?_)⟩
  exact sub_le_sub_left (Finset.single_le_sum (f := fun k => ‖F k i - F k x‖)
    (fun _ _ => norm_nonneg _) (Finset.mem_univ k)) _

#print axioms phaseFilter
end WyattYM

