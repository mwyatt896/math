import Std
open Lean.Grind
namespace WilsonAbsorb
variable {R : Type} [Field R] [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [OrderedRing R]

theorem ratio (k : R) (hk : 0 ≤ k) : (1+k)*(k/(1+k)) = k := by grind

theorem factor (k : R) (hk : 0 ≤ k) : 0 ≤ k/(1+k) ∧ k/(1+k) < 1 := by
  have e := ratio k hk
  have p : 0 < 1+k := by grind
  constructor
  · by_cases h : 0 < -(k/(1+k))
    · have := OrderedRing.mul_pos p h
      grind
    grind
  · by_cases h : 0 ≤ k/(1+k)-1
    · have := OrderedRing.mul_nonneg (show 0 ≤ 1+k by grind) h
      grind
    grind

theorem absorb (A B k : R) (hk : 0 ≤ k) (h : A ≤ k*(B-A)) :
    A ≤ k/(1+k)*B := by
  have e : (1+k)*(k/(1+k)*B) = k*B := by
    rw [← Semiring.mul_assoc, ratio k hk]
  by_cases t : 0 < A-k/(1+k)*B
  · have := OrderedRing.mul_pos (show 0 < 1+k by grind) t
    grind
  grind

theorem sharp (k q : R) (hk : 0 ≤ k)
    (bound : ∀ A B : R, 0 ≤ A → 0 ≤ B → A ≤ k*(B-A) → A ≤ q*B) :
    k/(1+k) ≤ q := by
  have e := ratio k hk
  have := bound (k/(1+k)) 1 (factor k hk).1 (by grind) (by grind)
  grind

theorem iterate (E : Nat → R) (k : R) (hk : 0 ≤ k)
    (step : ∀ n, E (n+1) ≤ k*(E n-E (n+1))) (n : Nat) :
    E n ≤ (k/(1+k))^n * E 0 := by
  induction n with
  | zero => grind
  | succ n ih =>
    have hs := absorb _ _ k hk (step n)
    have hm := OrderedRing.mul_le_mul_of_nonneg_left ih (factor k hk).1
    rw [Semiring.pow_succ]
    grind

#print axioms ratio
#print axioms factor
#print axioms absorb
#print axioms sharp
#print axioms iterate
end WilsonAbsorb
