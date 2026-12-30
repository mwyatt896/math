import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.Tactic.Linarith
open MeasureTheory Set
namespace Audit1416
theorem odds (p q L : ℝ) (hL : 1 ≤ L) (hp : p ≤ 1) (hq : 0 ≤ q)
    (hc : p * (1-q) ≤ L^2 * q * (1-p)) :
    (L+1)*(p-q) ≤ L-1 := by
  have h : (1+p-q)^2 ≤ (L*(1-p+q))^2 := by
    nlinarith only [hc, mul_nonneg (show 0 ≤ L^2-1 by nlinarith)
      (sq_nonneg (p+q-1))]
  have hz : 0 ≤ L*(1-p+q) := mul_nonneg (by linarith) (by linarith)
  have hj : 1+p-q ≤ L*(1-p+q) := by nlinarith
  linarith

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
theorem rectangle (p q : Ω → ℝ) (L : ℝ) (ip : Integrable p μ) (iq : Integrable q μ)
    (hc : ∀ x y, p x * q y ≤ L^2 * q x * p y) (s t : Set Ω) :
    (∫ x in s, p x ∂μ) * (∫ y in t, q y ∂μ) ≤
      L^2 * (∫ x in s, q x ∂μ) * (∫ y in t, p y ∂μ) := by
  rw [← integral_mul_const, ← integral_const_mul (L^2), ← integral_mul_const]
  apply integral_mono (ip.integrableOn.mul_const _) ((iq.integrableOn.const_mul _).mul_const _)
  intro x
  change p x * (∫ y in t, q y ∂μ) ≤ L^2 * q x * (∫ y in t, p y ∂μ)
  rw [← integral_const_mul, ← integral_const_mul]
  exact integral_mono (iq.integrableOn.const_mul _) (ip.integrableOn.const_mul _) (hc x)

theorem event (p q : Ω → ℝ) (L : ℝ) (hL : 1 ≤ L)
    (ip : Integrable p μ) (iq : Integrable q μ)
    (np : ∀ x, 0 ≤ p x) (nq : ∀ x, 0 ≤ q x)
    (mp : (∫ x, p x ∂μ) = 1) (mq : (∫ x, q x ∂μ) = 1)
    (hc : ∀ x y, p x * q y ≤ L^2 * q x * p y)
    (s : Set Ω) (hs : MeasurableSet s) :
    (L+1)*((∫ x in s, p x ∂μ) - (∫ x in s, q x ∂μ)) ≤ L-1 := by
  have ap := integral_add_compl hs ip
  have aq := integral_add_compl hs iq
  rw [mp] at ap
  rw [mq] at aq
  have nn : 0 ≤ ∫ x in sᶜ, p x ∂μ := integral_nonneg np
  apply odds _ _ _ hL (by linarith) (integral_nonneg nq)
  rw [show 1 - (∫ x in s, q x ∂μ) = ∫ x in sᶜ, q x ∂μ by linarith,
      show 1 - (∫ x in s, p x ∂μ) = ∫ x in sᶜ, p x ∂μ by linarith]
  exact rectangle p q L ip iq hc s sᶜ
#print axioms odds
#print axioms rectangle
#print axioms event
end Audit1416
