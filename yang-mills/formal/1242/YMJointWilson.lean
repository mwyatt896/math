import YMJointOrbit
import YMLiftCostEnergy

open MeasureTheory Function Finset YMRotations Metric YMLiftCost Real
open scoped Quaternion
noncomputable section
namespace YMJointWilson

local instance : MeasurableSpace Q := borel Q
local instance : BorelSpace Q := ⟨rfl⟩
local instance : CompactSpace Q := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)

variable {E P : Type} [DecidableEq E] [Fintype P]
variable (a b c d : P → E) (β : ℝ)

/-- On the private edge j, the only action term touching T is the square S. -/
structure Private (S T : Square E) (j : E) (p : P) : Prop where
  own : j ∈ edges S
  other : j ∉ edges T
  hit : ¬Disjoint (YMColumn.faces a b c d p) (edges T)
  read : ∀ U, YMProbeGauge.probe (a p) (b p) (c p) (d p) U = trace S U
  unique : ∀ k, ¬Disjoint (YMColumn.faces a b c d k) (edges T) →
      j ∈ YMColumn.faces a b c d k → k = p

def move (j : E) (U : E → Q) := update U j (z * U j)
def cross (S T : Square E) (U : E → Q) :=
  test a b c d β S U * test a b c d β T U * exp (score a b c d β U)

theorem unchanged (T : Square E) (j : E) (hj : j ∉ edges T) (U : E → Q) :
    trace T (move j U) = trace T U := by
  simp only [edges, mem_insert, mem_singleton, not_or] at hj
  simp only [trace, YMProbeGauge.probe, move, update_of_ne (Ne.symm hj.1),
    update_of_ne (Ne.symm hj.2.1), update_of_ne (Ne.symm hj.2.2.1),
    update_of_ne (Ne.symm hj.2.2.2)]

omit [DecidableEq E] in
theorem bounded (T : Square E) (U : E → Q) :
    |β * trace T U| ≤ |β| := by
  rw [abs_mul]
  refine mul_le_of_le_one_right (abs_nonneg _) ?_
  let y := U T.a * U T.b * (U T.c)⁻¹ * (U T.d)⁻¹
  change |coord 0 y| ≤ 1
  have h := single_le_sum (f := fun i => (coord i y)^2) (fun _ _ => sq_nonneg _)
    (mem_univ (0 : Fin 4))
  rw [YMRotations.unit] at h
  exact abs_le_of_sq_le_sq (by rw [one_pow]; exact h) (by norm_num)

theorem diff (T : Square E) (U : E → Q) :
    score a b c d β U - outside a b c d β T U =
    β * ∑ p ∈ univ.filter (fun p => ¬Disjoint (YMColumn.faces a b c d p) (edges T)),
      YMProbeGauge.probe (a p) (b p) (c p) (d p) U := by
  unfold score outside
  rw [← mul_sub]
  congr 1
  rw [sub_eq_iff_eq_add, add_comm, sum_filter_add_sum_filter_not]

theorem adjust (S T : Square E) (j : E) (p : P) (h : Private a b c d S T j p) (U : E → Q) :
    outside a b c d β T (move j U) - score a b c d β (move j U) =
    2 * (β * trace S U) + (outside a b c d β T U - score a b c d β U) := by
  classical
  let F := univ.filter (fun k => ¬Disjoint (YMColumn.faces a b c d k) (edges T))
  let g := fun (U : E → Q) (k : P) => YMProbeGauge.probe (a k) (b k) (c k) (d k) U
  have hm : p ∈ F := mem_filter.mpr ⟨mem_univ _, h.hit⟩
  have ht : (∑ k ∈ F.erase p, g (move j U) k) = ∑ k ∈ F.erase p, g U k := by
    refine sum_congr rfl fun k hk => ?_
    obtain ⟨hp, hf⟩ := mem_erase.mp hk
    have hn : j ∉ YMColumn.faces a b c d k :=
      fun hm => hp (h.unique k (mem_filter.mp hf).2 hm)
    simp only [YMColumn.faces, mem_insert, mem_singleton, not_or] at hn
    simp only [g, YMProbeGauge.probe, move, update_of_ne (Ne.symm hn.1),
      update_of_ne (Ne.symm hn.2.1), update_of_ne (Ne.symm hn.2.2.1),
      update_of_ne (Ne.symm hn.2.2.2)]
  have hd : (∑ k ∈ F, g (move j U) k) =
      (∑ k ∈ F, g U k) - 2 * trace S U := by
    rw [← add_sum_erase F (g (move j U)) hm, ← add_sum_erase F (g U) hm, ht]
    have hh : g (move j U) p = -trace S U := (h.read _).trans (flip S j h.own U)
    have hu : g U p = trace S U := h.read _
    linarith
  have hi := diff a b c d β T (move j U)
  change _ = β * ∑ k ∈ F, g (move j U) k at hi
  rw [hd] at hi
  have hj := diff a b c d β T U
  change _ = β * ∑ k ∈ F, g U k at hj
  linarith

theorem sign (S T : Square E) (j : E) (p : P) (h : Private a b c d S T j p) (U : E → Q) :
    cross a b c d β S T (move j U) =
    -exp (2 * (β * trace S U)) * cross a b c d β S T U := by
  unfold cross
  rw [mul_right_comm, cancel, mul_right_comm (test a b c d β S U), cancel,
    test, test, adjust a b c d β S T j p h, exp_add,
    unchanged T j h.other, move, flip S j h.own, blind a b c d β S j h.own]
  ring

variable [Fintype E]

theorem invariance (j : E) : MeasurePreserving (move j)
    (YMHaar.normalized (E → Q)) (YMHaar.normalized (E → Q)) ∧ MeasurableEmbedding (move j) := by
  let L : E → Q := update (1 : E → Q) j z
  have he : move j = fun U => L * U := by
    ext1 U
    ext1 k
    by_cases h : k = j
    · subst k; simp [L,move]
    · simp [L,move,update_of_ne h]
  rw [he]
  exact ⟨measurePreserving_mul_left _ L, (MeasurableEquiv.mulLeft L).measurableEmbedding⟩


theorem coherence (S T : Square E) (j k : E) (p q : P)
    (h : Private a b c d S T j p) (g : Private a b c d T S k q) :
    |∫ U, test a b c d β S U * test a b c d β T U ∂μ a b c d β| ≤
    tanh |β| ^ 2 * (∫ U, |test a b c d β S U * test a b c d β T U| ∂μ a b c d β) := by
  let H := YMHaar.normalized (E → Q)
  have hf : Integrable (cross a b c d β S T) H :=
    (((test_cont a b c d β S).mul (test_cont a b c d β T)).mul
    (score_cont a b c d β).rexp).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  obtain ⟨hj,ej⟩ := invariance j
  obtain ⟨hk,ek⟩ := invariance k
  have hne : j ≠ k := fun he => h.other (he.symm ▸ g.own)
  have comm (U : E → Q) : move j (move k U) = move k (move j U) := by
    simp only [move, update_of_ne hne, update_of_ne hne.symm]
    rw [update_comm hne]
  have fix (U : E → Q) : β * trace T (move j U) = β * trace T U := by
    rw [unchanged T j h.other]
  have flop (U : E → Q) :
      cross a b c d β S T (move k U) = -exp (2*(β * trace T U))*cross a b c d β S T U := by
    have gg := sign a b c d β T S k q g U
    unfold cross at *
    rw [mul_comm (test a b c d β S (move k U)), mul_comm (test a b c d β S U)]
    exact gg
  have hh := YMJointOrbit.two _ hf _ _ hj hk ej ek comm |β| (abs_nonneg β)
    (fun U => β * trace S U) (fun U => β * trace T U) (bounded β S) (bounded β T)
    fix (sign a b c d β S T j p h) flop
  have hs := score_cont a b c d β
  have hp := YMWeight.partition_pos H _ hs
  have law : μ a b c d β = YMMeasure.law H (score a b c d β) := rfl
  rw [law, YMLaw.integral_law _ _ hs, YMLaw.integral_law _ _ hs, abs_div,
    abs_of_pos hp, ← mul_div_assoc]
  unfold cross at hh
  simp only [abs_mul, abs_of_pos (exp_pos _)] at hh ⊢
  exact div_le_div_of_nonneg_right hh hp.le

theorem normalized (S T : Square E) (j k : E) (p q : P)
    (h : Private a b c d S T j p) (g : Private a b c d T S k q) :
    (∫ U, test a b c d β S U * test a b c d β T U ∂μ a b c d β)^2 ≤
    (tanh |β| ^ 2)^2 * (mass a b c d β S * mass a b c d β T) := by
  have hc := pow_le_pow_left₀ (abs_nonneg _) (coherence a b c d β S T j k p q h g) 2
  rw [sq_abs, mul_pow] at hc
  have cs := YMMeasure.wilsonCS a b c d (coord 0) (continuous_coord 0) β _ _
    (test_cont a b c d β S).abs (test_cont a b c d β T).abs
  simp only [sq_abs] at cs
  simp only [abs_mul] at hc
  exact hc.trans (mul_le_mul_of_nonneg_left cs (sq_nonneg _))

#print axioms coherence
#print axioms normalized
#print axioms unchanged
#print axioms bounded
#print axioms diff
#print axioms adjust
#print axioms sign
#print axioms invariance
end YMJointWilson
