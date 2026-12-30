import WyattPhysical

/- Eight conditional erasures on the same unit shell. A finite product
admitting a compact observation plus a strict remainder rules out loss of
compactness for nearly common fixed points. -/
open Filter Set
open scoped Topology
noncomputable section
namespace WyattYM.Survivor

variable {H : Type*} [MetricSpace H] {E : Type*} [PseudoMetricSpace E]

def cost (P : Fin 8 → H → H) (x : H) := ∑ c, dist (P c x) x ^ 2

def walk (P : Fin 8 → H → H) : List (Fin 8) → H → H
  | [] => id
  | c :: cs => P c ∘ walk P cs

variable {P : Fin 8 → H → H} {A : Set H}

theorem nonnegative (x : H) : 0 ≤ cost P x :=
  Finset.sum_nonneg (fun _ _ => sq_nonneg _)

theorem visible (x : H) (i : Fin 8) : dist (P i x) x ≤ Real.sqrt (cost P x) := by
  refine Real.le_sqrt_of_sq_le ?_
  exact Finset.single_le_sum (f := fun c => dist (P c x) x ^ 2)
    (fun _ _ => sq_nonneg _) (Finset.mem_univ i)

theorem travel (short : ∀ c x y, dist (P c x) (P c y) ≤ dist x y)
    (cs : List (Fin 8)) (x : H) :
    dist (walk P cs x) x ≤ (cs.length : ℝ) * Real.sqrt (cost P x) := by
  induction cs with
  | nil => simp [walk]
  | cons c cs ih =>
    refine le_trans (dist_triangle _ (P c x) _) ?_
    simp only [walk, Function.comp_apply, List.length_cons, Nat.cast_add,
      Nat.cast_one, add_mul, one_mul]
    exact add_le_add ((short c _ _).trans ih) (visible x c)

theorem fixed (x : H) (h : cost P x = 0) (i : Fin 8) : P i x = x := by
  have hv := visible (P:=P) x i
  rw [h, Real.sqrt_zero] at hv
  exact dist_eq_zero.mp (le_antisymm hv dist_nonneg)

theorem survivors (fail : ¬ ∃ η : ℝ, 0 < η ∧ ∀ x ∈ A, η ≤ cost P x) :
    ∃ x : ℕ → H, (∀ n, x n ∈ A) ∧ Tendsto (fun n => cost P (x n)) atTop (𝓝 0) := by
  push Not at fail
  choose x hx hr using fun n : ℕ => fail (1/((n:ℝ)+1)) (by positivity)
  exact ⟨x,hx,tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
    tendsto_one_div_add_atTop_nhds_zero_nat (fun _ => nonnegative _) (fun n => (hr n).le)⟩

/-- A convergent subsequence of candidate survivors yields an exact one. -/
theorem extract (cont : ∀ i, Continuous (P i)) (closed : IsClosed A)
    {x : ℕ → H} (hx : ∀ n, x n ∈ A)
    (loss : Tendsto (fun n => cost P (x n)) atTop (𝓝 0))
    {j : ℕ → ℕ} (hj : StrictMono j)
    {z : H} (hz : Tendsto (x ∘ j) atTop (𝓝 z)) :
    z ∈ A ∧ ∀ c, P c z = z := by
  have hc : Continuous (cost P) := by
    unfold cost
    exact continuous_finsetSum _ (fun i _ => ((cont i).dist continuous_id).pow 2)
  have zero := tendsto_nhds_unique (hc.continuousAt.tendsto.comp hz)
    (loss.comp hj.tendsto_atTop)
  exact ⟨closed.mem_of_tendsto hz (Eventually.of_forall (fun n => hx (j n))), fixed z zero⟩

/-- The ordered product moves a difference by a compact coordinate plus q
times its original length. No lower singular value of an erasure is assumed. -/
theorem capture (short : ∀ c x y, dist (P c x) (P c y) ≤ dist x y)
    (cs : List (Fin 8)) (K : H → E) {q : ℝ} (strict : q < 1)
    (control : ∀ x ∈ A, ∀ y ∈ A,
      dist (walk P cs x) (walk P cs y) ≤ dist (K x) (K y) + q * dist x y)
    {x : ℕ → H} (hx : ∀ n, x n ∈ A)
    (loss : Tendsto (fun n => cost P (x n)) atTop (𝓝 0))
    (observed : CauchySeq (K ∘ x)) : CauchySeq x := by
  have lim : Tendsto (fun n => (cs.length : ℝ) * Real.sqrt (cost P (x n))) atTop (𝓝 0) := by
    simpa using (loss.sqrt.const_mul (cs.length:ℝ))
  refine Metric.cauchySeq_iff.mpr ?_
  intro ε hε
  let u := (1-q)*ε/3
  have hu : 0 < u := div_pos (mul_pos (sub_pos.mpr strict) hε) (by norm_num)
  obtain ⟨N,hN⟩ := Metric.cauchySeq_iff.mp observed u hu
  obtain ⟨M,hM⟩ := eventually_atTop.1 (lim.eventually (gt_mem_nhds hu))
  refine ⟨max N M, ?_⟩
  intro i hi j hj
  have dK : dist (K (x i)) (K (x j)) < u :=
    hN i (le_trans (le_max_left ..) hi) j (le_trans (le_max_left ..) hj)
  have di : dist (walk P cs (x i)) (x i) < u :=
    lt_of_le_of_lt (travel short cs _) (hM i (le_trans (le_max_right ..) hi))
  have dj : dist (walk P cs (x j)) (x j) < u :=
    lt_of_le_of_lt (travel short cs _) (hM j (le_trans (le_max_right ..) hj))
  have d := dist_triangle (x i) (walk P cs (x i)) (x j)
  rw [dist_comm (x i) (walk P cs (x i))] at d
  apply lt_of_mul_lt_mul_left _ (sub_nonneg.mpr strict.le)
  unfold u at dK di dj
  linarith only [d, dist_triangle (walk P cs (x i)) (walk P cs (x j)) (x j),
    di, dj, dK, control (x i) (hx i) (x j) (hx j)]

theorem compactAlternative [CompleteSpace H]
    (short : ∀ c x y, dist (P c x) (P c y) ≤ dist x y)
    (closed : IsClosed A) (cs : List (Fin 8)) (K : H → E)
    (compact : IsCompact (closure (K '' A))) {q : ℝ} (strict : q < 1)
    (control : ∀ x ∈ A, ∀ y ∈ A,
      dist (walk P cs x) (walk P cs y) ≤ dist (K x) (K y) + q * dist x y)
    (rigid : ∀ x ∈ A, (∀ c, P c x = x) → False) :
    ∃ η : ℝ, 0 < η ∧ ∀ x ∈ A, η ≤ cost P x := by
  by_contra fail
  obtain ⟨x,hx,h0⟩ := survivors fail
  obtain ⟨_,_,j,hj,hK⟩ := compact.tendsto_subseq (x:=K ∘ x)
    (fun n => subset_closure ⟨x n,hx n,rfl⟩)
  have hc := capture short cs K strict control (x:=x ∘ j) (fun n => hx (j n))
    (h0.comp hj.tendsto_atTop) hK.cauchySeq
  obtain ⟨z,hz⟩ := cauchySeq_tendsto_of_complete hc
  have cont : ∀ i, Continuous (P i) := fun i =>
    (LipschitzWith.of_dist_le_mul (K:=1) (f:=P i) (by simpa using short i)).continuous
  have pair := extract cont closed hx h0 hj hz
  exact rigid z pair.1 pair.2

#print axioms nonnegative
#print axioms visible
#print axioms travel
#print axioms fixed
#print axioms survivors
#print axioms extract
#print axioms capture
#print axioms compactAlternative
end WyattYM.Survivor
