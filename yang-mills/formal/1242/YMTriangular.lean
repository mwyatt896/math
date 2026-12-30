import YMPhysical
import Mathlib.Analysis.InnerProductSpace.Rayleigh
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Data.Nat.Dist
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

open scoped RealInnerProductSpace
open Finset
namespace YMTriangular
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  {T : E →L[ℝ] E}
theorem powPositive (hT : T.IsPositive) (x : E) (n : ℕ) :
    0 ≤ ⟪(T ^ n) x, x⟫ := by
  induction n using Nat.twoStepInduction generalizing x with
  | zero => simp
  | one => simpa using hT.inner_nonneg_left x
  | more n ih _ =>
    rw [pow_succ', mul_apply_eq_comp, hT.inner_left_eq_inner_right,
      pow_succ, mul_apply_eq_comp]
    exact ih _

/-- A nonnegative one-step lower bound at a single vector propagates to its moments. -/
theorem momentStep (hT : T.IsPositive) (x : E) {c : ℝ} (hc : 0 ≤ c)
    (h : c * ‖x‖^2 ≤ ⟪T x, x⟫) (n : ℕ) :
    c * ⟪(T ^ n) x, x⟫ ≤ ⟪(T ^ (n + 1)) x, x⟫ := by
  induction n with
  | zero => simpa [real_inner_self_eq_norm_sq] using h
  | succ n ih =>
    have hp := powPositive hT (T x - c • x) n
    rw [map_sub, map_smul, inner_sub_left, inner_sub_right, real_inner_smul_left,
      inner_sub_right, real_inner_smul_right, real_inner_smul_right,
      ← hT.inner_left_eq_inner_right, ← hT.inner_left_eq_inner_right] at hp
    have h₁ : (T ^ n) (T x) = (T ^ (n+1)) x := by rw [pow_succ, mul_apply_eq_comp]
    have h₂ (k : ℕ) : T ((T ^ k) x) = (T ^ (k+1)) x := by rw [pow_succ', mul_apply_eq_comp]
    rw [h₁, h₂, h₂] at hp
    linarith only [hp, mul_le_mul_of_nonneg_left ih hc]

theorem moment (hT : T.IsPositive) (x : E) {c : ℝ} (hc : 0 ≤ c)
    (h : c * ‖x‖^2 ≤ ⟪T x, x⟫) (n : ℕ) :
    c^n * ‖x‖^2 ≤ ⟪(T ^ n) x, x⟫ := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ', mul_assoc]
    exact le_trans (mul_le_mul_of_nonneg_left ih hc) (momentStep hT x hc h n)

/-- Average lag is (N² - 1)/(3N). -/
theorem lagSum (N : ℕ) :
    (∑ i ∈ range N, ∑ j ∈ range N, (Nat.dist i j : ℝ)) =
    ((N:ℝ)^3 - N) / 3 := by
  have row (n : ℕ) :
      (∑ j ∈ range n, (Nat.dist j n : ℝ)) = (n:ℝ) * (n+1) / 2 := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [sum_range_succ']
      simp only [Nat.dist_succ_succ, Nat.dist_zero_left, ih, Nat.cast_succ]
      ring
  induction N with
  | zero => simp
  | succ n ih =>
    rw [sum_range_succ]
    simp_rw [sum_range_succ (fun j => (Nat.dist _ j : ℝ)) n]
    rw [Finset.sum_add_distrib, ih, row, Nat.dist_self]
    rw [show (∑ j ∈ range n, (Nat.dist n j : ℝ)) =
        ∑ j ∈ range n, (Nat.dist j n : ℝ) from
        Finset.sum_congr rfl (fun j _ => by rw [Nat.dist_comm n j]), row]
    push_cast
    ring

noncomputable def kernel (N : ℕ) (c : ℝ) :=
  ∑ i ∈ range N, ∑ j ∈ range N, c ^ Nat.dist i j

noncomputable def covariance (T : E →L[ℝ] E) (N : ℕ) (x : E) :=
  ∑ i ∈ range N, ∑ j ∈ range N, ⟪(T ^ Nat.dist i j) x, x⟫

theorem detect (hT : T.IsPositive) {N : ℕ} (hN : 2 ≤ N)
    {c : ℝ} (hc : 0 ≤ c) (x : E)
    (bound : covariance T N x ≤ kernel N c * ‖x‖^2) :
    ⟪T x, x⟫ ≤ c * ‖x‖^2 := by
  by_contra! h
  apply (not_lt_of_ge bound)
  unfold covariance kernel
  simp_rw [Finset.sum_mul]
  refine Finset.sum_lt_sum (fun i _ => Finset.sum_le_sum (fun j _ =>
    moment hT x hc h.le _)) ⟨0, Finset.mem_range.mpr (by omega), ?_⟩
  refine Finset.sum_lt_sum (fun j _ => moment hT x hc h.le _)
    ⟨1, Finset.mem_range.mpr (by omega), ?_⟩
  rw [Nat.dist_zero_left, pow_one, pow_one]
  exact h

theorem normFromDense (hT : T.IsPositive) {N : ℕ} (hN : 2 ≤ N)
    {c : ℝ} (hc : 0 ≤ c) {s : Set E} (hs : Dense s)
    (bound : ∀ x ∈ s, covariance T N x ≤ kernel N c * ‖x‖^2) :
    ‖T‖ ≤ c := by
  have allx : ∀ x : E, ⟪T x, x⟫ ≤ c * ‖x‖^2 := by
    have sub : s ⊆ {x : E | ⟪T x, x⟫ ≤ c * ‖x‖^2} :=
      fun x hx => detect hT hN hc x (bound x hx)
    exact fun x => closure_minimal sub (isClosed_le (T.continuous.inner continuous_id)
      (continuous_const.mul (continuous_id.norm.pow 2))) (hs x)
  rw [T.norm_eq_iSup_rayleighQuotient hT.isSymmetric]
  apply ciSup_le
  intro x
  change |⟪T x, x⟫ / ‖x‖^2| ≤ c
  rw [abs_of_nonneg (div_nonneg (hT.inner_nonneg_left _) (sq_nonneg _))]
  by_cases hx : x = 0
  · simpa [hx] using hc
  exact (div_le_iff₀ (pow_pos (norm_pos_iff.mpr hx) 2)).mpr (allx x)

theorem lagBound {c : ℝ} (h : ‖T‖ ≤ c) (x y : E) (n : ℕ) :
    |⟪(T ^ n) x, y⟫| ≤ c ^ n * (‖x‖ * ‖y‖) := by
  have bnd : ‖(T ^ n) x‖ ≤ c ^ n * ‖x‖ := by
    cases n with
    | zero => simp
    | succ n =>
      refine le_trans ((T ^ (n+1)).le_opNorm x) (mul_le_mul_of_nonneg_right ?_ (norm_nonneg _))
      exact le_trans (norm_pow_le' T (Nat.succ_pos _))
        (pow_le_pow_left₀ (norm_nonneg _) h _)
  rw [← mul_assoc]
  exact le_trans (abs_real_inner_le_norm _ _) (mul_le_mul_of_nonneg_right bnd (norm_nonneg _))

/-- Exact cutoff. A uniform test on a dense family is as strong as the transfer norm bound. -/
theorem exactTest (hT : T.IsPositive) {N : ℕ} (hN : 2 ≤ N)
    {c : ℝ} (hc : 0 ≤ c) {s : Set E} (hs : Dense s) :
    (∀ x ∈ s, covariance T N x ≤ kernel N c * ‖x‖^2) ↔ ‖T‖ ≤ c := by
  refine ⟨normFromDense hT hN hc hs, ?_⟩
  intro h x _
  unfold covariance kernel
  simp_rw [Finset.sum_mul]
  refine Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ => ?_
  rw [sq]
  exact le_trans (le_abs_self _) (lagBound h x x _)

/-- Exponential tangent lower bound evaluated at the exact pairwise mean lag. -/
theorem kernelBound (N : ℕ) {a τ m : ℝ}
    (span : a * ((N:ℝ)^2 - 1) ≤ τ * N) (hm : 0 ≤ m) :
    (N:ℝ)^2 * Real.exp (-m * τ / 3) ≤ kernel N (Real.exp (-m * a)) := by
  let u := -m * τ / 3
  have hlag : (N:ℝ)^2 ≤
      ∑ i ∈ range N, ∑ j ∈ range N, ((-m*a) * (Nat.dist i j : ℝ) - u + 1) := by
    simp_rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum, lagSum]
    simp only [Finset.sum_const, Finset.card_range, nsmul_eq_mul]
    unfold u
    linarith only [mul_le_mul_of_nonneg_left span
      (mul_nonneg hm (Nat.cast_nonneg N : 0 ≤ (N:ℝ)))]
  refine le_trans (mul_le_mul_of_nonneg_right hlag (Real.exp_pos u).le) ?_
  unfold kernel
  simp_rw [Finset.sum_mul]
  refine Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ => ?_
  rw [← Real.exp_nat_mul, mul_comm (Nat.dist i j : ℝ)]
  refine le_trans (mul_le_mul_of_nonneg_right (Real.add_one_le_exp _) (Real.exp_pos _).le) ?_
  rw [← Real.exp_add, sub_add_cancel]

/-- Physical decay from a dense triangular covariance test.
The test is unnormalized, so the N² on the RHS is essential. -/
theorem physical (hT : T.IsPositive) {N : ℕ} (hN : 2 ≤ N)
    {a τ q : ℝ} (hτ : 0 < τ) (span : a * ((N:ℝ)^2 - 1) ≤ τ * N)
    (hq : 0 < q) (hq' : q < 1) {s : Set E} (hs : Dense s)
    (bound : ∀ x ∈ s, covariance T N x ≤ (N:ℝ)^2 * q * ‖x‖^2) :
    let m := -3 * Real.log q / τ
    0 < m ∧ ‖T‖ ≤ Real.exp (-m * a) ∧
    ∀ (x y : E) (n : ℕ), |⟪(T ^ n) x, y⟫| ≤
      Real.exp (-m * (a * n)) * (‖x‖ * ‖y‖) := by
  intro m
  have hm : 0 < m := div_pos (mul_pos_of_neg_of_neg (by norm_num)
    (Real.log_neg hq hq')) hτ
  have hqeq : Real.exp (-m * τ / 3) = q := by
    unfold m
    rw [neg_mul, div_mul_cancel₀ _ hτ.ne', show -(-3 * Real.log q) / 3 = Real.log q by ring,
      Real.exp_log hq]
  have hb : ‖T‖ ≤ Real.exp (-m * a) := by
    apply normFromDense hT hN (Real.exp_pos _).le hs
    intro x hx
    have hk := kernelBound N span hm.le
    rw [hqeq] at hk
    exact le_trans (bound x hx) (mul_le_mul_of_nonneg_right hk (sq_nonneg _))
  refine ⟨hm, hb, fun x y n => ?_⟩
  rw [show -m * (a * n) = (n:ℝ) * (-m * a) by ring, Real.exp_nat_mul]
  exact lagBound hb x y n

/-- For the ceiling window the mean lag times a is at most τ/2. -/
theorem ceilingWindow (hT : T.IsPositive)
    {a τ q : ℝ} (ha : 0 < a) (hτ : a < τ)
    (hq : 0 < q) (hq' : q < 1) {s : Set E} (hs : Dense s)
    (bound : ∀ x ∈ s, covariance T ⌈τ/a⌉₊ x ≤ (⌈τ/a⌉₊:ℝ)^2 * q * ‖x‖^2) :
    let m := -2 * Real.log q / τ
    0 < m ∧ ‖T‖ ≤ Real.exp (-m * a) ∧
    ∀ (x y : E) (n : ℕ), |⟪(T ^ n) x, y⟫| ≤
      Real.exp (-m * (a * n)) * (‖x‖ * ‖y‖) := by
  let N := ⌈τ/a⌉₊
  have hN : 2 ≤ N := by
    change 1 < ⌈τ/a⌉₊
    rw [Nat.lt_ceil, Nat.cast_one, one_lt_div ha]
    exact hτ
  have hp := ha.trans hτ
  have hn : 2 ≤ (N:ℝ) := by exact_mod_cast hN
  have haN : ((N:ℝ) - 1) * a ≤ τ := by
    apply (le_div_iff₀ ha).mp
    exact (sub_lt_iff_lt_add.mpr (Nat.ceil_lt_add_one (div_nonneg hp.le ha.le))).le
  have span : a * ((N:ℝ)^2 - 1) ≤ (3 * τ / 2) * N := by
    linarith only [mul_le_mul_of_nonneg_right haN (show 0 ≤ (N:ℝ) + 1 by linarith),
      mul_le_mul_of_nonneg_left hn hp.le]
  have h := physical hT hN (by linarith : 0 < 3 * τ / 2) span hq hq' hs bound
  have heq : -3 * Real.log q / (3 * τ / 2) = -2 * Real.log q / τ := by ring
  dsimp only at h
  rw [heq] at h
  exact h

open Filter in
/-- A family can change Hilbert space with each scale. Limit correlation
and normalization must exist independently of the transfer estimate. -/
theorem ceilingLimit {ι : Type*} {l : Filter ι} [l.NeBot]
    {H : ι → Type*} [∀ i, NormedAddCommGroup (H i)] [∀ i, InnerProductSpace ℝ (H i)]
    (U : ∀ i, H i →L[ℝ] H i) (x y : ∀ i, H i) (s : ∀ i, Set (H i))
    {a : ι → ℝ} {n : ι → ℕ} {τ q t C G : ℝ}
    (hq : 0 < q) (hq' : q < 1)
    (hyp : ∀ᶠ i in l, (U i).IsPositive ∧ 0 < a i ∧ a i < τ ∧ Dense (s i) ∧
      ∀ z ∈ s i, covariance (U i) ⌈τ/a i⌉₊ z ≤ (⌈τ/a i⌉₊:ℝ)^2 * q * ‖z‖^2)
    (ht : Tendsto (fun i => a i * (n i : ℝ)) l (nhds t))
    (hC : Tendsto (fun i => ⟪((U i)^n i) (x i), y i⟫) l (nhds C))
    (hG : Tendsto (fun i => ‖x i‖ * ‖y i‖) l (nhds G)) :
    |C| ≤ Real.exp (-(-2 * Real.log q / τ) * t) * G := by
  apply YMPhysical.correlation_decay tendsto_const_nhds ht hC hG
  filter_upwards [hyp] with i hi
  obtain ⟨hu, ha, hτ, hs, hb⟩ := hi
  exact (ceilingWindow hu ha hτ hq hq' hs hb).2.2 _ _ _

open Filter in
/-- As the mesh vanishes, the physical rate improves to −3 log(q)/τ.
The window and the physical test family may vary along the net. -/
theorem vanishingMesh {ι : Type*} {l : Filter ι} [l.NeBot]
    {H : ι → Type*} [∀ i, NormedAddCommGroup (H i)] [∀ i, InnerProductSpace ℝ (H i)]
    (U : ∀ i, H i →L[ℝ] H i) (x y : ∀ i, H i) (s : ∀ i, Set (H i))
    {a : ι → ℝ} {n : ι → ℕ} {τ q t C G : ℝ}
    (hq : 0 < q) (hq' : q < 1) (hτ : 0 < τ)
    (mesh : Tendsto a l (nhds 0))
    (hyp : ∀ᶠ i in l, (U i).IsPositive ∧ 0 < a i ∧ Dense (s i) ∧
      ∀ z ∈ s i, covariance (U i) ⌈τ/a i⌉₊ z ≤ (⌈τ/a i⌉₊:ℝ)^2 * q * ‖z‖^2)
    (ht : Tendsto (fun i => a i * (n i : ℝ)) l (nhds t))
    (hC : Tendsto (fun i => ⟪((U i)^n i) (x i), y i⟫) l (nhds C))
    (hG : Tendsto (fun i => ‖x i‖ * ‖y i‖) l (nhds G)) :
    |C| ≤ Real.exp (-(-3 * Real.log q / τ) * t) * G := by
  have denom : Tendsto (fun i => τ + a i) l (nhds τ) := by
    simpa using (tendsto_const_nhds (x := τ)).add mesh
  have hm : Tendsto (fun i => -3 * Real.log q / (τ + a i)) l
      (nhds (-3 * Real.log q / τ)) := tendsto_const_nhds.div denom hτ.ne'
  apply YMPhysical.correlation_decay hm ht hC hG
  filter_upwards [hyp, mesh.eventually (gt_mem_nhds hτ)] with i hi hsmall
  obtain ⟨hu, ha, hs, hb⟩ := hi
  let N := ⌈τ/a i⌉₊
  have hN : 2 ≤ N := by
    change 1 < ⌈τ/a i⌉₊
    rw [Nat.lt_ceil, Nat.cast_one, one_lt_div ha]
    exact hsmall
  have haN : ((N:ℝ) - 1) * a i ≤ τ := by
    apply (le_div_iff₀ ha).mp
    exact (sub_lt_iff_lt_add.mpr (Nat.ceil_lt_add_one (div_nonneg hτ.le ha.le))).le
  have span : a i * ((N:ℝ)^2 - 1) ≤ (τ + a i) * N := by
    linarith only [mul_le_mul_of_nonneg_right haN (Nat.cast_nonneg N : 0 ≤ (N:ℝ)), ha]
  exact (physical hu hN (add_pos hτ ha) span hq hq' hs hb).2.2 _ _ _

#print axioms vanishingMesh
#print axioms ceilingWindow
#print axioms ceilingLimit
#print axioms powPositive
#print axioms momentStep
#print axioms moment
#print axioms lagSum
#print axioms detect
#print axioms normFromDense
#print axioms lagBound
#print axioms exactTest
#print axioms kernelBound
#print axioms physical
end YMTriangular
