import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic

namespace E1488

theorem odd_block (x y G t R : ℝ) (hg : 0 < G)
    (cov : 2*t^2 ≤ (x-y)*G) (cert : R*y*G ≤ 2*t^2) :
    (1+R)*y ≤ x := by
  apply le_of_mul_le_mul_right _ hg
  nlinarith only [cov, cert]

theorem shifted_upper (x y G t : ℝ) (cov : 2*t^2 ≤ (x-y)*G)
    (hy : 0 ≤ y) (hg : 0 ≤ G) : 2*t^2 ≤ x*G := by
  nlinarith only [cov, mul_nonneg hy hg]

theorem endpoint_lower (p q B G : ℝ) (hp : 0 ≤ p) (hq : 2*q ≤ p)
    (hb : 0 ≤ B) (hg : G ≤ 2*B) :
    p^2 * G ≤ 8*B*(p-q)^2 := by
  have h : p^2 ≤ 4*(p-q)^2 := by nlinarith
  nlinarith only [mul_le_mul_of_nonneg_left hg (sq_nonneg p),
    mul_le_mul_of_nonneg_left h hb]

theorem tail (Q y x m k : ℝ) (hq : 0 ≤ Q)
    (h : Q*y ≤ x) (hl : m*k ≤ y) : Q*(m*k) ≤ x :=
  le_trans (mul_le_mul_of_nonneg_left hl hq) h

#print axioms odd_block
#print axioms shifted_upper
#print axioms endpoint_lower
#print axioms tail
end E1488
