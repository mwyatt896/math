import YMReplicaTime

open scoped RealInnerProductSpace
open Finset YMTriangular
noncomputable section
namespace YMReplicaShell
variable {E F I : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [NormedAddCommGroup F] [InnerProductSpace ℝ F] [Fintype I]
  {T : E →L[ℝ] E}

theorem gram (H : I → F) {B : ℝ} (hB : 0 ≤ B)
    (bound : ∀ c : I → ℝ, ‖∑ i, c i • H i‖^2 ≤ B * ∑ i, (c i)^2)
    (v : F) : (∑ i, ⟪v,H i⟫^2) ≤ B * ‖v‖^2 := by
  let c := fun i => ⟪v,H i⟫
  let y := ∑ i, c i • H i
  let s := ∑ i, (c i)^2
  have pair : ⟪v,y⟫ = s := by
    unfold y s c
    rw [inner_sum]
    simp_rw [real_inner_smul_right, sq]
  have cs : s^2 ≤ ‖v‖^2 * ‖y‖^2 := by
    have h := pow_le_pow_left₀ (abs_nonneg _) (abs_real_inner_le_norm v y) 2
    rwa [sq_abs, pair, mul_pow] at h
  change s ≤ _
  rcases (show 0 ≤ s from sum_nonneg fun i _ => sq_nonneg _).eq_or_lt with he | hp
  · exact he.symm.le.trans (mul_nonneg hB (sq_nonneg _))
  apply (mul_le_mul_iff_left₀ hp).mp
  have hh : ‖y‖^2 ≤ B*s := bound c
  linarith only [cs, mul_le_mul_of_nonneg_left hh (sq_nonneg ‖v‖)]

/-- v and w are terminal readings with an identical squared norm.
Conditional independence supplies the pairing hypothesis. -/
theorem replica (T : E →L[ℝ] E) (z : E) (k : ℕ) (v w : F)
    (hv : ‖v‖^2 = ‖z‖^2) (hw : ‖w‖^2 = ‖z‖^2)
    (hp : ⟪v,w⟫ = ‖(T^k) z‖^2) :
    ‖v-w‖^2/2 = ‖z‖^2 - ‖(T^k) z‖^2 := by
  rw [norm_sub_sq_real, hv, hw, hp]
  ring

/-- m is the predictor of terminal reading v on the initial slice. -/
theorem score (T : E →L[ℝ] E) (z : E) (k : ℕ) (v m : F)
    (hv : ‖v‖^2 = ‖z‖^2) (hm : ‖m‖^2 = ‖(T^k) z‖^2)
    (hp : ⟪v,m⟫ = ‖m‖^2)
    (H : I → F) (centered : ∀ i, ⟪m,H i⟫ = 0)
    {B : ℝ} (hB : 0 ≤ B)
    (bound : ∀ c : I → ℝ, ‖∑ i, c i • H i‖^2 ≤ B * ∑ i, (c i)^2) :
    (∑ i, ⟪v,H i⟫^2) ≤ B * (‖z‖^2 - ‖(T^k) z‖^2) := by
  have e : ‖v-m‖^2 = ‖z‖^2 - ‖(T^k) z‖^2 := by
    rw [norm_sub_sq_real, hp, hv, hm]
    ring
  have h := gram H hB bound (v-m)
  simp_rw [inner_sub_left, centered, sub_zero, e] at h
  exact h

theorem certificate (T : E →L[ℝ] E) (z : E) (k : ℕ) (v m : F)
    (hv : ‖v‖^2 = ‖z‖^2) (hm : ‖m‖^2 = ‖(T^k) z‖^2)
    (hp : ⟪v,m⟫ = ‖m‖^2)
    (H : I → F) (centered : ∀ i, ⟪m,H i⟫ = 0)
    {B η ε : ℝ} (hB : 0 < B)
    (bound : ∀ c : I → ℝ, ‖∑ i, c i • H i‖^2 ≤ B * ∑ i, (c i)^2)
    (readout : B * (η * ‖z‖^2 - ε) ≤ ∑ i, ⟪v,H i⟫^2) :
    η * ‖z‖^2 - ε ≤ ‖z‖^2 - ‖(T^k) z‖^2 :=
  (mul_le_mul_iff_right₀ hB).mp
    (readout.trans (score T z k v m hv hm hp H centered hB.le bound))

theorem triangular (hT : T.IsPositive) (hU : ‖T‖ ≤ 1) (z : E)
    {N k : ℕ} (hk : 1 ≤ k) (hN : 4*k ≤ N)
    {η δ : ℝ} (test : η * ‖z‖^2 - 4*δ^3 ≤ ‖z‖^2 - ‖(T^k) z‖^2) :
    covariance T N z ≤ (N:ℝ)^2 * ((1-η/4)*‖z‖^2 + δ^3) := by
  refine le_trans (YMReplicaTime.covarianceBound hT hU z hk hN) ?_
  exact mul_le_mul_of_nonneg_left (by linarith) (sq_nonneg _)

open Filter in
theorem limit {ι : Type*} {l : Filter ι} [l.NeBot]
    {J : ι → Type*} [∀ i, NormedAddCommGroup (J i)] [∀ i, InnerProductSpace ℝ (J i)]
    (U : ∀ i, J i →L[ℝ] J i) (x y : ∀ i, J i)
    {a δ : ι → ℝ} {n k : ι → ℕ} {τ η t C G : ℝ}
    (hη : 0 < η) (hη' : η < 4) (hτ : 0 < τ)
    (mesh : Tendsto a l (nhds 0)) (err : Tendsto δ l (nhds 0))
    (errY : Tendsto (fun i => δ i * ‖y i‖) l (nhds 0))
    (hyp : ∀ᶠ i in l, (U i).IsPositive ∧ ‖U i‖ ≤ 1 ∧ 0 < a i ∧ 0 ≤ δ i ∧
      1 ≤ k i ∧ 4*k i ≤ ⌈τ/a i⌉₊ ∧
      let z := ((U i)^n i) (x i)
      η * ‖z‖^2 - 4*(δ i)^3 ≤ ‖z‖^2 - ‖((U i)^k i) z‖^2)
    (ht : Tendsto (fun i => a i * (n i : ℝ)) l (nhds t))
    (hC : Tendsto (fun i => ⟪((U i)^n i) (x i), y i⟫) l (nhds C))
    (hG : Tendsto (fun i => ‖x i‖ * ‖y i‖) l (nhds G)) :
    |C| ≤ Real.exp (-(-3 * Real.log (1-η/4) / τ) * t) * G := by
  apply YMTriangularEndpoint.limit U x y (by linarith) (by linarith) hτ mesh err errY _ ht hC hG
  filter_upwards [hyp] with i hi
  obtain ⟨hT,hU,ha,hδ,hk,hN,hb⟩ := hi
  exact ⟨hT,ha,hδ,triangular hT hU _ hk hN hb⟩

#print axioms gram
#print axioms replica
#print axioms score
#print axioms certificate
#print axioms triangular
#print axioms limit
end YMReplicaShell
