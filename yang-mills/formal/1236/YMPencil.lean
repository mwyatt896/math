import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
namespace YMPencil
noncomputable section

def form (a b c x y : ℝ) := a*x^2 + 2*b*x*y + c*y^2

theorem psd (a b c x y : ℝ) (ha : 0 ≤ a) (hc : 0 ≤ c)
    (det : b^2 ≤ a*c) : 0 ≤ form a b c x y := by
  rcases ha.eq_or_lt with h | h
  · have hb : b = 0 := by nlinarith
    rw [← h, hb]
    simpa [form] using mul_nonneg hc (sq_nonneg y)
  · apply le_of_mul_le_mul_left _ h
    have id : a * form a b c x y = (a*x+b*y)^2 + (a*c-b^2)*y^2 := by
      unfold form
      ring
    rw [mul_zero, id]
    exact add_nonneg (sq_nonneg _) (mul_nonneg (sub_nonneg.mpr det) (sq_nonneg _))

/-- Dynamic lower bound for every linear combination of two loop tests.
    No inversion of the Gram matrix is needed. -/
theorem compare (D11 D12 D22 G11 G12 G22 lam x y : ℝ)
    (h1 : lam*G11 ≤ D11) (h2 : lam*G22 ≤ D22)
    (det : (D12-lam*G12)^2 ≤ (D11-lam*G11)*(D22-lam*G22)) :
    lam * form G11 G12 G22 x y ≤ form D11 D12 D22 x y := by
  have hp := psd _ _ _ x y (sub_nonneg.mpr h1) (sub_nonneg.mpr h2) det
  unfold form at *
  linarith

#print axioms psd
#print axioms compare
end
end YMPencil
