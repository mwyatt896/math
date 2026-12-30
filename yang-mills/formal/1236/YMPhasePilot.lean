import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Analysis.InnerProductSpace.Positive
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! Conditional phase transfer, independent of any particular Yang–Mills construction.
C k x denotes the time 2^k correlation in phase x. The zero-time value is m x.
The transfer and the decay estimates must be supplied by the application. -/
open MeasureTheory
namespace YMPhasePilot

theorem doubleStep {b u v : ℝ} (hb : 0 ≤ b) (hv : 0 ≤ v)
    (h : u ^ 2 ≤ b * v) : 2 * (u - b) ≤ v - b := by
  rcases hb.eq_or_lt with e | p
  · rw [← e] at h ⊢
    nlinarith
  · apply (mul_le_mul_iff_right₀ p).mp
    nlinarith [sq_nonneg (u - b)]

theorem amplify (b : ℝ) (u : ℕ → ℝ) (hb : 0 ≤ b) (hu : ∀ k, 0 ≤ u k)
    (h : ∀ k, u k ^ 2 ≤ b * u (k+1)) (k : ℕ) :
    (2:ℝ)^k * max (u 0 - b) 0 ≤ u k := by
  have aux (n : ℕ) : (2:ℝ)^n * (u 0 - b) ≤ u n - b := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [pow_succ', mul_assoc]
      exact (mul_le_mul_of_nonneg_left ih (by norm_num : (0:ℝ) ≤ 2)).trans
        (doubleStep hb (hu _) (h n))
  rcases le_total (u 0 - b) 0 with hn | hp
  · rw [max_eq_right hn, mul_zero]; exact hu k
  · rw [max_eq_left hp]; exact (aux k).trans (sub_le_self _ hb)

variable {X : Type*} [TopologicalSpace X] [MeasurableSpace X]
    {μ : Measure X} [Measure.IsOpenPosMeasure μ]

/-- The exceptional phase cannot hide if the one-step excess is continuous.
No continuity of any higher moment is required. -/
theorem everyPhase (m : X → ℝ) (u : ℕ → X → ℝ)
    (hm : ∀ x, 0 ≤ m x) (hu : ∀ k x, 0 ≤ u k x)
    (cs : ∀ k x, u k x ^ 2 ≤ m x * u (k+1) x)
    (cont : Continuous (fun x => u 0 x - m x))
    (mi : Integrable m μ) (ui : ∀ k, Integrable (u k) μ)
    (A : ℝ) (mean : ∀ k, (∫ x, u k x ∂μ) ≤ A) (x : X) :
    u 0 x ≤ m x := by
  by_contra! h
  let F := fun y => max (u 0 y - m y) 0
  have fi : Integrable F μ := ((ui 0).sub mi).pos_part
  have fc : Continuous F := cont.max continuous_const
  have fp : 0 < ∫ y, F y ∂μ :=
    integral_pos_of_integrable_nonneg_nonzero fc fi (fun _ => le_max_right _ _)
      (x := x) (ne_of_gt (lt_of_lt_of_le (sub_pos.mpr h) (le_max_left _ _)))
  obtain ⟨k,hk⟩ := pow_unbounded_of_one_lt (A / ∫ y, F y ∂μ) (by norm_num : (1:ℝ) < 2)
  have low : (∫ y, (2:ℝ)^k * F y ∂μ) ≤ ∫ y, u k y ∂μ :=
    integral_mono (fi.const_mul _) (ui k)
      (fun y => amplify (m y) (fun n => u n y) (hm y) (fun n => hu n y) (fun n => cs n y) k)
  rw [integral_const_mul] at low
  exact (not_lt_of_ge (low.trans (mean k))) ((div_lt_iff₀ fp).mp hk)

/-- One positive rate q at physical separations h,2h,4h,..., with any finite
prefactor A per word, gives the same one-step bound in every phase. -/
theorem dyadicMixture (m : X → ℝ) (C : ℕ → X → ℝ) {q : ℝ} (hq : 0 < q)
    (hm : ∀ x, 0 ≤ m x) (hc : ∀ k x, 0 ≤ C k x)
    (cs : ∀ k x, C k x ^ 2 ≤ m x * C (k+1) x)
    (cm : Continuous m) (cc : Continuous (C 0))
    (mi : Integrable m μ) (ci : ∀ k, Integrable (C k) μ)
    (A : ℝ) (decay : ∀ k : ℕ, (∫ x, C k x ∂μ) ≤ A * q ^ (2^k : ℕ)) (x : X) :
    C 0 x ≤ q * m x := by
  let u := fun k : ℕ => fun y => C k y / q ^ (2^k : ℕ)
  have ui (k : ℕ) : Integrable (u k) μ := (ci k).div_const _
  have uc : Continuous (fun y => u 0 y - m y) := (cc.div_const _).sub cm
  have step (k : ℕ) (y : X) : u k y ^ 2 ≤ m y * u (k+1) y := by
    unfold u
    rw [div_pow, pow_succ (2 : ℕ), pow_mul, ← mul_div_assoc]
    exact div_le_div_of_nonneg_right (cs k y) (by positivity)
  have mean (k : ℕ) : (∫ y, u k y ∂μ) ≤ A := by
    unfold u
    rw [integral_div]
    exact (div_le_iff₀ (by positivity)).mpr (decay k)
  have r := everyPhase m u hm (fun k y => div_nonneg (hc k y) (by positivity))
    step uc mi ui A mean x
  simp only [u, pow_zero, pow_one] at r
  rw [mul_comm]
  exact (div_le_iff₀ hq).mp r

open scoped RealInnerProductSpace
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    {T : E →L[ℝ] E}

/-- One time difference on each side gives the second forward difference. -/
theorem difference (hT : T.IsPositive) (w : E) (n : ℕ) :
    ⟪(T^n) (w - T w), w - T w⟫ =
    ⟪(T^n) w, w⟫ - 2 * ⟪(T^(n+1)) w, w⟫ + ⟪(T^(n+2)) w, w⟫ := by
  have t1 : (T^(n+1)) w = (T^n) (T w) := by rw [pow_succ]; rfl
  have t2 : (T^(n+1)) w = T ((T^n) w) := by rw [pow_succ']; rfl
  have t3 : (T^(n+2)) w = T ((T^n) (T w)) := by
    rw [show n+2 = n+1+1 by rfl, pow_succ' T (n+1), ← t1]
    rfl
  rw [map_sub, inner_sub_left, inner_sub_right, inner_sub_right, t3,
    ← hT.inner_left_eq_inner_right, ← hT.inner_left_eq_inner_right, ← t2, ← t1]
  ring

theorem adjointPower (hT : T.IsPositive) (x y : E) (n : ℕ) :
    ⟪(T^n) x, y⟫ = ⟪x, (T^n) y⟫ := by
  induction n generalizing x y with
  | zero => simp
  | succ n ih =>
    rw [pow_succ', mul_apply_eq_comp, hT.inner_left_eq_inner_right, ih]
    rw [pow_succ' T n |>.symm, pow_succ T n]
    rfl

theorem momentSquare (hT : T.IsPositive) (x : E) (n : ℕ) :
    ⟪(T^(n+n)) x, x⟫ = ‖(T^n) x‖^2 := by
  rw [pow_add, mul_apply_eq_comp, adjointPower hT, real_inner_self_eq_norm_sq]

theorem dyadicCS (hT : T.IsPositive) (x : E) (k : ℕ) :
    ⟪(T^(2^k : ℕ)) x, x⟫^2 ≤ ‖x‖^2 * ⟪(T^(2^(k+1) : ℕ)) x, x⟫ := by
  rw [pow_succ (2:ℕ) k, Nat.mul_two, momentSquare hT]
  have hs := pow_le_pow_left₀ (abs_nonneg _) (abs_real_inner_le_norm ((T^(2^k : ℕ)) x) x) 2
  rw [sq_abs, mul_pow, mul_comm] at hs
  exact hs

theorem dyadicPos (hT : T.IsPositive) (x : E) (k : ℕ) :
    0 ≤ ⟪(T^(2^k : ℕ)) x, x⟫ := by
  cases k with
  | zero => simpa using hT.inner_nonneg_left x
  | succ k =>
    rw [pow_succ (2:ℕ) k, Nat.mul_two, momentSquare hT]
    exact sq_nonneg _

/-- The Hilbert spaces do not have to be identified across phases. -/
theorem transfer {H : X → Type*} [∀ x, NormedAddCommGroup (H x)]
    [∀ x, InnerProductSpace ℝ (H x)]
    (S : ∀ x, H x →L[ℝ] H x) (pos : ∀ x, (S x).IsPositive)
    (v : ∀ x, H x) {q : ℝ} (hq : 0 < q)
    (cm : Continuous (fun x => ‖v x‖^2))
    (cc : Continuous (fun x => ⟪S x (v x), v x⟫))
    (mi : Integrable (fun x => ‖v x‖^2) μ)
    (ci : ∀ k : ℕ, Integrable (fun x => ⟪((S x)^(2^k : ℕ)) (v x), v x⟫) μ)
    (A : ℝ) (decay : ∀ k : ℕ,
      (∫ x, ⟪((S x)^(2^k : ℕ)) (v x), v x⟫ ∂μ) ≤ A * q ^ (2^k : ℕ)) (x : X) :
    ⟪S x (v x), v x⟫ ≤ q * ‖v x‖^2 := by
  simpa only [pow_zero, pow_one] using
    (dyadicMixture (μ := μ) (fun y => ‖v y‖^2)
      (fun k y => ⟪((S y)^(2^k : ℕ)) (v y), v y⟫) hq
      (fun _ => sq_nonneg _) (fun k y => dyadicPos (pos y) (v y) k)
      (fun k y => dyadicCS (pos y) (v y) k) cm
      (by simpa only [pow_zero, pow_one] using cc) mi ci A decay x)

/-- Density is required on the set of tested vectors, including combinations.
A collection of bounds on basis vectors alone would not suffice. -/
theorem extendBound (T : E →L[ℝ] E) (q : ℝ) (s : Set E)
    (test : ∀ v ∈ s, ⟪T v, v⟫ ≤ q * ‖v‖^2)
    (x : E) (hx : x ∈ closure s) : ⟪T x, x⟫ ≤ q * ‖x‖^2 := by
  exact closure_minimal (t := {v : E | ⟪T v, v⟫ ≤ q * ‖v‖^2})
    (fun v hv => test v hv)
    (isClosed_le (T.continuous.inner continuous_id)
      (continuous_const.mul (continuous_norm.pow 2))) hx

#print axioms transfer
#print axioms extendBound
#print axioms adjointPower
#print axioms momentSquare
#print axioms dyadicCS
#print axioms dyadicPos
#print axioms doubleStep
#print axioms amplify
#print axioms everyPhase
#print axioms dyadicMixture
#print axioms difference
end YMPhasePilot
