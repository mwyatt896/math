import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic
namespace Recur1452

theorem twoCuts (D F b k h u v c : ℝ)
    (hu : 0 ≤ u) (hv : 0 ≤ v)
    (lift : F + b*u ≤ D) (split : k*v ≤ F)
    (cb : c ≤ b) (ck : c ≤ k) (he : h = u + v) : c*h ≤ D := by
  rw [he]
  nlinarith

theorem lagMass (t p c : ℝ) (n : ℕ) (ht : 0 ≤ t) (hb : t ≤ 1)
    (loss : c * (t*p) ≤ 1-t) :
    (n : ℝ) * c * (t^n*p) ≤ 1-t^n := by
  induction n with
  | zero => simp
  | succ n ih =>
    have h1 := mul_le_mul_of_nonneg_left ih ht
    have h2 := mul_le_mul_of_nonneg_left loss (pow_nonneg ht n)
    have h3 := pow_le_one₀ ht hb (n:=n)
    have h4 := mul_nonneg (sub_nonneg.mpr hb) (sub_nonneg.mpr h3)
    rw [pow_succ, Nat.cast_succ]
    nlinarith only [h1,h2,h4]

theorem terminal (x q p b z r : ℝ) (hz : 0 < z)
    (mass : z*(x*p) ≤ 1-x) (later : x*r ≤ b*(1-x))
    (ret : x*(1-p-r) ≤ q) : z*(1-q) ≤ (z+1+z*b)*(1-x) := by
  nlinarith only [mass, mul_le_mul_of_nonneg_left later hz.le,
    mul_le_mul_of_nonneg_left ret hz.le]

#print axioms twoCuts
#print axioms lagMass
#print axioms terminal
end Recur1452
