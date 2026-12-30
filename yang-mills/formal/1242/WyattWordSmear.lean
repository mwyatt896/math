import WyattWordSites
import WyattTraceBump

/- A separated unselected word is recovered at arbitrary complex accuracy by
a single localized, normalized test with the original tokens. The test is
fixed before taking the two limits. -/
open YangMills YangMills.Wilson YangMills.Wilson.ObservablePhases MeasureTheory Filter
open scoped Topology
set_option autoImplicit false
noncomputable section
namespace WyattYM.Selection

theorem smearNear {n : ℕ} {f : Points n → ℂ}
    (cf : ContinuousOn f (separated n)) {x : Points n}
    (hx : x ∈ separated n) {ε : ℝ} (he : 0 < ε)
    {U : Set (Points n)} (hu : U ∈ 𝓝 x) :
    ∃ t : SeparatedTest n, normalized t ∧ tsupport t ⊆ U ∧
      ‖(∫ y, t y * f y) - f x‖ < ε := by
  have hs := (separated n).isOpen.mem_nhds hx
  have near : {y | f y ∈ Metric.ball (f x) (ε/2)} ∈ 𝓝 x :=
    (cf.continuousAt hs).preimage_mem_nhds (Metric.ball_mem_nhds (f x) (half_pos he))
  obtain ⟨t,ht,sub,_⟩ := lowerSmear (f:=fun _ : Points n => (1:ℂ))
    continuousOn_const hx (δ:=0) (by norm_num) (inter_mem hu near)
  refine ⟨t,ht,fun _ hy => (sub hy).1,?_⟩
  have z (y : Points n) : ((t y).re : ℂ) = t y := Complex.ext rfl (ht.1 y).2.symm
  have mass : (∫ y, t y) = 1 := by
    calc
      _ = ∫ y, ((t y).re : ℂ) := integral_congr_ae (Eventually.of_forall fun y => (z y).symm)
      _ = 1 := by rw [integral_complex_ofReal,ht.2,Complex.ofReal_one]
  have prod : Continuous (⇑t * f) := by
    apply continuous_of_tsupport
    intro y hy
    exact t.contDiff.continuous.continuousAt.mul (cf.continuousAt
      ((separated n).isOpen.mem_nhds (t.tsupport_subset (tsupport_mul_subset_left hy))))
  have hi : Integrable (fun y => t y * f y) volume :=
    prod.integrable_of_hasCompactSupport t.hasCompactSupport.mul_right
  have it : Integrable (fun y => t y) volume :=
    t.contDiff.continuous.integrable_of_hasCompactSupport t.hasCompactSupport
  have hb : ∀ y, ‖t y * f y - t y * f x‖ ≤ (t y).re * (ε/2) := by
    intro y
    rw [← mul_sub,norm_mul]
    by_cases h : t y = 0
    · simp [h]
    have m : ‖t y‖ = (t y).re := by
      calc
        _ = ‖((t y).re : ℂ)‖ := congrArg (fun v : ℂ => ‖v‖) (z y).symm
        _ = _ := by rw [Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg (ht.1 y).1]
    rw [m]
    refine mul_le_mul_of_nonneg_left ?_ (ht.1 y).1
    rw [← dist_eq_norm]
    exact (Metric.mem_ball.mp (sub (subset_tsupport t h)).2).le
  have itr : Integrable (fun y => (t y).re) volume := it.re
  have bound := norm_integral_le_of_norm_le (itr.mul_const (ε/2)) (Eventually.of_forall hb)
  rw [integral_sub hi (it.mul_const (f x)), integral_mul_const,mass,one_mul,
      integral_mul_const,ht.2,one_mul] at bound
  exact bound.trans_lt (half_lt_self he)

variable {g : GaugeGroup} (A : Selection g)

theorem approximateWordAt (w : SeparatedWord A.C) (ε : ℝ) (he : 0 < ε)
    {U : Set (Points w.val.length)}
    (hu : U ∈ 𝓝 (WithLp.toLp 2 (fun i : Fin w.val.length => (w.val.get i).1) :
      Points w.val.length)) :
    ∃ t : SeparatedTest w.val.length, normalized t ∧ tsupport t ⊆ U ∧
      ∀ᶠ j : ℕ in atTop, ∀ᶠ N : ℕ in atTop,
        ‖A.C.smear N (A.order j) (fun i : Fin w.val.length => (w.val.get i).2) t -
          read A.T none w.val‖ < ε := by
  let labels := fun i : Fin w.val.length => (w.val.get i).2
  have cf := (A.limit.reconstruction.smooth none (A.T.project ∘ labels)).continuousOn
  obtain ⟨t,ht,hs,close⟩ := smearNear cf (A.wordSeparated w) he hu
  refine ⟨t,ht,hs,?_⟩
  obtain ⟨good,row,mesh,outer⟩ := A.converges w.val.length labels t
  have hc : (∫ x, t x * A.T.correlation none (A.T.project ∘ labels) x) ∈
      Metric.ball (read A.T none w.val) ε := by
    apply Metric.mem_ball.mpr
    rw [dist_eq_norm]
    exact close
  filter_upwards [good,outer.eventually (Metric.isOpen_ball.mem_nhds hc)] with j hj h
  filter_upwards [(mesh (A.order j) hj).eventually (Metric.isOpen_ball.mem_nhds h)] with N hN
  rw [← dist_eq_norm]
  exact Metric.mem_ball.mp hN

theorem approximateWord (w : SeparatedWord A.C) (ε : ℝ) (he : 0 < ε) :
    ∃ t : SeparatedTest w.val.length, normalized t ∧
      ∀ᶠ j : ℕ in atTop, ∀ᶠ N : ℕ in atTop,
        ‖A.C.smear N (A.order j) (fun i : Fin w.val.length => (w.val.get i).2) t -
          read A.T none w.val‖ < ε := by
  obtain ⟨t,ht,_,hc⟩ := A.approximateWordAt w ε he (U:=Set.univ) univ_mem
  exact ⟨t,ht,hc⟩

#print axioms smearNear
#print axioms approximateWordAt
#print axioms approximateWord
end WyattYM.Selection
