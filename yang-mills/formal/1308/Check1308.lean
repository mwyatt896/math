import YMPhasePilot
import Blocks1296
set_option autoImplicit false
open MeasureTheory YMPhasePilot
open scoped RealInnerProductSpace
namespace Check1308
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    {T : E →L[ℝ] E} {q : ℝ}

theorem dyadic (pos : T.IsPositive) (hq : 0 < q) (x : E) {C : ℝ}
    (h : ∀ k : ℕ, ⟪(T^(2^k : ℕ)) x,x⟫ ≤ C*q^(2^k : ℕ)) :
    ⟪T x,x⟫ ≤ q * ‖x‖^2 := by
  let u := fun k : ℕ => ⟪(T^(2^k : ℕ)) x,x⟫ / q^(2^k : ℕ)
  have step (k : ℕ) : u k ^ 2 ≤ ‖x‖^2 * u (k+1) := by
    unfold u
    rw [div_pow, pow_succ (2 : ℕ), pow_mul q, ← mul_div_assoc]
    have hp := dyadicCS pos x k
    rw [pow_succ (2 : ℕ)] at hp
    exact div_le_div_of_nonneg_right hp (by positivity : 0 ≤ (q^(2^k : ℕ))^2)
  have up (k : ℕ) : u k ≤ C := (div_le_iff₀ (by positivity : 0 < q^(2^k : ℕ))).mpr (h k)
  have m : u 0 ≤ ‖x‖^2 := by
    by_contra! bad
    obtain ⟨k,hk⟩ := pow_unbounded_of_one_lt (C/(u 0-‖x‖^2)) (by norm_num : (1:ℝ)<2)
    have r := amplify _ u (sq_nonneg _) (fun i => div_nonneg (dyadicPos pos x i)
      (by positivity)) step k
    rw [max_eq_left (sub_nonneg.mpr bad.le)] at r
    exact (r.trans (up k)).not_gt ((div_lt_iff₀ (sub_pos.mpr bad)).mp hk)
  simp only [u, pow_zero, pow_one] at m
  rw [mul_comm]
  exact (div_le_iff₀ hq).mp m

def good (T : E →L[ℝ] E) (q : ℝ) (x : E) : Prop :=
  ∃ C : ℝ, ∀ k : ℕ, ⟪(T^(2^k : ℕ)) x,x⟫ ≤ C*q^(2^k : ℕ)

theorem spanGood (pos : T.IsPositive) (s : Set E)
    (hs : ∀ x ∈ s, good T q x) (x : E) (hx : x ∈ Submodule.span ℝ s) :
    good T q x := by
  induction hx using Submodule.span_induction with
  | mem y hy => exact hs y hy
  | zero => exact ⟨0,fun _ => by simp⟩
  | add y z _ _ iy iz =>
    obtain ⟨C,hC⟩ := iy
    obtain ⟨D,hD⟩ := iz
    refine ⟨2*(C+D),fun k => ?_⟩
    have h := dyadicPos pos (y-z) k
    rw [map_sub,inner_sub_left,inner_sub_right,inner_sub_right] at h
    rw [map_add,inner_add_left,inner_add_right,inner_add_right]
    linarith only [h,hC k,hD k]
  | smul r y _ iy =>
    obtain ⟨C,hC⟩ := iy
    refine ⟨r^2*C,fun k => ?_⟩
    rw [map_smul,real_inner_smul_left,real_inner_smul_right,← mul_assoc,
      ← sq,mul_assoc (r^2)]
    exact mul_le_mul_of_nonneg_left (hC k) (sq_nonneg _)

theorem denseRate (pos : T.IsPositive) (hq : 0 < q) (s : Set E)
    (hs : ∀ x ∈ s, good T q x) (x : E) (hx : x ∈ closure (Submodule.span ℝ s : Set E)) :
    ⟪T x,x⟫ ≤ q * ‖x‖^2 := by
  apply extendBound T q _ _ x hx
  intro y hy
  obtain ⟨C,h⟩ := spanGood pos s hs y hy
  exact dyadic pos hq y h

variable {X : Type*} [MeasurableSpace X] {μ : Measure X}

theorem oscillation (f g : X → ℝ) (c b : ℝ)
    (hi : Integrable f μ) (hc : (∫ x, f x ∂μ) = 0)
    (hp : Integrable (fun x => g x * f x) μ)
    (osc : ∀ x, |g x-c| ≤ b) :
    (∫ x, g x * f x ∂μ) ≤ b * (∫ x, |f x| ∂μ) := by
  have p := integral_mono (hp.sub (hi.const_mul c)) (hi.abs.const_mul b)
    (fun x => show g x * f x - c * f x ≤ b * |f x| by
      rw [← sub_mul]
      exact (le_abs_self _).trans (by rw [abs_mul]; exact mul_le_mul_of_nonneg_right (osc x) (abs_nonneg _)))
  simp only [Pi.sub_apply] at p
  rw [integral_sub hp (hi.const_mul c),integral_const_mul,integral_const_mul,
    hc,mul_zero,sub_zero] at p
  exact p

theorem oscGood (x : E) (f : X → ℝ) (g : ℕ → X → ℝ) (c : ℕ → ℝ) (C : ℝ)
    (hi : Integrable f μ) (hc : (∫ y, f y ∂μ) = 0)
    (hp : ∀ k, Integrable (fun y => g k y * f y) μ)
    (osc : ∀ k y, |g k y-c k| ≤ C*q^(2^k : ℕ))
    (law : ∀ k : ℕ, ⟪(T^(2^k : ℕ)) x,x⟫ = ∫ y, g k y * f y ∂μ) :
    good T q x := by
  refine ⟨C * (∫ y, |f y| ∂μ),fun k => ?_⟩
  rw [law k]
  exact (oscillation f (g k) (c k) _ hi hc (hp k) (osc k)).trans_eq (by ring)

#print axioms dyadic
#print axioms spanGood
#print axioms denseRate
#print axioms oscillation
#print axioms oscGood
end Check1308
