import YMLiftCostBlind
open YMRotations Function MeasureTheory Metric Finset
open scoped Quaternion
noncomputable section
namespace YMLiftCost
local instance : MeasurableSpace Q := borel Q
local instance : BorelSpace Q := ⟨rfl⟩
local instance : CompactSpace Q := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)
set_option maxRecDepth 9000
variable {L P K : Type} [DecidableEq L] [Fintype L] [Fintype P] [Fintype K]
variable (A B C D : P → L) (β : ℝ)

omit [Fintype L] in
theorem four (S : Square L) : (edges S).card = 4 := by
  obtain ⟨ab,ac,ad,bc,bd,cd⟩ := S.diff
  simp [edges,ab,ac,ad,bc,bd,cd]

omit [DecidableEq L] [Fintype L] in
theorem traceContinuous (S : Square L) : Continuous (trace S) :=
  (continuous_coord 0).comp (YMAction.continuous_plaquette S.a S.b S.c S.d)

def pair (S : Square L) (f : (L → Q) → ℝ) :=
  ∫ U, test A B C D β S U * f U ∂μ A B C D β

theorem dualOff (S T : Square L) (hne : edges S ≠ edges T) :
    pair A B C D β S (trace T) = 0 := by
  have hn : ¬ edges S ⊆ edges T := by
    intro h
    exact hne (Finset.eq_of_subset_of_card_le h (by rw [four,four]))
  obtain ⟨j,hj,hjt⟩ := Finset.not_subset.mp hn
  apply orthogonal A B C D β S j hj
  intro U v
  simp only [edges,mem_insert,mem_singleton,not_or] at hjt
  simp only [trace,YMProbeGauge.probe,update_of_ne (Ne.symm hjt.1),
    update_of_ne (Ne.symm hjt.2.1),update_of_ne (Ne.symm hjt.2.2.1),
    update_of_ne (Ne.symm hjt.2.2.2)]

theorem dualPos (S : Square L) : 0 < pair A B C D β S (trace S) := by
  change 0 < ∫ U, test A B C D β S U * trace S U
    ∂YMMeasure.law (YMHaar.normalized (L → Q)) (score A B C D β)
  have hs := score_cont A B C D β
  rw [YMLaw.integral_law _ _ hs]
  apply div_pos _ (YMWeight.partition_pos _ _ hs)
  simp_rw [mul_right_comm (test A B C D β S _) (trace S _), cancel,
    mul_right_comm (trace S _) (Real.exp _), ← sq]
  have h := ((traceContinuous S).pow 2).mul (outside_cont A B C D β S).rexp
  apply h.integral_pos_of_hasCompactSupport_nonneg_nonzero
    (HasCompactSupport.of_compactSpace _)
    (fun U => mul_nonneg (sq_nonneg _) (Real.exp_pos _).le) (x := 1)
  have h1 : trace S 1 = 1 := by
    simp only [trace, YMProbeGauge.probe, Pi.one_apply, inv_one, mul_one]
    rfl
  exact mul_ne_zero (pow_ne_zero _ (by rw [h1]; exact one_ne_zero)) (Real.exp_ne_zero _)

def loops (S : K → Square L) (v : K → ℝ) (U : L → Q) := ∑ i, v i * trace (S i) U

/-- A test per distinct plaquette support recovers every coefficient of the
finite single-plaquette span. The Wilson faces can contain arbitrary other terms. -/
theorem recover (S : K → Square L) (hS : Injective fun i => edges (S i))
    (v : K → ℝ) (i : K) :
    pair A B C D β (S i) (loops S v) / pair A B C D β (S i) (trace (S i)) = v i := by
  letI : IsProbabilityMeasure (μ A B C D β) :=
    YMMeasure.wilsonProbability A B C D _ (continuous_coord 0) β
  have hi (k : K) : Integrable (fun U => test A B C D β (S i) U *
      (v k * trace (S k) U)) (μ A B C D β) :=
    ((test_cont A B C D β (S i)).mul (continuous_const.mul (traceContinuous _))).integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _)
  rw [div_eq_iff (dualPos A B C D β (S i)).ne']
  unfold pair loops
  simp_rw [Finset.mul_sum]
  rw [integral_finsetSum _ (fun k _ => hi k)]
  simp_rw [mul_left_comm (test A B C D β (S i) _) (v _), integral_const_mul]
  rw [Finset.sum_eq_single i]
  · intro k _ hk
    change v k * pair A B C D β (S i) (trace (S k)) = 0
    rw [dualOff A B C D β _ _ (fun h => hk (hS h).symm), mul_zero]
  · simp

theorem detect (S : K → Square L) (hS : Injective fun i => edges (S i))
    (v : K → ℝ) (i : K) (hi : v i ≠ 0) :
    0 < coeffSq A B C D β (S i) (loops S v) := by
  have h : pair A B C D β (S i) (loops S v) ≠ 0 := by
    intro hz
    have he := recover A B C D β S hS v i
    rw [hz, zero_div] at he
    exact hi he.symm
  exact div_pos (sq_pos_of_ne_zero h) (mass_pos A B C D β (S i))

open YMWitness18
def centerSquare (e : E ↪ L) : Square L where
  a := e ca
  b := e cb
  c := e cc
  d := e cd
  diff := by
    simp only [ne_eq, EmbeddingLike.apply_eq_iff_eq,Subtype.ext_iff]
    simp [ca,cb,cc,cd,ι,YMFlip.central]

theorem repair (e : E ↪ L) :
    (∀ i : I, coeffSq A B C D β (embedded e i) (centralRead e) = 0) ∧
    0 < coeffSq A B C D β (centerSquare e) (centralRead e) :=
  ⟨(centralBlind A B C D β e).1,
   div_pos (pow_pos (dualPos A B C D β (centerSquare e)) 2)
     (mass_pos A B C D β (centerSquare e))⟩

#print axioms four
#print axioms traceContinuous
#print axioms dualOff
#print axioms dualPos
#print axioms recover
#print axioms detect
#print axioms repair
end YMLiftCost
