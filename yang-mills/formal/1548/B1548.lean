import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic
namespace B1548

theorem localCharge (r c a b x top : ℝ) (hr : 0 ≤ r) (hc : 0 ≤ c)
    (h : x ≤ c*(r*a*b)) (hj : a*b ≤ top) : x ≤ c*r*top := by
  calc
    x ≤ c*(r*a*b) := h
    _ = c*r*(a*b) := by ac_rfl
    _ ≤ c*r*top := mul_le_mul_of_nonneg_left hj (mul_nonneg hc hr)

theorem budget (n : ℕ) (cost actual : ℕ → ℝ) (top : ℝ)
    (h : ∀ i < n, actual i ≤ cost i * top) :
    Nat.rec (motive := fun _ => ℝ) 0 (fun i s => s + actual i) n ≤
    Nat.rec (motive := fun _ => ℝ) 0 (fun i s => s + cost i) n * top := by
  induction n with
  | zero => exact (zero_mul top).symm.le
  | succ n ih =>
    change _ + actual n ≤ (_ + cost n) * top
    rw [add_mul]
    exact add_le_add (ih fun i hi => h i (Nat.lt_succ_of_lt hi)) (h n (Nat.lt_succ_self n))

theorem pivot (b t e z : ℝ) (h : z ≤ b*e) (ht : b < t)
    (rest : ℝ) (hr : 0 ≤ rest) :
    z - t*e - (t-b)*rest ≤ (b-t)*e := by
  nlinarith [mul_nonneg (sub_nonneg.mpr ht.le) hr]
#print axioms localCharge
#print axioms budget
#print axioms pivot
end B1548
