import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
namespace Recur1392

theorem drop (x b r e : ℝ) (hx : 0 ≤ x) (h : x ≤ b+r*e) :
    x^2 ≤ 2*b^2 + 2*r^2*e^2 := by
  nlinarith [sq_nonneg (b-r*e)]

theorem weighted (p e c r : ℕ → ℝ) (hp : ∀ j, 0 ≤ p j)
    (hp' : ∀ j, p j ≤ 1) (hc : ∀ j, 0 ≤ c j)
    (recp : ∀ j, p (j+1) = p j * (1-2*r j))
    (step : ∀ j, (1-2*r j)*e (j+1) ≤ e j + 2*c j)
    (n : ℕ) :
    p n * e n ≤ p 0 * e 0 + 2*∑ j ∈ Finset.range n, c j := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [recp, Finset.sum_range_succ]
    linarith [mul_le_mul_of_nonneg_left (step n) (hp n),
      mul_le_mul_of_nonneg_right (hp' n) (hc n)]

theorem absorb (e e₀ d g b : ℝ) (he : 0 ≤ e)
    (step : e ≤ e₀ + 2*b + 2*g*e)
    (hg : 12*g ≤ 1) (hb : b ≤ 9*d) : 5*e ≤ 6*e₀ + 108*d := by
  nlinarith [mul_le_mul_of_nonneg_right hg he]

#print axioms drop
#print axioms weighted
#print axioms absorb
end Recur1392

namespace Recur1392
variable {V : Type} [AddCommGroup V]

theorem preserved (P Q : V →+ V) (x : V)
    (comm : ∀ z, P (Q z) = Q (P z)) (hx : P x = x) :
    P (x - Q x) = x - Q x := by
  rw [map_sub, comm, hx]

theorem orthogonal (pair : V → V → ℝ) (P Q : V →+ V)
    (diff : ∀ x y z, pair (x-y) z = pair x z - pair y z)
    (adj : ∀ x y, pair (P x) y = pair x (P y))
    (comm : ∀ z, P (Q z) = Q (P z))
    (x y : V) (hy : P y = y) :
    pair (x-P x) (y-Q y) = 0 := by
  rw [diff, adj, preserved P Q y comm hy, sub_self]
#print axioms preserved
#print axioms orthogonal
end Recur1392
