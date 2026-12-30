import Lean
/- The identification here is conditional on the marked integral lattice,
   enclosure and geometric norm recorded in the accompanying note. -/
namespace H50Mark
open Lean.Grind

theorem no_factor_three (k : Int)
    (lo : 26*k^2 < 1158) (hi : 1158 < 27*k^2) : False := by
  by_cases h : k ≤ -7
  · have eq : (-k-7)*(-k-7) = k^2+14*k+49 := by grind
    have : k^2+14*k+49 ≥ 0 := by rw [←eq]; exact Int.mul_nonneg (by omega) (by omega)
    grind
  by_cases h' : k ≥ 7
  · have eq : (k-7)*(k-7) = k^2-14*k+49 := by grind
    have : k^2-14*k+49 ≥ 0 := by rw [←eq]; exact Int.mul_nonneg (by omega) (by omega)
    grind
  have eq : (k+6)*(6-k) = 36-k^2 := by grind
  have : 36-k^2 ≥ 0 := by rw [←eq]; exact Int.mul_nonneg (by omega) (by omega)
  grind

theorem twenty (k : Int) (hk : 0 ≤ k)
    (lo : 26*k^2 < 10422) (hi : 10422 < 27*k^2) : k = 20 := by
  by_cases h : k ≤ 19
  · have eq : (19-k)*(19+k) = 361-k^2 := by grind
    have : 361-k^2 ≥ 0 := by rw [←eq]; exact Int.mul_nonneg (by omega) (by omega)
    grind
  by_cases h' : k ≥ 21
  · have eq : (k-21)*(k-21) = k^2-42*k+441 := by grind
    have : k^2-42*k+441 ≥ 0 := by rw [←eq]; exact Int.mul_nonneg (by omega) (by omega)
    grind
  omega

theorem identify (k x a : Int) (hk : 0 ≤ k)
    (lo : 26*k^2 < 10422) (hi : 10422 < 27*k^2)
    (m : -1 < 20*x-k*a) (p : 20*x-k*a < 1) : x = a := by
  rw [twenty k hk lo hi] at m p
  omega

theorem primitive (d a b c : Int)
    (ha : 31=d*a) (hb : -36=d*b) (hc : 6=d*c) :
    ∃ m : Int, 1 = d*m := by
  exact ⟨a+b+c,by grind⟩

end H50Mark
#print axioms H50Mark.no_factor_three
#print axioms H50Mark.twenty
#print axioms H50Mark.identify
#print axioms H50Mark.primitive
