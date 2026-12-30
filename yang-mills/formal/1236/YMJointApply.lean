import YMJointWilson
import YMGram
import Mathlib.Analysis.Real.Sqrt

open MeasureTheory Function Finset YMRotations Metric YMLiftCost Real
open scoped Quaternion
noncomputable section
namespace YMJointWilson

local instance : MeasurableSpace Q := borel Q
local instance : BorelSpace Q := ⟨rfl⟩
local instance : CompactSpace Q := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)

variable {E P : Type} [DecidableEq E] [Fintype P] [Fintype E]
variable (a b c d : P → E) (β : ℝ)

def v (S : Square E) (U : E → Q) :=
  test a b c d β S U / √(mass a b c d β S)

theorem v_cont (S : Square E) : Continuous (v a b c d β S) :=
  (test_cont a b c d β S).div_const _

def entry (S T : Square E) :=
  ∫ U, v a b c d β S U * v a b c d β T U ∂μ a b c d β

theorem diagonal (S : Square E) : entry a b c d β S S = 1 := by
  have hp := mass_pos a b c d β S
  simp only [entry, v, ← sq, div_pow, sq_sqrt hp.le, integral_div]
  exact div_self hp.ne'

theorem offDiag (S T : Square E) (j k : E) (p q : P)
    (h : Private a b c d S T j p) (g : Private a b c d T S k q) :
    |entry a b c d β S T| ≤ tanh |β| ^ 2 := by
  have hp := mass_pos a b c d β S
  have hq := mass_pos a b c d β T
  apply abs_le_of_sq_le_sq _ (sq_nonneg _)
  simp only [entry, v, div_mul_div_comm, integral_div, div_pow, mul_pow, sq_sqrt hp.le,
    sq_sqrt hq.le]
  rw [div_le_iff₀ (mul_pos hp hq)]
  exact normalized a b c d β S T j k p q h g

def Geometry (S : Fin 6 → Square E) : Prop :=
  ∀ i k, i ≠ k → ∃ j p, Private a b c d (S i) (S k) j p

/-- Directional control on the whole span of one six-block. -/
theorem span (S : Fin 6 → Square E) (geom : Geometry a b c d S) (x : Fin 6 → ℝ) :
    |(∫ U, (∑ i, x i * v a b c d β (S i) U)^2 ∂μ a b c d β) - YMJoint.energy x| ≤
    (5 * tanh |β| ^ 2) * YMJoint.energy x := by
  letI : IsProbabilityMeasure (μ a b c d β) :=
    YMMeasure.wilsonProbability a b c d _ (continuous_coord 0) β
  let A := fun i j => entry a b c d β (S i) (S j)
  have hc : ∀ i j, i ≠ j → |A i j| ≤ tanh |β| ^ 2 := by
    intro i j hij
    obtain ⟨k,p,h⟩ := geom i j hij
    obtain ⟨l,q,g⟩ := geom j i hij.symm
    exact offDiag a b c d β (S i) (S j) k l p q h g
  have hs := YMJoint.second_le A _ hc
  have hr := YMJoint.radius A (5 * tanh |β| ^ 2) (mul_nonneg (by norm_num) (sq_nonneg _))
    (by norm_num at hs ⊢; linarith) x
  rw [← YMGram.quadratic (μ a b c d β) (fun i => v a b c d β (S i))
    (fun i => v_cont a b c d β (S i)) x]
  have he : (∑ i, ∑ j, x i * x j * A i j) =
      YMJoint.energy x + YMJoint.corr A x := by
    unfold YMJoint.energy YMJoint.corr
    rw [← sum_add_distrib]
    refine sum_congr rfl fun i _ => ?_
    have h (j : Fin 6) : x i * x j * A i j =
        (if i = j then x i ^ 2 else 0) + YMJoint.off A i j * (x i * x j) := by
      by_cases h : i = j
      · simp [A, h, diagonal, YMJoint.off, sq]
      · simp [YMJoint.off, h, mul_comm]
    simp only [h, sum_add_distrib, sum_ite_eq, mem_univ, if_true]
  change |(∑ i, ∑ j, x i * x j * A i j) - YMJoint.energy x| ≤ _
  rw [he, add_sub_cancel_left]
  exact hr

theorem coefficient (S : Square E) (j : E) (hj : j ∈ edges S)
    (f : (E → Q) → ℝ) (hf : Continuous f) :
    (∫ U, v a b c d β S U * r a b c d β j f U ∂μ a b c d β)^2 =
      coeffSq a b c d β S f := by
  simp only [v, div_mul_eq_mul_div, integral_div, div_pow,
    sq_sqrt (mass_pos a b c d β S).le, matched a b c d β S j hj f hf, coeffSq]

theorem block (S : Fin 6 → Square E) (geom : Geometry a b c d S)
    (j : E) (hj : ∀ i, j ∈ edges (S i)) (f : (E → Q) → ℝ) (hf : Continuous f) :
    (∑ i, coeffSq a b c d β (S i) f) ≤
    (1 + 5 * tanh |β| ^ 2) * energy a b c d β j f := by
  letI : IsProbabilityMeasure (μ a b c d β) :=
    YMMeasure.wilsonProbability a b c d _ (continuous_coord 0) β
  let R := r a b c d β j f
  let V := fun i => v a b c d β (S i)
  let M := μ a b c d β
  let x := fun i => ∫ U, V i U * R U ∂M
  let G := fun U => ∑ i, x i * V i U
  have hc : Continuous R := hf.sub (predict_cont a b c d β j f hf)
  have hv (i : Fin 6) : Continuous (V i) := v_cont a b c d β (S i)
  have hg : Continuous G :=
    continuous_finsetSum _ (fun i _ => continuous_const.mul (hv i))
  have hi (i : Fin 6) : Integrable (fun U => x i * V i U * R U) M :=
    ((continuous_const.mul (hv i)).mul hc).integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _)
  have he : (∫ U, G U * R U ∂M) = YMJoint.energy x := by
    simp only [G, Finset.sum_mul]
    rw [integral_finsetSum _ (fun i _ => hi i)]
    refine sum_congr rfl fun i _ => ?_
    simp only [mul_assoc, integral_const_mul, sq]
    rfl
  have hcauchy : (∫ U, G U * R U ∂M)^2 ≤ (∫ U, G U ^ 2 ∂M) * (∫ U, R U ^ 2 ∂M) :=
    YMMeasure.wilsonCS a b c d (coord 0) (continuous_coord 0) β G R hg hc
  rw [he] at hcauchy
  have hs : (∫ U, G U ^ 2 ∂M) ≤ (1 + 5 * tanh |β| ^ 2) * YMJoint.energy x := by
    have h : (∫ U, G U ^ 2 ∂M) - YMJoint.energy x ≤
        5 * tanh |β| ^ 2 * YMJoint.energy x := (abs_le.mp (span a b c d β S geom x)).2
    linarith
  have hw : 0 ≤ ∫ U, R U ^ 2 ∂M := integral_nonneg fun _ => sq_nonneg _
  have hxx : 0 ≤ YMJoint.energy x := sum_nonneg fun _ _ => sq_nonneg _
  have hh := hcauchy.trans (mul_le_mul_of_nonneg_right hs hw)
  have hq : (∑ i, coeffSq a b c d β (S i) f) = YMJoint.energy x :=
    sum_congr rfl fun i _ => (coefficient a b c d β (S i) j (hj i) f hf).symm
  rw [hq]
  change YMJoint.energy x ≤ (1 + 5 * tanh |β| ^ 2) * (∫ U, R U ^ 2 ∂M)
  rcases hxx.eq_or_lt with hz | hp
  · rw [← hz]
    exact mul_nonneg (by nlinarith [sq_nonneg (tanh |β|)]) hw
  apply le_of_mul_le_mul_left _ hp
  linarith

#print axioms v_cont
#print axioms diagonal
#print axioms offDiag
#print axioms span
#print axioms coefficient
#print axioms block
end YMJointWilson
