import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
namespace YMSignProbe
-- The first sign is fixed to +1. The six entries are the off-diagonal
-- inner products in order 12,13,14,23,24,34.
def probe (a b c d e f x y z : ℝ) :=
  2*(a*x + b*y + c*z + d*x*y + e*x*z + f*y*z)
noncomputable def second (a b c d e f : ℝ) :=
  let p := probe a b c d e f
  (p 1 1 1 ^ 2 + p 1 1 (-1) ^ 2 + p 1 (-1) 1 ^ 2 + p 1 (-1) (-1) ^ 2 +
   p (-1) 1 1 ^ 2 + p (-1) 1 (-1) ^ 2 + p (-1) (-1) 1 ^ 2 + p (-1) (-1) (-1) ^ 2)/8
theorem identity (a b c d e f : ℝ) :
    second a b c d e f = 4*(a^2+b^2+c^2+d^2+e^2+f^2) := by
  unfold second probe
  ring
theorem floor (a b c d e f D : ℝ) (hd : 0 ≤ D)
    (h : 216 * second a b c d e f < D^2) :
    -D/6 < probe a b c d e f 1 1 1 := by
  rw [identity] at h
  unfold probe
  have hc : (a+b+c+d+e+f)^2 ≤ 6*(a^2+b^2+c^2+d^2+e^2+f^2) := by
    nlinarith [sq_nonneg (a-b),sq_nonneg (a-c),sq_nonneg (a-d),sq_nonneg (a-e),
      sq_nonneg (a-f),sq_nonneg (b-c),sq_nonneg (b-d),sq_nonneg (b-e),sq_nonneg (b-f),
      sq_nonneg (c-d),sq_nonneg (c-e),sq_nonneg (c-f),sq_nonneg (d-e),sq_nonneg (d-f),sq_nonneg (e-f)]
  by_contra! hn
  have he : D ≤ -12*(a+b+c+d+e+f) := by linarith
  nlinarith [mul_self_le_mul_self hd he]
theorem reject (c : ℝ) (hc : 0 < c) :
    (4*c)^2 < 216*second c c c c c c ∧ 0 < probe c c c c c c 1 1 1 := by
  rw [identity]
  unfold probe
  constructor <;> nlinarith
#print axioms identity
#print axioms floor
#print axioms reject
end YMSignProbe
namespace YMSignProbe
theorem residual (a b c d e f D r : ℝ) (hd : 0 ≤ D) (hr : 0 ≤ r)
    (h : 6 * second (min a 0) (min b 0) (min c 0) (min d 0) (min e 0) (min f 0) < (r*D)^2) :
    -(r*D) < probe a b c d e f 1 1 1 := by
  have hp := floor (min a 0) (min b 0) (min c 0) (min d 0) (min e 0) (min f 0)
    (6*(r*D)) (by exact mul_nonneg (by norm_num) (mul_nonneg hr hd)) (by nlinarith)
  unfold probe at *
  linarith [min_le_left a (0:ℝ), min_le_left b (0:ℝ), min_le_left c (0:ℝ),
    min_le_left d (0:ℝ), min_le_left e (0:ℝ), min_le_left f (0:ℝ)]
#print axioms residual
end YMSignProbe
