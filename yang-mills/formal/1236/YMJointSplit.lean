import YMJointApply

/-! A stronger decomposition of the normalized Wilson Gram matrix. Its matched
off-diagonal entries form a second Gram matrix plus a positive diagonal. -/
open MeasureTheory Function Finset YMRotations Metric YMLiftCost Real YMJointOrbit
open scoped Quaternion
noncomputable section
namespace YMJointWilson

local instance : MeasurableSpace Q := borel Q
local instance : BorelSpace Q := ⟨rfl⟩
local instance : CompactSpace Q := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)

theorem continuousFactor : Continuous Real.tanh := by
  simp_rw [show Real.tanh = fun x => (exp (2*x)-1)/(exp (2*x)+1) from funext tanhRatio]
  exact (((continuous_const.mul continuous_id).rexp).sub continuous_const).div
    (((continuous_const.mul continuous_id).rexp).add continuous_const)
    (fun x => by norm_num; linarith [exp_pos (2*x)])

theorem factorBound (B t : ℝ) (h : |t| ≤ B) : |tanh t| ≤ tanh B := by
  rw [tanhRatio t, abs_div, abs_of_pos (show 0 < exp (2*t)+1 by linarith [exp_pos (2*t)]),
    div_le_iff₀ (by linarith [exp_pos (2*t)]), abs_sub_comm, add_comm (exp (2*t))]
  exact factor B t h

theorem exactPair (t x : ℝ) :
    x + -exp (2*t)*x = -tanh t * x + -tanh (-t)*(-exp (2*t)*x) := by
  rw [tanh_neg, tanhRatio]
  have hp : exp (2*t)+1 ≠ 0 := by linarith [exp_pos (2*t)]
  field_simp
  ring

theorem exactFlip {X : Type*} [MeasurableSpace X] [TopologicalSpace X] [CompactSpace X]
    [BorelSpace X] (M : Measure X) [IsProbabilityMeasure M]
    (s : X → X) (hs : MeasurePreserving s M M) (es : MeasurableEmbedding s)
    (F t : X → ℝ) (hF : Continuous F) (ht : Continuous t)
    (odd : ∀ x, t (s x) = - t x) (sgn : ∀ x, F (s x) = -exp (2*t x) * F x) :
    (∫ x, F x ∂M) = ∫ x, -tanh (t x) * F x ∂M := by
  let G := fun x => -tanh (t x) * F x
  have hi : Integrable F M := hF.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hj : Integrable G M := (((continuousFactor.comp ht).neg).mul hF).integrable_of_hasCompactSupport
    (HasCompactSupport.of_compactSpace _)
  have hk : (∫ x, F x + F (s x) ∂M) = ∫ x, G x + G (s x) ∂M := by
    apply integral_congr_ae
    filter_upwards with x
    unfold G
    rw [odd, sgn]
    exact exactPair _ _
  have hi₁ : Integrable (fun x => F (s x)) M := hs.integrable_comp_of_integrable hi
  have hj₁ : Integrable (fun x => G (s x)) M := hs.integrable_comp_of_integrable hj
  rw [integral_add hi hi₁, integral_add hj hj₁, hs.integral_comp es F, hs.integral_comp es G] at hk
  change _ = ∫ x, G x ∂M
  linarith

variable {E P : Type} [DecidableEq E] [Fintype P] [Fintype E]
variable (a b c d : P → E) (β : ℝ)

def mulRead (S : Square E) (U : E → Q) := β * trace S U

omit [DecidableEq E] [Fintype E] in
theorem mulRead_cont (S : Square E) : Continuous (mulRead β S) :=
  continuous_const.mul ((continuous_coord 0).comp
    (YMAction.continuous_plaquette S.a S.b S.c S.d))

def w (S : Square E) (U : E → Q) :=
  -tanh (mulRead β S U) * v a b c d β S U

theorem w_cont (S : Square E) : Continuous (w a b c d β S) :=
  ((continuousFactor.comp (mulRead_cont β S)).neg).mul (v_cont a b c d β S)

def small (S T : Square E) :=
  ∫ U, w a b c d β S U * w a b c d β T U ∂μ a b c d β

theorem equalOff (S T : Square E) (j k : E) (p q : P)
    (h : Private a b c d S T j p) (g : Private a b c d T S k q) :
    entry a b c d β S T = small a b c d β S T := by
  let H := YMHaar.normalized (E → Q)
  let F := fun U => v a b c d β S U * v a b c d β T U * exp (score a b c d β U)
  let G := fun U => -tanh (mulRead β S U) * F U
  have hs := score_cont a b c d β
  have hf : Continuous F :=
    ((v_cont a b c d β S).mul (v_cont a b c d β T)).mul hs.rexp
  have hg : Continuous G :=
    ((continuousFactor.comp (mulRead_cont β S)).neg).mul hf
  have fp (U : E → Q) :
      F U = cross a b c d β S T U / (√(mass a b c d β S) * √(mass a b c d β T)) := by
    unfold F v cross
    rw [div_mul_div_comm, div_mul_eq_mul_div]
  have fs (U : E → Q) : F (move j U) = -exp (2 * mulRead β S U) * F U := by
    rw [fp, sign a b c d β S T j p h, fp, mul_div_assoc, mulRead]
  have ft (U : E → Q) : F (move k U) = -exp (2 * mulRead β T U) * F U := by
    have hr (W) : cross a b c d β S T W = cross a b c d β T S W := by
      unfold cross
      rw [mul_comm (test a b c d β S W)]
    rw [fp, hr, sign a b c d β T S k q g, fp, hr, mul_div_assoc, mulRead]
  have gt (U : E → Q) : G (move k U) = -exp (2 * mulRead β T U) * G U := by
    unfold G
    rw [ft]
    unfold mulRead
    rw [unchanged S k g.other]
    ring
  have oS (U : E → Q) : mulRead β S (move j U) = -mulRead β S U := by
    rw [mulRead, move, flip S j h.own, mul_neg, mulRead]
  have oT (U : E → Q) : mulRead β T (move k U) = -mulRead β T U := by
    rw [mulRead, move, flip T k g.own, mul_neg, mulRead]
  have hi : (∫ U, F U ∂H) = ∫ U, G U ∂H :=
    exactFlip H _ (invariance j).1 (invariance j).2 F _ hf (mulRead_cont β S) oS fs
  have hj := exactFlip H _ (invariance k).1 (invariance k).2 G _ hg (mulRead_cont β T) oT gt
  have law : μ a b c d β = YMMeasure.law H (score a b c d β) := rfl
  rw [entry, small, law, YMLaw.integral_law _ _ hs, YMLaw.integral_law _ _ hs]
  congr 1
  refine (hi.trans hj).trans ?_
  apply integral_congr_ae
  filter_upwards with U
  unfold G F w
  ring


theorem smallDiag (S : Square E) : small a b c d β S S ≤ tanh |β| ^ 2 := by
  letI : IsProbabilityMeasure (μ a b c d β) :=
    YMMeasure.wilsonProbability a b c d _ (continuous_coord 0) β
  let M := μ a b c d β
  let W := w a b c d β S
  let V := v a b c d β S
  have hi : Integrable (fun U => W U * W U) M :=
    ((w_cont a b c d β S).mul (w_cont a b c d β S)).integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _)
  have hj : Integrable (fun U => V U * V U) M :=
    ((v_cont a b c d β S).mul (v_cont a b c d β S)).integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _)
  calc
    _ ≤ ∫ U, tanh |β| ^ 2 * (V U * V U) ∂M := by
      refine integral_mono hi (hj.const_mul _) fun U => ?_
      have ht : tanh (mulRead β S U) ^ 2 ≤ tanh |β| ^ 2 := by
        simpa only [mulRead, sq_abs] using
          pow_le_pow_left₀ (abs_nonneg _) (factorBound _ _ (bounded β S U)) 2
      change W U * W U ≤ tanh |β| ^ 2 * (V U * V U)
      unfold W w V
      rw [← sq, mul_pow, neg_sq, ← sq]
      exact mul_le_mul_of_nonneg_right ht (sq_nonneg _)
    _ = _ := by
      rw [integral_const_mul]
      change tanh |β| ^ 2 * entry a b c d β S S = _
      rw [diagonal, mul_one]

/-- All finite families satisfying the two-sided private-edge condition.
The lower constant is independent of family cardinality and lattice volume. -/
theorem lower {I : Type} [Fintype I] (S : I → Square E)
    (geom : ∀ i k, i ≠ k → ∃ j p, Private a b c d (S i) (S k) j p) (x : I → ℝ) :
    (1 - tanh |β| ^ 2) * (∑ i, x i ^ 2) ≤
    ∫ U, (∑ i, x i * v a b c d β (S i) U)^2 ∂μ a b c d β := by
  classical
  letI : IsProbabilityMeasure (μ a b c d β) :=
    YMMeasure.wilsonProbability a b c d _ (continuous_coord 0) β
  let A := fun i j => entry a b c d β (S i) (S j)
  let B := fun i j => small a b c d β (S i) (S j)
  have psd : 0 ≤ ∑ i, ∑ j, x i * x j * B i j :=
    YMGram.psd (μ a b c d β) (fun i => w a b c d β (S i))
      (fun i => w_cont a b c d β (S i)) x
  rw [← YMGram.quadratic (μ a b c d β) (fun i => v a b c d β (S i))
    (fun i => v_cont a b c d β (S i)) x]
  change _ ≤ ∑ i, ∑ j, x i * x j * A i j
  refine le_trans (le_add_of_nonneg_right psd) ?_
  rw [mul_sum, ← sum_add_distrib]
  refine sum_le_sum fun i _ => ?_
  have hm (j : I) : (if i = j then (1 - tanh |β| ^ 2) * x i ^ 2 else 0) +
      x i * x j * B i j ≤ x i * x j * A i j := by
    by_cases h : i = j
    · subst j
      simp only [if_true, A, B, diagonal]
      linarith [mul_le_mul_of_nonneg_left (smallDiag a b c d β (S i)) (sq_nonneg (x i))]
    · obtain ⟨k,p,hk⟩ := geom i j h
      obtain ⟨l,q,hl⟩ := geom j i (Ne.symm h)
      have ha : A i j = B i j := equalOff a b c d β (S i) (S j) k l p q hk hl
      simp [h,ha]
  simpa only [sum_add_distrib, sum_ite_eq, mem_univ, if_true] using
    sum_le_sum (s := (univ : Finset I)) (fun j _ => hm j)

theorem positive : 0 < 1 - tanh |β| ^ 2 := by
  have h := Real.abs_tanh_lt_one |β|
  exact sub_pos.mpr ((sq_lt_one_iff_abs_lt_one _).mpr h)

theorem lower447 : (0.8236 : ℝ) < 1 - tanh |(0.447 : ℝ)| ^ 2 := by
  rw [abs_of_pos (by norm_num : (0:ℝ)<0.447)]
  linarith [YMJointOrbit.sharp447]

#print axioms smallDiag
#print axioms lower
#print axioms positive
#print axioms lower447
#print axioms continuousFactor
#print axioms factorBound
#print axioms exactPair
#print axioms exactFlip
#print axioms mulRead_cont
#print axioms w_cont
#print axioms equalOff
end YMJointWilson
