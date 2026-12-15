import Init

/-! Arithmetic of choice and mixed support. No complexity-class hypotheses. -/
namespace Margin

abbrev one (a b c : Bool) := a.toNat + b.toNat + c.toNat = 1

theorem and_gadget : ∀ x y z p q h : Bool,
    (one (!x) z p ∧ one (!y) z q ∧ one p q h) ↔
    z = (x && y) ∧ p = (x && !y) ∧ q = (!x && y) ∧ h = (x == y) := by
  decide +kernel

theorem safe_sign (c₀ c₁ : Nat) (live : 0 < c₀ + c₁) :
    (2*c₁ > c₀ → 0 < c₁) ∧ (2*c₁ ≤ c₀ → 0 < c₀) := by constructor <;> intro h <;> omega

/-- The four equally likely codes per Boolean assignment give a PP majority test. -/
theorem accept_count (c₀ c₁ dead : Nat) :
    2 * (c₀ + c₁ + dead) < c₀ + 4*c₁ + 2*dead ↔ c₀ < 2*c₁ := by constructor <;> intro h <;> omega

/-- A pair of distinct slots hits both ones only in the flat component. -/
theorem planted_pair : ∀ a b c : Bool,
    one a b c → 0 < (!a).toNat + (!b).toNat := by decide +kernel

/- In the amplification let K=2^k. Common multiplicities divide out, leaving
   counts K and 1+K^2*Y. Cross-multiplication avoids division and rounding. -/
theorem bias_threshold (K Y : Nat) :
    let C₀ := K
    let C₁ := 1 + K*K*Y
    (Y = 0 → K*C₁ < C₀+C₁) ∧ (0 < Y → K*C₀ < C₀+C₁) := by
  dsimp
  constructor
  · intro h
    subst Y
    simp
  · intro h
    have lower : K*K*1 ≤ K*K*Y := Nat.mul_le_mul_left (K*K) h
    rw [Nat.mul_one] at lower
    omega

/-- For estimate a/d, the upper error bound
    a/d - b/s ≤ 1/2 - 1/K implies a/d < 1/2 if b/s < 1/K.
    Here hgap and herr are already cleared of denominators. -/
theorem below_half (a d b s K : Nat) (dpos : 0 < d)
    (hgap : K*b < s)
    (herr : (2*a)*(K*s) + 2*d*s ≤ d*(K*s) + 2*d*(K*b)) :
    2*a < d := by
  have ht := Nat.mul_lt_mul_of_pos_left hgap (show 0 < 2*d by omega)
  apply Nat.lt_of_not_ge
  intro bad
  have h := Nat.mul_le_mul_right (K*s) bad
  omega

/-- The same comparison using the error on the complement. -/
theorem above_half (a d b s K : Nat) (dpos : 0 < d) (had : a ≤ d)
    (hgap : K*b < s)
    (herr : (2*(d-a))*(K*s) + 2*d*s ≤ d*(K*s) + 2*d*(K*b)) :
    d < 2*a := by
  have h := below_half (d-a) d b s K dpos hgap herr
  omega

end Margin
#print axioms Margin.and_gadget
#print axioms Margin.safe_sign
#print axioms Margin.accept_count
#print axioms Margin.planted_pair
#print axioms Margin.bias_threshold
#print axioms Margin.below_half
#print axioms Margin.above_half
