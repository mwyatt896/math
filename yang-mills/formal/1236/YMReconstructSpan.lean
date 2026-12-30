import YMReconstructComplex

/-! The common rate only needs to be established on the individual generators
of a dense complex linear span, provided all dyadic correlations are controlled.
A one-time estimate on generators would not have this consequence. -/
open scoped InnerProductSpace
open MeasureTheory
namespace YMReconstruct

section Norm
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    {T : E →L[ℂ] E} {q : ℝ}

/-- An arbitrary prefactor is enough on a single vector. -/
theorem noPrefactor (hT : T.IsPositive) (hq : 0 < q) (x : E) (M : ℝ)
    (bound : ∀ k : ℕ, ‖(T^(2^k : ℕ)) x‖ ≤ M * q^(2^k : ℕ)) :
    (⟪T x,x⟫_ℂ).re ≤ q * ‖x‖^2 := by
  let u := fun k : ℕ => (⟪(T^(2^k : ℕ)) x,x⟫_ℂ).re / q^(2^k : ℕ)
  have hn (k) : 0 ≤ u k := div_nonneg (complexMoments hT x k).1 (by positivity)
  have step (k) : u k ^ 2 ≤ ‖x‖^2 * u (k+1) := by
    unfold u
    rw [div_pow, ← pow_mul q, ← pow_succ (2 : ℕ) k, ← mul_div_assoc]
    exact div_le_div_of_nonneg_right (complexMoments hT x k).2 (by positivity)
  have top (k) : u k ≤ M * ‖x‖ := by
    apply (div_le_iff₀ (by positivity : 0 < q^(2^k : ℕ))).mpr
    apply le_trans (re_inner_le_norm (𝕜 := ℂ) _ _)
    rw [mul_right_comm M]
    exact mul_le_mul_of_nonneg_right (bound k) (norm_nonneg _)
  have first : u 0 ≤ ‖x‖^2 := by
    by_contra! bad
    have hp : 0 < max (u 0 - ‖x‖^2) 0 := (sub_pos.mpr bad).trans_le (le_max_left _ _)
    obtain ⟨k,hk⟩ := pow_unbounded_of_one_lt (M * ‖x‖ / max (u 0 - ‖x‖^2) 0)
      (by norm_num : (1:ℝ) < 2)
    exact (not_lt_of_ge ((YMPhasePilot.amplify _ u (sq_nonneg ‖x‖) hn step k).trans (top k)))
      ((div_lt_iff₀ hp).mp hk)
  simp only [u, pow_zero, pow_one] at first
  rw [mul_comm]
  exact (div_le_iff₀ hq).mp first

theorem onSpan {s : Set E} (hT : T.IsPositive) (hq : 0 < q)
    (test : ∀ w ∈ s, ∃ M : ℝ, ∀ k : ℕ,
      ‖(T^(2^k : ℕ)) (w - T w)‖ ≤ M * q^(2^k : ℕ))
    (x : E) (hx : x ∈ Submodule.span ℂ s) :
    (⟪T (x - T x),x - T x⟫_ℂ).re ≤ q * ‖x - T x‖^2 := by
  have aux : ∃ M : ℝ, ∀ k : ℕ,
      ‖(T^(2^k : ℕ)) (x - T x)‖ ≤ M * q^(2^k : ℕ) := by
    induction hx using Submodule.span_induction with
    | mem y hy => exact test y hy
    | zero => exact ⟨0,fun k => by simp⟩
    | add x y _ _ ihx ihy =>
      obtain ⟨M,hm⟩ := ihx
      obtain ⟨N,hn⟩ := ihy
      refine ⟨M+N, fun k => ?_⟩
      rw [map_add, add_sub_add_comm, map_add, add_mul]
      exact (norm_add_le _ _).trans (add_le_add (hm k) (hn k))
    | smul a x _ ih =>
      obtain ⟨M,hm⟩ := ih
      refine ⟨‖a‖*M, fun k => ?_⟩
      rw [map_smul, ← smul_sub, map_smul, norm_smul, mul_assoc]
      exact mul_le_mul_of_nonneg_left (hm k) (norm_nonneg _)
  obtain ⟨M,hM⟩ := aux
  exact noPrefactor hT hq _ M hM

end Norm

variable {X : Type*} [TopologicalSpace X] [MeasurableSpace X]
    {μ : Measure X} [Measure.IsOpenPosMeasure μ]
    {H : X → Type*} [∀ x, NormedAddCommGroup (H x)] [∀ x, InnerProductSpace ℂ (H x)]
    (S : ∀ x, H x →L[ℂ] H x) (pos : ∀ x, (S x).IsPositive)
    {q : ℝ} (hq : 0 < q)

structure WordBounds (μ : Measure X) (S : ∀ x, H x →L[ℂ] H x) (q : ℝ)
    (v : ∀ x, H x) : Prop where
  normCont : Continuous (fun x => ‖v x‖^2)
  normInt : Integrable (fun x => ‖v x‖^2) μ
  momentCont : ∀ k : ℕ, Continuous (fun x => (⟪((S x)^(2^k : ℕ)) (v x), v x⟫_ℂ).re)
  momentInt : ∀ k : ℕ, Integrable (fun x => (⟪((S x)^(2^k : ℕ)) (v x), v x⟫_ℂ).re) μ
  decay : ∃ A : ℝ, ∀ k : ℕ,
     (∫ x, (⟪((S x)^(2^k : ℕ)) (v x), v x⟫_ℂ).re ∂μ) ≤ A * q ^ (2^k : ℕ)

include pos hq

theorem shifted (v : ∀ x, H x) (b : WordBounds μ S q v) (x : X) (j : ℕ) :
    (⟪((S x)^(2^j : ℕ)) (v x), v x⟫_ℂ).re ≤ q ^ (2^j : ℕ) * ‖v x‖^2 := by
  obtain ⟨A,hA⟩ := b.decay
  refine YMPhasePilot.dyadicMixture (μ := μ) (fun y => ‖v y‖^2)
    (fun k y => (⟪((S y)^(2^(j+k) : ℕ)) (v y), v y⟫_ℂ).re)
    (show 0 < q^(2^j : ℕ) by positivity) (fun _ => sq_nonneg _)
    (fun k y => (complexMoments (pos y) (v y) (j+k)).1)
    (fun k y => (complexMoments (pos y) (v y) (j+k)).2) b.normCont (b.momentCont j)
    b.normInt (fun k => b.momentInt (j+k)) A ?_ x
  intro k
  simpa only [pow_add, pow_mul] using hA (j+k)

theorem wordNorm (v : ∀ x, H x) (b : WordBounds μ S q v) (x : X) (k : ℕ) :
    ‖((S x)^(2^k : ℕ)) (v x)‖ ≤ ‖v x‖ * q ^ (2^k : ℕ) := by
  have h := shifted S pos hq v b x (k+1)
  rw [pow_succ (2:ℕ) k, Nat.mul_two, doubled (pos x), pow_add] at h
  apply le_of_sq_le_sq _ (by positivity)
  rw [mul_pow, sq (q ^ (2^k : ℕ)), mul_comm (‖v x‖^2)]
  exact h

/-- The rate q is shared by the family. Each original word can have its
own prefactor. No mixed correlations between different words are assumed. -/
theorem generators [∀ x, CompleteSpace (H x)] {W : Type*} (word : W → ∀ x, H x)
    (bound : ∀ w, WordBounds μ S q (fun y => word w y - S y (word w y))) (x : X)
    (span : Dense (Submodule.span ℂ (Set.range (fun w => word w x)) : Set (H x)))
    (z : H x) (hz : ∀ y : H x, S x y = y → ⟪y,z⟫_ℂ = 0) :
    (⟪S x z,z⟫_ℂ).re ≤ q * ‖z‖^2 := by
  refine complexExtend (pos x) span q (onSpan (pos x) hq ?_) z hz
  rintro _ ⟨w,rfl⟩
  exact ⟨‖word w x - S x (word w x)‖, wordNorm S pos hq _ (bound w) x⟩

#print axioms noPrefactor
#print axioms onSpan
#print axioms shifted
#print axioms wordNorm
#print axioms generators
end YMReconstruct
