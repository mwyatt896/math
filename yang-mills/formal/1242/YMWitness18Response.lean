import YMLiftCost18
open YMFlip YMRotations MeasureTheory Metric
open scoped Quaternion
noncomputable section
namespace YMWitness18
set_option maxHeartbeats 1600000
set_option maxRecDepth 8000
local instance : MeasurableSpace Q := borel Q
local instance : BorelSpace Q := ⟨rfl⟩
local instance : CompactSpace Q := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)

theorem privateVisible (i k : I) (h : i ≠ k) : ι i ∉ YMLiftCost.edges (S k) := by
  simp only [YMLiftCost.edges,S,ι,Finset.mem_insert,Finset.mem_singleton,Subtype.ext_iff]
  have hi := List.mem_toFinset.mp i.property
  have hk := List.mem_toFinset.mp k.property
  obtain ⟨_,_,_,_,ho,_,hc,_,hd⟩ := separated hk
  have h₁ : i.val ≠ k.val := fun he => h (Subtype.ext he)
  have h₂ : i.val ≠ other k.val := fun he => ho (he ▸ hi)
  have h₃ : i.val ≠ c k.val := fun he => hc (he ▸ hi)
  have h₄ : i.val ≠ d k.val := fun he => hd (he ▸ hi)
  rcases (squares _ hk).2.2.2.2.2 with ⟨ha,hb⟩ | ⟨hb,ha⟩ <;>
    rw [ha,hb] <;> simp only [h₁,h₂,h₃,h₄,or_self,not_false_eq_true]

theorem trace_cont {D : Type} (s : YMLiftCost.Square D) :
    Continuous (YMLiftCost.trace s) :=
  (continuous_coord 0).comp (YMAction.continuous_plaquette s.a s.b s.c s.d)

variable {L P : Type} [DecidableEq L] [Fintype L] [Fintype P]
    (e : E ↪ L) (A B C D : P → L) (β : ℝ)

def response (i : I) (f : (L → Q) → ℝ) : ℝ :=
  ∫ U, YMLiftCost.test A B C D β (YMLiftCost.embedded e i) U * f U ∂YMLiftCost.μ A B C D β

def lead (i : I) := response e A B C D β i (YMLiftCost.trace (YMLiftCost.embedded e i))

theorem lead_pos (i : I) : 0 < lead e A B C D β i := by
  change 0 < ∫ U, YMLiftCost.test A B C D β (YMLiftCost.embedded e i) U * YMLiftCost.trace (YMLiftCost.embedded e i) U
    ∂YMMeasure.law (YMHaar.normalized (L → Q)) (YMLiftCost.score A B C D β)
  have hs := YMLiftCost.score_cont A B C D β
  rw [YMLaw.integral_law _ _ hs]
  apply div_pos _ (YMWeight.partition_pos _ _ hs)
  have h := ((YMLiftCost.test_cont A B C D β (YMLiftCost.embedded e i)).mul (trace_cont (YMLiftCost.embedded e i))).mul hs.rexp
  apply h.integral_pos_of_hasCompactSupport_nonneg_nonzero
    (HasCompactSupport.of_compactSpace _) _ (x := 1)
  · have h1 : YMLiftCost.trace (YMLiftCost.embedded e i) 1 = 1 := by
      simp only [YMLiftCost.trace, YMProbeGauge.probe, Pi.one_apply, inv_one, mul_one]
      rfl
    change YMLiftCost.test A B C D β (YMLiftCost.embedded e i) 1 * YMLiftCost.trace (YMLiftCost.embedded e i) 1 *
      Real.exp (YMLiftCost.score A B C D β 1) ≠ 0
    rw [YMLiftCost.test, h1, one_mul, mul_one]
    exact mul_ne_zero (Real.exp_ne_zero _) (Real.exp_ne_zero _)
  · intro U
    change 0 ≤ YMLiftCost.test A B C D β (YMLiftCost.embedded e i) U * YMLiftCost.trace (YMLiftCost.embedded e i) U *
      Real.exp (YMLiftCost.score A B C D β U)
    rw [YMLiftCost.test, mul_right_comm (YMLiftCost.trace (YMLiftCost.embedded e i) U), ← sq]
    exact mul_nonneg (mul_nonneg (sq_nonneg _) (Real.exp_pos _).le) (Real.exp_pos _).le

theorem off_diag (i k : I) (hne : i ≠ k) :
    response e A B C D β i (YMLiftCost.trace (YMLiftCost.embedded e k)) = 0 := by
  apply YMLiftCost.orthogonal A B C D β (YMLiftCost.embedded e i) (e (ι i)) (YMLiftCost.edgeMap e i _ (edgeI i))
  intro U v
  have h : e (ι i) ∉ YMLiftCost.edges (YMLiftCost.embedded e k) := by
    simp only [YMLiftCost.edges, YMLiftCost.embedded, Finset.mem_insert, Finset.mem_singleton,
      EmbeddingLike.apply_eq_iff_eq]
    simpa only [YMLiftCost.edges, Finset.mem_insert, Finset.mem_singleton] using privateVisible i k hne
  simp only [YMLiftCost.edges, Finset.mem_insert, Finset.mem_singleton,not_or] at h
  simp only [YMLiftCost.trace, YMProbeGauge.probe,
    Function.update_of_ne (Ne.symm h.1), Function.update_of_ne (Ne.symm h.2.1),
    Function.update_of_ne (Ne.symm h.2.2.1), Function.update_of_ne (Ne.symm h.2.2.2)]

def combo (v : I → ℝ) (U : L → Q) : ℝ :=
  ∑ k : I, v k * YMLiftCost.trace (YMLiftCost.embedded e k) U

omit [Fintype L] [DecidableEq L] in
theorem combo_cont (v : I → ℝ) : Continuous (combo e v) := by
  exact continuous_finsetSum _ (fun i _ => continuous_const.mul (trace_cont (YMLiftCost.embedded e i)))

variable {V : Type} (s t : L → V)
    (hs : ∀ i, YMGauge.Face s t (YMLiftCost.embedded e i).a (YMLiftCost.embedded e i).b
      (YMLiftCost.embedded e i).c (YMLiftCost.embedded e i).d)

include hs in
omit [Fintype L] [DecidableEq L] in
theorem combo_gauge (v : I → ℝ) (g : V → Q) (U : L → Q) :
    combo e v (YMGauge.gauge s t g U) =
    combo e v U := by
  refine Finset.sum_congr rfl (fun i _ => congrArg (v i * ·) ?_)
  exact YMProbeGauge.closed (hs i) g U

theorem diagonal (i : I) (v : I → ℝ) :
    response e A B C D β i (combo e v) = v i * lead e A B C D β i := by
  letI : IsProbabilityMeasure (YMLiftCost.μ A B C D β) :=
    YMMeasure.wilsonProbability A B C D _ (continuous_coord 0) β
  have ht := YMLiftCost.test_cont A B C D β (YMLiftCost.embedded e i)
  have hi (k : I) : Integrable (fun U => YMLiftCost.test A B C D β (YMLiftCost.embedded e i) U *
      (v k * YMLiftCost.trace (YMLiftCost.embedded e k) U)) (YMLiftCost.μ A B C D β) :=
    (ht.mul (continuous_const.mul (trace_cont _))).integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _)
  unfold response combo
  simp_rw [Finset.mul_sum]
  rw [integral_finsetSum _ (fun k _ => hi k)]
  simp_rw [mul_left_comm (YMLiftCost.test A B C D β (YMLiftCost.embedded e i) _) (v _), integral_const_mul]
  change ∑ k : I, v k * response e A B C D β i (YMLiftCost.trace (YMLiftCost.embedded e k)) = _
  rw [Finset.sum_eq_single i]
  · rfl
  · intro k _ hk
    rw [off_diag e A B C D β i k hk.symm, mul_zero]
  · simp

include hs in
/-- Arbitrary signed averaged data under one finite Wilson law. -/
theorem realize (q : I → ℝ) :
    ∃ f : (L → Q) → ℝ, Continuous f ∧
      (∀ (g : V → Q) (U : L → Q),
        f (YMGauge.gauge s t g U) = f U) ∧
      (∀ i, response e A B C D β i f = q i) := by
  let v := fun i => q i / lead e A B C D β i
  refine ⟨combo e v, combo_cont e v, combo_gauge e s t hs v, fun i => ?_⟩
  rw [diagonal]
  exact div_mul_cancel₀ _ (lead_pos e A B C D β i).ne'

include hs in
theorem realize_normalized (q : I → ℝ) :
    ∃ f : (L → Q) → ℝ, Continuous f ∧
      (∀ (g : V → Q) (U : L → Q),
        f (YMGauge.gauge s t g U) = f U) ∧
      (∀ i, response e A B C D β i f / Real.sqrt (YMLiftCost.mass A B C D β (YMLiftCost.embedded e i)) = q i) ∧
      (∀ i, YMLiftCost.coeffSq A B C D β (YMLiftCost.embedded e i) f = q i ^ 2) := by
  obtain ⟨f,hf,hg,hq⟩ := realize e A B C D β s t hs (fun i => q i * Real.sqrt (YMLiftCost.mass A B C D β (YMLiftCost.embedded e i)))
  refine ⟨f,hf,hg,fun i => ?_, fun i => ?_⟩
  · rw [hq, mul_div_cancel_right₀ _ (Real.sqrt_pos.mpr (YMLiftCost.mass_pos A B C D β (YMLiftCost.embedded e i))).ne']
  · change response e A B C D β i f ^ 2 / YMLiftCost.mass A B C D β (YMLiftCost.embedded e i) = _
    have hm := YMLiftCost.mass_pos A B C D β (YMLiftCost.embedded e i)
    rw [hq, mul_pow, Real.sq_sqrt hm.le, mul_div_cancel_right₀ _ hm.ne']

def realizes (q : I → ℝ) (f : (L → Q) → ℝ) : Prop :=
  ∀ i, response e A B C D β i f /
    Real.sqrt (YMLiftCost.mass A B C D β (YMLiftCost.embedded e i)) = q i

include hs in
/-- Every signed vector is attainable by one continuous gauge-invariant f.
Every continuous realization, whether invariant or not, pays both energy costs. -/
theorem attainable_cost (q : I → ℝ) :
    (∃ f : (L → Q) → ℝ, Continuous f ∧
      (∀ (g : V → Q) (U : L → Q), f (YMGauge.gauge s t g U) = f U) ∧
      realizes e A B C D β q f) ∧
    (∀ f : (L → Q) → ℝ, Continuous f → realizes e A B C D β q f →
      13/6 * (∑ i, q i ^ 2) ≤ ∑ j, YMLiftCost.energy A B C D β (e (κ j)) f ∧
      19/6 * (∑ i, q i ^ 2) ≤ ∑ j, YMLiftCost.energy A B C D β j f) := by
  constructor
  · obtain ⟨f,hf,hg,hr,_⟩ := realize_normalized e A B C D β s t hs q
    exact ⟨f,hf,hg,hr⟩
  · intro f hf hr
    have hq (i : I) : YMLiftCost.coeffSq A B C D β (YMLiftCost.embedded e i) f = q i ^ 2 := by
      have hm := YMLiftCost.mass_pos A B C D β (YMLiftCost.embedded e i)
      rw [← hr i, div_pow, Real.sq_sqrt hm.le]
      rfl
    obtain ⟨he,ht⟩ := YMLiftCost.wilson18 e A B C D β f hf
    simp_rw [hq] at he ht
    exact ⟨he, by linarith⟩

#print axioms attainable_cost
#print axioms realize_normalized
#print axioms privateVisible
#print axioms trace_cont
#print axioms lead_pos
#print axioms off_diag
#print axioms combo_cont
#print axioms combo_gauge
#print axioms diagonal
#print axioms realize
end YMWitness18
