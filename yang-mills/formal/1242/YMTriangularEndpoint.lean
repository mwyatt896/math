import YMTriangular

open scoped RealInnerProductSpace
namespace YMTriangularEndpoint
open YMTriangular
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    {T : E →L[ℝ] E}

/-- Positivity lets a one-step bound at a translated vector propagate backwards. -/
theorem retreat (hT : T.IsPositive) {c : ℝ} (hc : 0 < c) (x : E)
    (last : ⟪T (T x), T x⟫ ≤ c * ‖T x‖^2) :
    ⟪T x, x⟫ ≤ c * ‖x‖^2 ∧ ‖T x‖ ≤ c * ‖x‖ := by
  have hs := hT.inner_nonneg_left (T x - c • x)
  rw [map_sub, map_smul, inner_sub_left, inner_sub_right, real_inner_smul_left,
      inner_sub_right, real_inner_smul_right, real_inner_smul_right,
      hT.inner_left_eq_inner_right (T x) x, real_inner_self_eq_norm_sq] at hs
  have hh : ‖T x‖^2 ≤ c * ⟪T x,x⟫ := by
    apply (mul_le_mul_iff_right₀ hc).mp
    linarith only [hs, last]
  have hi : ⟪T x,x⟫ ≤ ‖T x‖ * ‖x‖ := le_trans (le_abs_self _) (abs_real_inner_le_norm _ _)
  have hn : ‖T x‖ ≤ c * ‖x‖ := by
    rcases (norm_nonneg (T x)).eq_or_lt with hz | hp
    · rw [← hz]
      exact mul_nonneg hc.le (norm_nonneg _)
    apply (mul_le_mul_iff_right₀ hp).mp
    linarith only [hh, mul_le_mul_of_nonneg_left hi hc.le]
  exact ⟨by rw [sq, ← mul_assoc]; exact le_trans hi (mul_le_mul_of_nonneg_right hn (norm_nonneg _)), hn⟩

theorem backward (hT : T.IsPositive) {c : ℝ} (hc : 0 < c) (x : E) (n : ℕ)
    (last : ⟪T ((T ^ n) x), (T ^ n) x⟫ ≤ c * ‖(T ^ n) x‖^2) :
    ‖(T ^ n) x‖ ≤ c^n * ‖x‖ := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ', mul_apply_eq_comp] at last
    obtain ⟨h₁,h₂⟩ := retreat hT hc _ last
    rw [pow_succ', mul_apply_eq_comp, pow_succ', mul_assoc]
    exact le_trans h₂ (mul_le_mul_of_nonneg_left (ih h₁) hc.le)

/-- A single triangular test on the translated vector suffices for the
correlation at that separation. No uniform norm bound at this mesh is needed. -/
theorem endpoint (hT : T.IsPositive) {c : ℝ} (hc : 0 < c) (x : E) (n : ℕ)
    {N : ℕ} (hN : 2 ≤ N)
    (test : covariance T N ((T^n) x) ≤ kernel N c * ‖(T^n) x‖^2) (y : E) :
    |⟪(T^n) x, y⟫| ≤ c^n * (‖x‖ * ‖y‖) := by
  rw [← mul_assoc]
  exact le_trans (abs_real_inner_le_norm _ _) (mul_le_mul_of_nonneg_right
    (backward hT hc x n (detect hT hN hc.le _ test)) (norm_nonneg _))

/-- Additive error δ³ in the normalized test costs δ in the multiplier
and at most δ ‖y‖ in the resulting correlation. -/
theorem tolerant (hT : T.IsPositive) {c δ q : ℝ} (hc : 0 < c) (hδ : 0 ≤ δ)
    (x : E) (n : ℕ) {N : ℕ} (hN : 2 ≤ N)
    (hk : (N:ℝ)^2 * (q + δ) ≤ kernel N c)
    (test : covariance T N ((T^n) x) ≤ (N:ℝ)^2 * (q * ‖(T^n) x‖^2 + δ^3)) (y : E) :
    |⟪(T^n) x, y⟫| ≤ c^n * (‖x‖ * ‖y‖) + δ * ‖y‖ := by
  rcases le_total ‖(T^n) x‖ δ with h | h
  · exact le_trans (abs_real_inner_le_norm _ _) (le_trans
      (mul_le_mul_of_nonneg_right h (norm_nonneg _)) (le_add_of_nonneg_left (by positivity)))
  apply le_trans _ (le_add_of_nonneg_right (mul_nonneg hδ (norm_nonneg y)))
  apply endpoint hT hc x n hN _ y
  refine le_trans test (le_trans ?_ (mul_le_mul_of_nonneg_right hk (sq_nonneg _)))
  rw [mul_assoc]
  apply mul_le_mul_of_nonneg_left _ (sq_nonneg _)
  linarith only [mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hδ h 2) hδ]

/-- One translated reading with a finite error budget gives a physical
estimate at that same lattice separation. -/
theorem finite (hT : T.IsPositive) {a τ q δ : ℝ}
    (ha : 0 < a) (hsmall : a < τ) (hq : 0 < q) (hδ : 0 ≤ δ)
    (hlt : q + δ < 1) (x : E) (n : ℕ)
    (test : covariance T ⌈τ/a⌉₊ ((T^n) x) ≤
        (⌈τ/a⌉₊:ℝ)^2 * (q * ‖(T^n) x‖^2 + δ^3)) (y : E) :
    let m := -3 * Real.log (q + δ) / (τ + a)
    |⟪(T^n) x, y⟫| ≤ Real.exp (-m * (a * n)) * (‖x‖ * ‖y‖) + δ * ‖y‖ := by
  intro m
  let N := ⌈τ/a⌉₊
  have hτ := ha.trans hsmall
  have hN : 2 ≤ N := by
    change 1 < ⌈τ/a⌉₊
    rw [Nat.lt_ceil, Nat.cast_one, one_lt_div ha]
    exact hsmall
  have haN : ((N:ℝ) - 1) * a ≤ τ := by
    apply (le_div_iff₀ ha).mp
    exact (sub_lt_iff_lt_add.mpr (Nat.ceil_lt_add_one (div_nonneg hτ.le ha.le))).le
  have span : a * ((N:ℝ)^2 - 1) ≤ (τ + a) * N := by
    linarith only [mul_le_mul_of_nonneg_right haN (Nat.cast_nonneg N : 0 ≤ (N:ℝ)), ha]
  have hpos := add_pos_of_pos_of_nonneg hq hδ
  have hm : 0 < m := div_pos (mul_pos_of_neg_of_neg (by norm_num)
    (Real.log_neg hpos hlt)) (add_pos hτ ha)
  have hqeq : Real.exp (-m * (τ + a) / 3) = q + δ := by
    unfold m
    rw [neg_mul, div_mul_cancel₀ _ (add_pos hτ ha).ne',
      show -(-3 * Real.log (q+δ)) / 3 = Real.log (q+δ) by ring, Real.exp_log hpos]
  have hk := kernelBound N span hm.le
  rw [hqeq] at hk
  rw [show -m * (a * n) = (n:ℝ) * (-m * a) by ring, Real.exp_nat_mul]
  exact tolerant hT (Real.exp_pos _) hδ x n hN hk test y

open Filter in
/-- Scale limits need the triangular test only on one translated vector
per observable and separation. The hypothesis may hold eventually on its
own net, with a vanishing additive error and no uniform lower norm. -/
theorem limit {ι : Type*} {l : Filter ι} [l.NeBot]
    {H : ι → Type*} [∀ i, NormedAddCommGroup (H i)] [∀ i, InnerProductSpace ℝ (H i)]
    (U : ∀ i, H i →L[ℝ] H i) (x y : ∀ i, H i)
    {a δ : ι → ℝ} {n : ι → ℕ} {τ q t C G : ℝ}
    (hq : 0 < q) (hq' : q < 1) (hτ : 0 < τ)
    (mesh : Tendsto a l (nhds 0)) (err : Tendsto δ l (nhds 0))
    (errY : Tendsto (fun i => δ i * ‖y i‖) l (nhds 0))
    (hyp : ∀ᶠ i in l, (U i).IsPositive ∧ 0 < a i ∧ 0 ≤ δ i ∧
      covariance (U i) ⌈τ/a i⌉₊ (((U i)^n i) (x i)) ≤
        (⌈τ/a i⌉₊:ℝ)^2 * (q * ‖((U i)^n i) (x i)‖^2 + (δ i)^3))
    (ht : Tendsto (fun i => a i * (n i : ℝ)) l (nhds t))
    (hC : Tendsto (fun i => ⟪((U i)^n i) (x i), y i⟫) l (nhds C))
    (hG : Tendsto (fun i => ‖x i‖ * ‖y i‖) l (nhds G)) :
    |C| ≤ Real.exp (-(-3 * Real.log q / τ) * t) * G := by
  have denom : Tendsto (fun i => τ + a i) l (nhds τ) := by
    simpa using (tendsto_const_nhds (x := τ)).add mesh
  have qq : Tendsto (fun i => q + δ i) l (nhds q) := by
    simpa using (tendsto_const_nhds (x := q)).add err
  have hm : Tendsto (fun i => -3 * Real.log (q + δ i) / (τ + a i)) l
      (nhds (-3 * Real.log q / τ)) :=
    (tendsto_const_nhds.mul (qq.log hq.ne')).div denom hτ.ne'
  have hu := ((YMPhysical.factor_limit hm ht).mul hG).add errY
  rw [add_zero] at hu
  apply le_of_tendsto_of_tendsto hC.abs hu
  filter_upwards [hyp, mesh.eventually (gt_mem_nhds hτ), qq.eventually (gt_mem_nhds hq')]
    with i hi hsmall hlt
  obtain ⟨hu, ha, hδ, hb⟩ := hi
  exact finite hu ha hsmall hq hδ hlt (x i) (n i) hb (y i)

#print axioms tolerant
#print axioms finite
#print axioms limit
#print axioms retreat
#print axioms backward
#print axioms endpoint
end YMTriangularEndpoint
