import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic
namespace Loss1440
theorem leakage (s r t v w : ℝ) (dev : s ≤ v+w)
    (hr : 0 ≤ r) (ht : 0 ≤ t) (hs : 0 ≤ s)
    (hv : v^2 ≤ r^2*s) (hw : w^2 ≤ t^2*s)
    (a : ℝ) (ha : 0 ≤ a) (e : s = a^2) :
    a ≤ r + t := by
  have b : v ≤ r*a := by nlinarith [mul_nonneg hr ha, congrArg (fun x => r^2*x) e]
  have c : w ≤ t*a := by nlinarith [mul_nonneg ht ha, congrArg (fun x => t^2*x) e]
  by_contra! h
  nlinarith [mul_pos (show 0 < a by linarith) (sub_pos.mpr h)]
theorem margin (s r x : ℝ) (hs : 0 ≤ s) (hr : 0 ≤ r) (hx : 0 ≤ x)
    (h : s ≤ r + x*s) (p : x ≤ 1) : (1-x)^2*s^2 ≤ r^2 := by
  have a : (1-x)*s ≤ r := by nlinarith
  have b : 0 ≤ (1-x)*s := mul_nonneg (by linarith) hs
  nlinarith [mul_self_le_mul_self b a]
theorem endgame (c p x q : ℝ) (hc : c ≤ 1)
    (defect : x*(1-c+c*p) ≤ 1-c) (core : x*(1-p) ≤ q) (pc : 0 ≤ c) :
    c*(1-q) ≤ 1-x := by nlinarith [mul_le_mul_of_nonneg_left core pc]
#print axioms leakage
#print axioms margin
#print axioms endgame
end Loss1440
