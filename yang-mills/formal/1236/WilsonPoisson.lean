import Std
open Lean.Grind
namespace WilsonPoisson
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [OrderedRing R]

/-- Scalar step of §1107. V is the variance, E the observable's energy,
    and X the squared slice gradient norm of the Poisson solution. -/
theorem poisson (V E X k : R) (hV : 0 ≤ V) (hE : 0 ≤ E) (hk : 0 ≤ k)
    (cauchy : V^2 ≤ E*X) (coercive : k*X ≤ V) : k*V ≤ E := by
  by_cases hz : V = 0
  · subst V
    grind
  have hp : 0 < V := by grind
  have h1 := OrderedRing.mul_nonneg hk (show 0 ≤ E*X - V^2 by grind)
  have h2 := OrderedRing.mul_nonneg hE (show 0 ≤ V - k*X by grind)
  by_cases hn : k*V ≤ E
  · exact hn
  have h3 := OrderedRing.mul_pos hp (show 0 < k*V - E by grind)
  grind

theorem endpoint (V E X c : R) (hV : 0 ≤ V) (hE : 0 ≤ E) (hc : 0 ≤ c)
    (cauchy : V^2 ≤ E*X) (coercive : c*X ≤ V) : c*V ≤ E :=
  poisson V E X c hV hE hc cauchy coercive

theorem interior (V E X c r : R) (hV : 0 ≤ V) (hE : 0 ≤ E) (hc : 0 ≤ c)
    (hr : r^2 ≤ 1) (cauchy : V^2 ≤ E*X)
    (coercive : c*(1-r^2)*X ≤ V) : c*(1-r^2)*V ≤ E :=
  poisson V E X _ hV hE (OrderedRing.mul_nonneg hc (by grind)) cauchy coercive

#print axioms poisson
#print axioms endpoint
#print axioms interior
end WilsonPoisson
