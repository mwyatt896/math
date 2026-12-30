import Physical1368
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
set_option autoImplicit false
open MeasureTheory Filter
open scoped Topology
namespace Physical1380
theorem localize (u q : ℝ) (n : ℕ)
    (hu : 0 ≤ u) (hq : 0 ≤ q) :
    0 ≤ u^(n+1) - q*u^n + q^(n+1) := by
  rw [pow_succ, pow_succ]
  rcases le_total u q with h|h
  · have hp := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hu h n) hq
    nlinarith [mul_nonneg (pow_nonneg hu n) hu]
  · nlinarith [mul_le_mul_of_nonneg_left h (pow_nonneg hu n),
      mul_nonneg (pow_nonneg hq n) hq]

theorem certificate {X : Type*} [MeasurableSpace X] (ν : Measure X) [IsFiniteMeasure ν]
    (u : X → ℝ) (s : Set X) (hm : MeasurableSet s) (n : ℕ) (r q : ℝ)
    (hq : 0 ≤ q) (hr : q ≤ r) (hu : ∀ x, 0 ≤ u x) (hs : ∀ x ∈ s, r ≤ u x)
    (hi : ∀ k : ℕ, Integrable (fun x => u x ^ k) ν) :
    ν.real s * ((r-q)*r^n) ≤ (∫ x, u x ^(n+1) ∂ν) - q*(∫ x, u x ^ n ∂ν) +
      ν.real Set.univ * q^(n+1) := by
  let f := fun x => u x^(n+1) - q*u x^n + q^(n+1)
  have hf : Integrable f ν :=
    ((hi (n+1)).sub ((hi n).const_mul q)).add (integrable_const _)
  calc
    _ = ∫ _ in s, (r-q)*r^n ∂ν := by rw [setIntegral_const, smul_eq_mul]
    _ ≤ ∫ x in s, f x ∂ν := by
      apply setIntegral_mono_on (integrable_const _) hf.integrableOn hm
      intro x hx
      have h := mul_le_mul (sub_le_sub (hs x hx) (le_refl q))
        (pow_le_pow_left₀ (hq.trans hr) (hs x hx) n) (pow_nonneg (hq.trans hr) n)
        (sub_nonneg.mpr (hr.trans (hs x hx)))
      unfold f
      rw [pow_succ]
      nlinarith [pow_nonneg hq (n+1)]
    _ ≤ ∫ x, f x ∂ν := setIntegral_le_integral hf
      (Eventually.of_forall fun x => localize (u x) q n (hu x) hq)
    _ = _ := by
      unfold f
      have hsub : Integrable (fun x => u x^(n+1) - q*u x^n) ν := ((hi (n+1)).sub ((hi n).const_mul q))
      rw [integral_add hsub (integrable_const _),
        integral_sub (hi (n+1)) ((hi n).const_mul q), integral_const_mul,
        integral_const, smul_eq_mul]
#print axioms localize
#print axioms certificate
end Physical1380
