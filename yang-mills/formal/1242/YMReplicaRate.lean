import YMReplicaShell
open scoped RealInnerProductSpace
open YMTriangular YMTriangularEndpoint
noncomputable section
namespace YMReplicaRate

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    {T : E →L[ℝ] E}

theorem single (hT : T.IsPositive) (z : E) {c : ℝ} (hc : 0 < c)
    {k : ℕ} (hk : 1 ≤ k) (test : ‖(T^k) z‖^2 ≤ c^(2*k) * ‖z‖^2) :
    ⟪T z,z⟫ ≤ c * ‖z‖^2 := by
  have hm := YMReplicaTime.lagShift hT z k 0
  rw [zero_add, pow_zero, one_apply_eq_self, real_inner_self_eq_norm_sq] at hm
  by_contra! h
  have hpos : 0 < ‖z‖^2 := by
    have nz : z ≠ 0 := by intro e; simp [e] at h
    exact pow_pos (norm_pos_iff.mpr nz) 2
  let r := ⟪T z,z⟫ / ‖z‖^2
  have hr : c < r := (lt_div_iff₀ hpos).mpr h
  have he : r*‖z‖^2 = ⟪T z,z⟫ := div_mul_cancel₀ _ hpos.ne'
  have ml := moment hT z (hc.trans hr).le he.le (2*k)
  rw [hm] at ml
  exact (not_lt_of_ge (ml.trans test))
    (mul_lt_mul_of_pos_right (pow_lt_pow_left₀ hr hc.le (by omega : 2*k ≠ 0)) hpos)

/-- Direct use of the endpoint replica loss improves the triangular rate.
No bound on the norm of T is needed for this implication. -/
theorem endpoint (hT : T.IsPositive) (x y : E) (n : ℕ) {c δ η : ℝ}
    (hc : 0 < c) (hδ : 0 ≤ δ) {k : ℕ} (hk : 1 ≤ k)
    (size : 1-η+δ ≤ c^(2*k))
    (test : let z := (T^n) x
            η * ‖z‖^2 - δ^3 ≤ ‖z‖^2 - ‖(T^k) z‖^2) :
    |⟪(T^n) x,y⟫| ≤ c^n * (‖x‖*‖y‖) + δ * ‖y‖ := by
  let z := (T^n) x
  rcases le_total ‖z‖ δ with hs | hl
  · exact (abs_real_inner_le_norm _ _).trans ((mul_le_mul_of_nonneg_right hs
      (norm_nonneg _)).trans (le_add_of_nonneg_left (by positivity)))
  have last : ⟪T z,z⟫ ≤ c * ‖z‖^2 := by
    apply single hT z hc hk
    have er := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hδ hl 2) hδ
    change η * ‖z‖^2 - δ^3 ≤ ‖z‖^2 - ‖(T^k) z‖^2 at test
    linarith only [test, er, mul_le_mul_of_nonneg_right size (sq_nonneg ‖z‖)]
  apply le_trans _ (le_add_of_nonneg_right (by positivity))
  rw [← mul_assoc]
  exact (abs_real_inner_le_norm _ _).trans
    (mul_le_mul_of_nonneg_right (backward hT hc x n last) (norm_nonneg _))

theorem finite (hT : T.IsPositive) (x y : E) (n : ℕ) {a τ δ η : ℝ}
    (ha : 0 < a) (hτ : 0 < τ) (hη : η < 1) (hδ : 0 ≤ δ) (hd : δ < η)
    {k : ℕ} (hk : 1 ≤ k) (span : 4*k ≤ ⌈τ/a⌉₊)
    (test : let z := (T^n) x
            η * ‖z‖^2 - δ^3 ≤ ‖z‖^2 - ‖(T^k) z‖^2) :
    let m := -2 * Real.log (1-η+δ)/(τ+a)
    |⟪(T^n) x,y⟫| ≤ Real.exp (-m * (a * n)) * (‖x‖*‖y‖) + δ * ‖y‖ := by
  intro m
  have hN : (4:ℝ)*k ≤ ⌈τ/a⌉₊ := by exact_mod_cast span
  have hs : ((4:ℝ)*k - 1)*a ≤ τ := by
    apply (le_div_iff₀ ha).mp
    have h := Nat.ceil_lt_add_one (div_nonneg hτ.le ha.le)
    linarith
  have hq : 0 < 1-η+δ := by linarith
  have hm : 0 < m := div_pos
    (mul_pos_of_neg_of_neg (by norm_num) (Real.log_neg hq (by linarith))) (add_pos hτ ha)
  have eq : -m * (τ+a) / 2 = Real.log (1-η+δ) := by
    unfold m
    rw [neg_mul, div_mul_cancel₀ _ (add_pos hτ ha).ne']
    ring
  rw [show -m * (a * n) = (n:ℝ) * (-m * a) by ring, Real.exp_nat_mul]
  apply endpoint hT x y n (Real.exp_pos _) hδ hk _ test
  rw [← Real.exp_nat_mul, ← Real.log_le_iff_le_exp hq, ← eq]
  push_cast
  linarith only [mul_le_mul_of_nonneg_left hs hm.le]

open Filter in
theorem limit {ι : Type*} {l : Filter ι} [l.NeBot]
    {J : ι → Type*} [∀ i, NormedAddCommGroup (J i)] [∀ i, InnerProductSpace ℝ (J i)]
    (U : ∀ i, J i →L[ℝ] J i) (x y : ∀ i, J i)
    {a δ : ι → ℝ} {n k : ι → ℕ} {τ η t C G : ℝ}
    (hη : 0 < η) (hη' : η < 1) (hτ : 0 < τ)
    (mesh : Tendsto a l (nhds 0)) (err : Tendsto δ l (nhds 0))
    (errY : Tendsto (fun i => δ i * ‖y i‖) l (nhds 0))
    (hyp : ∀ᶠ i in l, (U i).IsPositive ∧ 0 < a i ∧ 0 ≤ δ i ∧
      1 ≤ k i ∧ 4*k i ≤ ⌈τ/a i⌉₊ ∧
      let z := ((U i)^n i) (x i)
      η * ‖z‖^2 - (δ i)^3 ≤ ‖z‖^2 - ‖((U i)^k i) z‖^2)
    (ht : Tendsto (fun i => a i * (n i : ℝ)) l (nhds t))
    (hC : Tendsto (fun i => ⟪((U i)^n i) (x i), y i⟫) l (nhds C))
    (hG : Tendsto (fun i => ‖x i‖ * ‖y i‖) l (nhds G)) :
    |C| ≤ Real.exp (-(-2 * Real.log (1-η) / τ) * t) * G := by
  have denom : Tendsto (fun i => τ + a i) l (nhds τ) := by
    simpa using (tendsto_const_nhds (x := τ)).add mesh
  have qq : Tendsto (fun i => 1-η+δ i) l (nhds (1-η)) := by
    simpa using (tendsto_const_nhds (x := 1-η)).add err
  have hm : Tendsto (fun i => -2 * Real.log (1-η+δ i) / (τ + a i)) l
      (nhds (-2 * Real.log (1-η) / τ)) :=
    (tendsto_const_nhds.mul (qq.log (by linarith))).div denom hτ.ne'
  have hu := ((YMPhysical.factor_limit hm ht).mul hG).add errY
  rw [add_zero] at hu
  apply le_of_tendsto_of_tendsto hC.abs hu
  filter_upwards [hyp, err.eventually (gt_mem_nhds hη)] with i hi hsmall
  obtain ⟨hT,ha,hδ,hk,hN,hb⟩ := hi
  exact finite hT (x i) (y i) (n i) ha hτ hη' hδ hsmall hk hN hb

#print axioms single
#print axioms endpoint
#print axioms finite
#print axioms limit
end YMReplicaRate
