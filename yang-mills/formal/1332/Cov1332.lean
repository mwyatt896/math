import Cov1320
set_option autoImplicit false
namespace Cov1332

/-- One pair of conditionally independent SU(2) links, after reducing
the mixed term to a four-column coefficient matrix. -/
theorem shortPair (r b loss : ℝ) (M : Fin 4 → ℝ)
    (survive : ∀ i, b^2 ≤ M i)
    (bound : r^2 * (∑ i, M i) ≤ loss) :
    4*r^2*b^2 ≤ loss := by
  have h := Finset.sum_le_sum (s:=Finset.univ) (fun i _ => survive i)
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul,
    Nat.cast_ofNat] at h
  linarith only [bound, mul_le_mul_of_nonneg_left h (sq_nonneg r)]

/-- Each color records several disjoint short pairs at once. -/
theorem colors {ι : Type} (I : Finset ι) (x : ι → ℝ)
    {r loss total : ℝ} (each : ∀ i ∈ I, 4*r^2*x i ≤ loss)
    (mass : ∑ i ∈ I, x i = total) (card : I.card ≤ 104) (hl : 0 ≤ loss) :
    r^2 * total ≤ 26 * loss := by
  have h := Finset.sum_le_sum each
  rw [← Finset.mul_sum, mass, Finset.sum_const, nsmul_eq_mul] at h
  have c : (I.card : ℝ) ≤ 104 := by exact_mod_cast card
  linarith only [h, mul_le_mul_of_nonneg_right c hl]

theorem bandRate {r total loss norm χ : ℝ} (hp : 0 < χ)
    (lower : r^2 * total ≤ 26 * loss)
    (upper : norm ≤ χ * total) :
    r^2 * norm ≤ 26 * χ * loss := by
  linarith only [mul_le_mul_of_nonneg_left lower hp.le,
    mul_le_mul_of_nonneg_left upper (sq_nonneg r)]

theorem interlace {a b d c : ℝ} (ha : a ≤ c) (hb : b ≤ c)
    (p : d^2 ≤ a*b) (hna : 0 ≤ a) (_hnb : 0 ≤ b) :
    (a+b+2*d)/2 ≤ 2*c := by
  nlinarith [sq_nonneg (a-b),sq_nonneg (a+b+2*d)]
#print axioms shortPair
#print axioms colors
#print axioms bandRate
#print axioms interlace
end Cov1332
