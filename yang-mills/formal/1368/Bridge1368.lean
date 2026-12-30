import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic
namespace Bridge1368
theorem cap (s t x d : ℝ) (hs : 0 < s)
    (h : t^2 ≤ s^2 + 2*s*x + d^2) :
    2*s*(t-(s+x)) ≤ d^2 := by
  nlinarith [sq_nonneg (t-s)]
theorem half (s t x b : ℝ) (hb : 0 < b) (hs : 4*b ≤ s)
    (h : t^2 ≤ s^2 + 2*s*x + (2*b)^2) :
    t-(s+x) ≤ b/2 := by
  have p := cap s t x (2*b) (by linarith) h
  by_contra! z
  nlinarith
theorem mix (m v w : ℝ) (hm : 0 ≤ m) (hu : m ≤ 1)
    (hv : 0 ≤ v) (hw : m*w ≤ 2*v) : m*(v+w) ≤ 3*v := by
  nlinarith
#print axioms cap
#print axioms half
#print axioms mix
end Bridge1368
