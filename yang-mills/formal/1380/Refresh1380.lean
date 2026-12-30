import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
namespace Refresh1380

theorem radial (k x2 dx dx2 : ℝ) (hk : 0 ≤ k)
    (h : 3*dx = 1-x2-k*dx2) (hu : 1/4 ≤ x2) (hd : 0 ≤ dx2) :
    dx ≤ 1/4 := by nlinarith

theorem tvBound (v n d : ℝ) (hn : 0 ≤ n)
    (hv : 4*v ≤ n^2) (hd : d^2 ≤ v) :
    2*d ≤ n := by nlinarith [sq_nonneg (2*d-n)]

theorem influence (b p : ℝ) (hb : 0 ≤ b)
    (n : ℝ) (hn : n ≤ 18*p) :
    (b/2)*n ≤ (9*b)*p := by nlinarith

theorem update (b p p' : ℝ)
    (h : p' ≤ (11/12)*p + (1/12)*(9*b)*p) :
    p' ≤ (1-(1-9*b)/12)*p := by linarith

theorem gap (b v D e : ℝ)
    (lower : (1-9*b)/12*v ≤ e) (upper : 12*e ≤ 9*D) :
    (1-9*b)*v ≤ 9*D := by linarith

#print axioms radial
#print axioms tvBound
#print axioms influence
#print axioms update
#print axioms gap
end Refresh1380
