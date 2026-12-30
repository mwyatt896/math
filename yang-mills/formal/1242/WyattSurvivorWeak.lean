import WyattSurvivorPhysical
open YangMills Filter Set
open scoped InnerProductSpace Topology
noncomputable section
namespace WyattYM.Survivor

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]

def silent (x : ℕ → H) : Submodule ℂ H where
  carrier := {z | Tendsto (fun n => ⟪z,x n⟫_ℂ) atTop (𝓝 0)}
  add_mem' := by
    intro y z hy hz
    change Tendsto (fun n => ⟪y,x n⟫_ℂ) atTop (𝓝 0) at hy
    change Tendsto (fun n => ⟪z,x n⟫_ℂ) atTop (𝓝 0) at hz
    change Tendsto (fun n => ⟪y+z,x n⟫_ℂ) atTop (𝓝 0)
    simpa only [inner_add_left,add_zero] using hy.add hz
  zero_mem' := by
    change Tendsto (fun n => ⟪(0:H),x n⟫_ℂ) atTop (𝓝 0)
    simp
  smul_mem' := by
    intro a y hy
    change Tendsto (fun n => ⟪y,x n⟫_ℂ) atTop (𝓝 0) at hy
    change Tendsto (fun n => ⟪a • y,x n⟫_ℂ) atTop (𝓝 0)
    simpa only [inner_smul_left,mul_zero] using hy.const_mul (starRingEnd ℂ a)

theorem perturb (u v x : H) (hx : ‖x‖ ≤ 1) :
    ‖⟪u,x⟫_ℂ‖ ≤ dist u v + ‖⟪v,x⟫_ℂ‖ := by
  rw [dist_eq_norm]
  have h := (norm_inner_le_norm (𝕜:=ℂ) (u-v) x).trans
    (mul_le_of_le_one_right (norm_nonneg _) hx)
  rw [inner_sub_left] at h
  exact (norm_le_norm_sub_add _ _).trans (add_le_add_left h _)

theorem closedSilent {x : ℕ → H} (bounded : ∀ n, ‖x n‖ ≤ 1)
    {z : H} (hz : z ∈ closure (silent x : Set H)) : z ∈ silent x := by
  change Tendsto (fun n => ⟪z,x n⟫_ℂ) atTop (𝓝 0)
  refine Metric.tendsto_nhds.mpr ?_
  intro ε hε
  obtain ⟨v,hv,hd⟩ := Metric.mem_closure_iff.mp hz _ (half_pos hε)
  change Tendsto (fun n => ⟪v,x n⟫_ℂ) atTop (𝓝 0) at hv
  filter_upwards [Metric.tendsto_nhds.mp hv _ (half_pos hε)] with n hn
  rw [dist_zero_right] at hn ⊢
  exact (perturb z v _ (bounded n)).trans_lt (by linarith)

theorem weak [CompleteSpace H] {I : Type*} (U : I → H →L[ℂ] H)
    (Ω : H) (rigid : ∀ y : H, (∀ a, U a y = y) → ∃ scalar : ℂ, scalar • Ω = y)
    (x : ℕ → H) (bounded : ∀ n, ‖x n‖ ≤ 1) (center : ∀ n, ⟪Ω,x n⟫_ℂ = 0)
    (inv : ∀ a, Tendsto (fun n => U a (x n) - x n) atTop (𝓝 0))
    (z : H) : Tendsto (fun n => ⟪z,x n⟫_ℂ) atTop (𝓝 0) := by
  have sv : Ω ∈ silent x := by
    change Tendsto (fun n => ⟪Ω,x n⟫_ℂ) atTop (𝓝 0)
    simp only [center]
    exact tendsto_const_nhds
  have diff (a : I) (w : H) : (U a).adjoint w - w ∈ silent x := by
    change Tendsto (fun n => ⟪(U a).adjoint w - w,x n⟫_ℂ) atTop (𝓝 0)
    have t := (tendsto_const_nhds (x:=w)).inner (𝕜:=ℂ) (inv a)
    simpa only [inner_sub_left,ContinuousLinearMap.adjoint_inner_left,inner_sub_right,inner_zero_right] using t
  have bot : (silent x)ᗮ = ⊥ := by
    apply bot_unique
    intro y hy
    have orth := (Submodule.mem_orthogonal _ _).mp hy
    have fixedU (a : I) : U a y = y := by
      have test := orth _ (diff a (U a y-y))
      rw [inner_sub_left,ContinuousLinearMap.adjoint_inner_left,← inner_sub_right] at test
      exact sub_eq_zero.mp (inner_self_eq_zero.mp test)
    obtain ⟨scalar,hs⟩ := rigid y fixedU
    have yy := orth _ ((silent x).smul_mem scalar sv)
    rw [hs] at yy
    exact inner_self_eq_zero.mp yy
  have mem : z ∈ closure (silent x : Set H) := by
    rw [← Submodule.topologicalClosure_coe,SetLike.mem_coe,
      ← Submodule.orthogonal_orthogonal_eq_closure,bot,Submodule.bot_orthogonal_eq_top]
    exact Submodule.mem_top
  exact closedSilent bounded mem

/-- A bounded centered sequence that becomes translation invariant escapes
every compact family of probes. The probes may vary with the sequence. -/
theorem escape [CompleteSpace H] {I : Type*} (U : I → H →L[ℂ] H)
    (Ω : H) (rigid : ∀ y : H, (∀ a, U a y = y) → ∃ scalar : ℂ, scalar • Ω = y)
    (x : ℕ → H) (bounded : ∀ n, ‖x n‖ ≤ 1) (center : ∀ n, ⟪Ω,x n⟫_ℂ = 0)
    (inv : ∀ a, Tendsto (fun n => U a (x n) - x n) atTop (𝓝 0))
    {K : Set H} (compact : IsCompact K) (u : ℕ → H) (hu : ∀ n, u n ∈ K)
    {δ : ℝ} (hd : 0 < δ) (detect : ∀ n, δ ≤ ‖⟪u n,x n⟫_ℂ‖) : False := by
  obtain ⟨z,_,j,hj,hz⟩ := compact.tendsto_subseq hu
  have ht := (weak U Ω rigid x bounded center inv z).comp hj.tendsto_atTop
  have ht' : Tendsto (fun n => ‖⟪z,x (j n)⟫_ℂ‖) atTop (𝓝 0) := by simpa using ht.norm
  obtain ⟨n,hn,hk⟩ := ((Metric.tendsto_nhds.mp hz _ (half_pos hd)).and
    (ht'.eventually (gt_mem_nhds (half_pos hd)))).exists
  change dist (u (j n)) z < δ / 2 at hn
  change ‖⟪z,x (j n)⟫_ℂ‖ < δ / 2 at hk
  linarith only [hn,hk,detect (j n),perturb (u (j n)) z _ (bounded (j n))]

#print axioms perturb
#print axioms closedSilent
#print axioms weak
#print axioms escape
end WyattYM.Survivor
