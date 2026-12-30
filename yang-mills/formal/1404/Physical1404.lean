import Physical1380
set_option autoImplicit false
open MeasureTheory Filter
namespace Physical1404

theorem shifted {X : Type*} [MeasurableSpace X] (ν : Measure X) [IsFiniteMeasure ν]
    (u : X → ℝ) (s : Set X) (hm : MeasurableSet s) (p n : ℕ) (r q : ℝ)
    (hq : 0 ≤ q) (hr : q ≤ r) (hu : ∀ x, 0 ≤ u x) (hs : ∀ x ∈ s, r ≤ u x)
    (hi : ∀ k : ℕ, Integrable (fun x => u x ^ k) ν) :
    ν.real s * ((r-q)*r^(p+n)) ≤ (∫ x, u x ^(p+n+1) ∂ν) -
      q*(∫ x, u x ^ (p+n) ∂ν) + q^(n+1)*(∫ x, u x ^ p ∂ν) := by
  let f := fun x => u x^(p+n+1) - q*u x^(p+n) + q^(n+1)*u x^p
  have hf : Integrable f ν :=
    ((hi (p+n+1)).sub ((hi (p+n)).const_mul q)).add ((hi p).const_mul _)
  have hp : ∀ x, 0 ≤ f x := by
    intro x
    have h := mul_nonneg (pow_nonneg (hu x) p) (Physical1380.localize (u x) q n (hu x) hq)
    unfold f
    rw [Nat.add_assoc, pow_add, pow_add (u x) p n]
    linarith
  calc
    _ = ∫ _ in s, (r-q)*r^(p+n) ∂ν := by rw [setIntegral_const, smul_eq_mul]
    _ ≤ ∫ x in s, f x ∂ν := by
      apply setIntegral_mono_on (integrable_const _) hf.integrableOn hm
      intro x hx
      have h := mul_le_mul (sub_le_sub (hs x hx) (le_refl q))
        (pow_le_pow_left₀ (hq.trans hr) (hs x hx) (p+n)) (pow_nonneg (hq.trans hr) _)
        (sub_nonneg.mpr (hr.trans (hs x hx)))
      unfold f
      rw [pow_succ (u x) (p+n)]
      linarith [mul_nonneg (pow_nonneg hq (n+1)) (pow_nonneg (hu x) p)]
    _ ≤ ∫ x, f x ∂ν := setIntegral_le_integral hf (Eventually.of_forall hp)
    _ = _ := by
      unfold f
      have hsub : Integrable (fun x => u x^(p+n+1) - q*u x^(p+n)) ν := ((hi (p+n+1)).sub ((hi (p+n)).const_mul q))
      rw [integral_add hsub ((hi p).const_mul (q^(n+1))),
        integral_sub (hi (p+n+1)) ((hi (p+n)).const_mul q), integral_const_mul,
        integral_const_mul]
#print axioms shifted
end Physical1404
