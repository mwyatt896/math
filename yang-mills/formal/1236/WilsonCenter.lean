import Std
namespace WilsonCenter
open Lean.Grind
variable {V : Type} (T S P : V → V)

theorem preserves (equiv : ∀ x, S (T x) = T (S x)) (x : V) (hx : S x = x) :
    S (T x) = T x := by rw [equiv, hx]

theorem noLeak (equiv : ∀ x, S (T x) = T (S x))
    (inv : ∀ x, S (P x) = P x) (fix : ∀ x, S x = x → P x = x) (x : V) :
    P (T (P x)) = T (P x) := by
  exact fix _ (preserves T S equiv _ (inv x))

theorem iterEquiv (equiv : ∀ x, S (T x) = T (S x))
    (u : Nat → V → V) (base : ∀ x, u 0 x = x)
    (step : ∀ n x, u (n+1) x = T (u n x)) (n : Nat) (x : V) :
    S (u n x) = u n (S x) := by
  induction n with
  | zero => rw [base, base]
  | succ n ih => rw [step, step, equiv, ih]

variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [OrderedRing R]

theorem oddPair (a b r c : R) (hr : 0 ≤ r) (hc : c*(r+1)=r-1)
    (ab : a ≤ r*b) :
    a-b ≤ c*(a+b) := by
  have h : 0 < r+1 := by grind
  have eq : (c*(a+b) - (a-b))*(r+1) = 2*(r*b-a) := by
    have aux : c*(r+1)*(a+b)=(r-1)*(a+b) := by rw [hc]
    grind
  by_cases bad : c*(a+b) < a-b
  · have pos := OrderedRing.mul_pos (show 0 < (a-b)-c*(a+b) by grind) h
    grind
  · grind

#print axioms preserves
#print axioms noLeak
#print axioms iterEquiv
#print axioms oddPair
end WilsonCenter

namespace WilsonCenter
open Lean.Grind
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [OrderedRing R]
theorem sheets (xs : List R) (c : R) (bounds : ∀ x ∈ xs, 0 ≤ x ∧ x ≤ c) :
    0 ≤ xs.prod ∧ xs.prod ≤ c^xs.length := by
  induction xs with
  | nil => simp <;> grind
  | cons x xs ih =>
    have hx := bounds x (by simp)
    have h := ih (by intro y hy; exact bounds y (by simp [hy]))
    have h1 := OrderedRing.mul_le_mul_of_nonneg_left h.2 hx.1
    have hh : 0 ≤ c^xs.length := by grind
    have h2 := OrderedRing.mul_le_mul_of_nonneg_left hx.2 hh
    have h3 := OrderedRing.mul_nonneg hx.1 h.1
    rw [List.prod_cons, List.length_cons, Semiring.pow_succ]
    grind
#print axioms sheets
end WilsonCenter
