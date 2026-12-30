import YMReconstructWords

/-! Transfer on complex Hilbert spaces using the real part of the matrix element.
The vacuum sector may have a different Hilbert space at each character. -/
open scoped InnerProductSpace
open MeasureTheory
namespace YMReconstruct
section
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    {T : E →L[ℂ] E}

/-- Complex polarization keeps the exact squared norm at doubled time. -/
theorem doubled (hT : T.IsPositive) (v : E) (n : ℕ) :
    (⟪(T^(n+n)) v, v⟫_ℂ).re = ‖(T^n) v‖^2 := by
  have adj (x y : E) : ⟪(T^n) x, y⟫_ℂ = ⟪x, (T^n) y⟫_ℂ := by
    induction n generalizing x y with
    | zero => simp
    | succ n ih =>
      rw [pow_succ', mul_apply_eq_comp, hT.inner_left_eq_inner_right, ih]
      rw [pow_succ' T n |>.symm, pow_succ T n]
      rfl
  rw [pow_add, mul_apply_eq_comp, adj]
  exact (norm_sq_eq_re_inner (𝕜 := ℂ) _).symm

theorem complexMoments (hT : T.IsPositive) (v : E) (k : ℕ) :
    0 ≤ (⟪(T^(2^k : ℕ)) v,v⟫_ℂ).re ∧
    ((⟪(T^(2^k : ℕ)) v,v⟫_ℂ).re)^2 ≤ ‖v‖^2 * (⟪(T^(2^(k+1) : ℕ)) v,v⟫_ℂ).re := by
  have lo : 0 ≤ (⟪(T^(2^k : ℕ)) v,v⟫_ℂ).re := by
    cases k with
    | zero => simpa using hT.re_inner_nonneg_left v
    | succ k =>
      rw [pow_succ (2:ℕ) k, Nat.mul_two, doubled hT]
      exact sq_nonneg _
  refine ⟨lo, ?_⟩
  rw [pow_succ (2:ℕ) k, Nat.mul_two, doubled hT]
  have aux := pow_le_pow_left₀ lo (re_inner_le_norm (𝕜 := ℂ) ((T^(2^k : ℕ)) v) v) 2
  rw [mul_pow, mul_comm] at aux
  exact aux

theorem complexExtend [CompleteSpace E] (hT : T.IsPositive) {s : Set E} (hs : Dense s) (q : ℝ)
    (test : ∀ w ∈ s, (⟪T (w - T w), w - T w⟫_ℂ).re ≤ q * ‖w - T w‖^2)
    (x : E) (hx : ∀ y : E, T y = y → ⟪y,x⟫_ℂ = 0) :
    (⟪T x,x⟫_ℂ).re ≤ q * ‖x‖^2 := by
  refine closure_minimal (t := {v : E | (⟪T v, v⟫_ℂ).re ≤ q * ‖v‖^2})
    ?_ (isClosed_le (Complex.continuous_re.comp (T.continuous.inner continuous_id))
      (continuous_const.mul (continuous_norm.pow 2))) ((denseDifferences hT hs x).mpr hx)
  rintro _ ⟨w,hw,rfl⟩
  exact test w hw
end

variable {X : Type*} [TopologicalSpace X] [MeasurableSpace X]
    {μ : Measure X} [Measure.IsOpenPosMeasure μ]

theorem complexTransfer {H : X → Type*} [∀ x, NormedAddCommGroup (H x)]
    [∀ x, InnerProductSpace ℂ (H x)]
    (S : ∀ x, H x →L[ℂ] H x) (pos : ∀ x, (S x).IsPositive)
    (v : ∀ x, H x) {q : ℝ} (hq : 0 < q)
    (cm : Continuous (fun x => ‖v x‖^2))
    (cc : Continuous (fun x => (⟪S x (v x), v x⟫_ℂ).re))
    (mi : Integrable (fun x => ‖v x‖^2) μ)
    (ci : ∀ k : ℕ, Integrable (fun x => (⟪((S x)^(2^k : ℕ)) (v x), v x⟫_ℂ).re) μ)
    (A : ℝ) (decay : ∀ k : ℕ,
      (∫ x, (⟪((S x)^(2^k : ℕ)) (v x), v x⟫_ℂ).re ∂μ) ≤ A * q ^ (2^k : ℕ)) (x : X) :
    (⟪S x (v x), v x⟫_ℂ).re ≤ q * ‖v x‖^2 := by
  simpa only [pow_zero, pow_one] using
    (YMPhasePilot.dyadicMixture (μ := μ) (fun y => ‖v y‖^2)
      (fun k y => (⟪((S y)^(2^k : ℕ)) (v y), v y⟫_ℂ).re) hq
      (fun _ => sq_nonneg _) (fun k y => (complexMoments (pos y) (v y) k).1)
      (fun k y => (complexMoments (pos y) (v y) k).2) cm
      (by simpa only [pow_zero, pow_one] using cc) mi ci A decay x)

#print axioms doubled
#print axioms complexMoments
#print axioms complexExtend
#print axioms complexTransfer
end YMReconstruct
