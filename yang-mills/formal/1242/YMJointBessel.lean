import YMJointPartition
import YMJointCount

/-! Uniform synthesis and analysis bounds from a row bound on the absolute
Gram entries. Neither an orthonormality assumption nor independence is needed. -/
open MeasureTheory Function Finset YMRotations Metric YMLiftCost Real
open scoped Quaternion
noncomputable section
namespace YMJointWilson

local instance : MeasurableSpace Q := borel Q
local instance : BorelSpace Q := ⟨rfl⟩
local instance : CompactSpace Q := isCompact_iff_compactSpace.mp (isCompact_sphere _ _)

variable {I : Type} [Fintype I]

theorem schur (A : I → I → ℝ) (sym : ∀ i j, A i j = A j i) (K : ℝ)
    (row : ∀ i, ∑ j, |A i j| ≤ K) (x : I → ℝ) :
    (∑ i, ∑ j, x i * x j * A i j) ≤ K * ∑ i, x i ^ 2 := by
  have hrow : (∑ i, ∑ j, x i ^ 2 * |A i j|) ≤ K * ∑ i, x i ^ 2 := by
    rw [mul_sum]
    refine sum_le_sum fun i _ => ?_
    rw [← mul_sum,mul_comm K]
    exact mul_le_mul_of_nonneg_left (row i) (sq_nonneg _)
  have hcol : (∑ i, ∑ j, x j ^ 2 * |A i j|) ≤ K * ∑ i, x i ^ 2 := by
    rw [sum_comm]
    refine le_trans (le_of_eq ?_) hrow
    refine sum_congr rfl fun i _ => sum_congr rfl fun j _ => ?_
    rw [sym i j]
  have h : (∑ i, ∑ j, 2 * (x i * x j * A i j)) ≤
      ∑ i, ∑ j, (x i ^ 2 * |A i j| + x j ^ 2 * |A i j|) := by
    refine sum_le_sum fun i _ => sum_le_sum fun j _ => ?_
    have h₁ := le_abs_self (x i * x j * A i j)
    rw [abs_mul,abs_mul] at h₁
    have h₂ := mul_nonneg (sq_nonneg (|x i| - |x j|)) (abs_nonneg (A i j))
    rw [sub_sq,sq_abs,sq_abs] at h₂
    linarith
  simp only [sum_add_distrib, ← mul_sum] at h hrow
  linarith

variable {E P : Type} [DecidableEq E] [Fintype P] [Fintype E]
variable (a b c d : P → E) (β : ℝ)

theorem absEntry (S T : Square E) : |entry a b c d β S T| ≤ 1 := by
  have hc := YMMeasure.wilsonCS a b c d (coord 0) (continuous_coord 0) β _ _
    (v_cont a b c d β S) (v_cont a b c d β T)
  simp only [sq] at hc
  change entry a b c d β S T * entry a b c d β S T ≤
    entry a b c d β S S * entry a b c d β T T at hc
  rw [diagonal,diagonal] at hc
  exact abs_le_of_sq_le_sq (by rw [sq,sq]; exact hc) (by norm_num)

theorem symmetry (S T : Square E) : entry a b c d β S T = entry a b c d β T S := by
  apply integral_congr_ae
  filter_upwards with U
  exact mul_comm _ _

theorem synthesis (S : I → Square E) (K : ℝ)
    (row : ∀ i, ∑ j, |entry a b c d β (S i) (S j)| ≤ K) (x : I → ℝ) :
    (∫ U, (∑ i, x i * v a b c d β (S i) U)^2 ∂μ a b c d β) ≤ K * ∑ i, x i ^ 2 := by
  letI : IsProbabilityMeasure (μ a b c d β) :=
    YMMeasure.wilsonProbability a b c d _ (continuous_coord 0) β
  rw [← YMGram.quadratic (μ a b c d β) (fun i => v a b c d β (S i))
    (fun i => v_cont a b c d β (S i)) x]
  exact schur (fun i j => entry a b c d β (S i) (S j))
    (fun i j => symmetry a b c d β (S i) (S j)) K row x

theorem analysisBound (S : I → Square E) (K : ℝ) (hK : 0 ≤ K)
    (row : ∀ i, ∑ j, |entry a b c d β (S i) (S j)| ≤ K)
    (f : (E → Q) → ℝ) (hf : Continuous f) :
    (∑ i, coeffSq a b c d β (S i) f) ≤ K * ∫ U, f U ^ 2 ∂μ a b c d β := by
  letI : IsProbabilityMeasure (μ a b c d β) :=
    YMMeasure.wilsonProbability a b c d _ (continuous_coord 0) β
  let R := f
  let V := fun i => v a b c d β (S i)
  let M := μ a b c d β
  let x := fun i => ∫ U, V i U * R U ∂M
  let G := fun U => ∑ i, x i * V i U
  have hc : Continuous R := hf
  have hv (i : I) : Continuous (V i) := v_cont a b c d β (S i)
  have hg : Continuous G :=
    continuous_finsetSum _ (fun i _ => continuous_const.mul (hv i))
  have hi (i : I) : Integrable (fun U => x i * V i U * R U) M :=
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
  have hs : (∫ U, G U ^ 2 ∂M) ≤ K * YMJoint.energy x := synthesis a b c d β S K row x
  have hw : 0 ≤ ∫ U, R U ^ 2 ∂M := integral_nonneg fun _ => sq_nonneg _
  have hxx : 0 ≤ YMJoint.energy x := sum_nonneg fun _ _ => sq_nonneg _
  have hh := hcauchy.trans (mul_le_mul_of_nonneg_right hs hw)
  have hq : (∑ i, coeffSq a b c d β (S i) f) = YMJoint.energy x := by
    refine sum_congr rfl fun i _ => ?_
    simp only [x, V, M, R, v, div_mul_eq_mul_div, integral_div, div_pow,
      sq_sqrt (mass_pos a b c d β (S i)).le, coeffSq]
  rw [hq]
  change YMJoint.energy x ≤ K * (∫ U, R U ^ 2 ∂M)
  rcases hxx.eq_or_lt with hz | hp
  · rw [← hz]
    exact mul_nonneg hK hw
  apply le_of_mul_le_mul_left _ hp
  linarith

variable (S : P → Square E)
  (degree : ∀ j, (univ.filter fun p => j ∈ edges (S p)).card ≤ 6)

include degree in
theorem row96 (i : P) :
    ∑ k, |entry (fun p => (S p).a) (fun p => (S p).b) (fun p => (S p).c) (fun p => (S p).d)
      β (S i) (S k)| ≤ 96 := by
  let N := univ.filter fun k => ∃ p, (S i).a ∈ edges (S p) ∧
      ¬ Disjoint (edges (S p)) (edges (S k))
  let V := entry (fun p => (S p).a) (fun p => (S p).b) (fun p => (S p).c)
      (fun p => (S p).d) β
  have hN : N.card ≤ 96 := YMJointCount.sharp S degree i
  have hz (k : P) (hk : k ∉ N) : V (S i) (S k) = 0 := by
    have hd (p : P) (hp : (S i).a ∈ edges (S p)) : Disjoint (edges (S p)) (edges (S k)) :=
      by_contra fun bad => hk (mem_filter.mpr ⟨mem_univ _,p,hp,bad⟩)
    have hi : (S i).a ∈ edges (S i) := by simp [edges]
    exact absent _ _ _ _ _ _ _ (S i).a hi (Finset.disjoint_left.mp (hd i hi) hi) hd
  change ∑ k, |V (S i) (S k)| ≤ 96
  rw [← sum_subset (subset_univ N) (fun k _ hk => by rw [hz k hk, abs_zero])]
  calc
    _ ≤ ∑ _k ∈ N, (1:ℝ) := by
      refine sum_le_sum fun k _ => ?_
      exact absEntry _ _ _ _ _ _ _
    _ ≤ _ := by simp only [sum_const, nsmul_eq_mul, mul_one]; exact_mod_cast hN

include degree in
theorem bessel96 (f : (E → Q) → ℝ) (hf : Continuous f) :
    (∑ i, coeffSq (fun p => (S p).a) (fun p => (S p).b) (fun p => (S p).c)
      (fun p => (S p).d) β (S i) f) ≤
      96 * ∫ U, f U ^ 2 ∂μ (fun p => (S p).a) (fun p => (S p).b) (fun p => (S p).c)
        (fun p => (S p).d) β :=
  analysisBound _ _ _ _ β S 96 (by norm_num) (row96 β S degree) f hf

#print axioms schur
#print axioms absEntry
#print axioms symmetry
#print axioms synthesis
#print axioms analysisBound
#print axioms row96
#print axioms bessel96
end YMJointWilson
