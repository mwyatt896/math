import Std

/-! A rational two-by-two test with a missing point in its projection. -/
namespace HiddenCone

def psd (a b c : Rat) : Prop :=
  ∀ u v : Rat, 0 ≤ a*u*u + 2*b*u*v + c*v*v

private theorem sq (a : Rat) : 0 ≤ a*a := by
  rcases (Rat.le_total : 0 ≤ a ∨ a ≤ 0) with h | h
  · exact Rat.mul_nonneg h h
  · have hh : 0 ≤ -a := by grind
    have := Rat.mul_nonneg hh hh
    grind

/-- A rank-one matrix supplies the lift when a is positive. -/
theorem lift_positive (a b : Rat) (ha : 0 < a) : psd a b (a⁻¹*b*b) := by
  intro u v
  have h := Rat.mul_inv_cancel a (by grind)
  have id : a * (a*u*u + 2*b*u*v + a⁻¹*b*b*v*v) = (a*u+b*v)*(a*u+b*v) := by
    grind
  apply Rat.le_of_mul_le_mul_left _ ha
  rw [Rat.mul_zero, id]
  exact sq _

/-- Eliminate the hidden lower-right entry exactly. -/
theorem projection (a b : Rat) :
    (∃ c : Rat, psd a b c) ↔ 0 < a ∨ (a = 0 ∧ b = 0) := by
  constructor
  · rintro ⟨c, h⟩
    have ha := h 1 0
    by_cases pos : 0 < a
    · exact Or.inl pos
    · have az : a = 0 := by grind
      have test := h (-(c+1)) (2*b)
      have hh := sq b
      rw [az, show (0 : Rat) * (-(c+1)) * (-(c+1)) + 2*b*(-(c+1))*(2*b)
            + c*(2*b)*(2*b) = -4*(b*b) by grind] at test
      have z : b*b = 0 := by grind
      exact Or.inr ⟨az, (Rat.mul_eq_zero.mp z).elim id id⟩
  · rintro (pos | ⟨rfl, rfl⟩)
    · exact ⟨_, lift_positive a b pos⟩
    · exact ⟨0, by intro u v; grind⟩

/-- For b = 1, a trace cap forces a ≥ 1/T. The vector (T, −1)
tests exactly the desired supporting inequality. -/
theorem cap_bound (a c T : Rat) (hT : 1 < T) (h : psd a 1 c)
    (cap : a + c ≤ T + T⁻¹) : T⁻¹ ≤ a := by
  have hInv := Rat.mul_inv_cancel T (by grind)
  have test := h T (-1)
  have gt := Rat.mul_lt_mul_of_pos_left hT (show 0 < T by grind)
  apply Rat.le_of_mul_le_mul_left (c := T*T - 1) _ (by grind)
  rw [show (T*T-1)*T⁻¹ = T-T⁻¹ by grind, show (T*T-1)*a = a*T*T-a by grind]
  rw [show a*T*T+2*1*T*(-1)+c*(-1)*(-1) = a*T*T-2*T+c by grind] at test
  grind

theorem cap_attained (T : Rat) (hT : 1 < T) :
    psd T⁻¹ 1 T ∧ T⁻¹ + T ≤ T + T⁻¹ := by
  have h := lift_positive T⁻¹ 1 (Rat.inv_pos.mpr (by grind))
  rw [Rat.inv_inv, Rat.mul_one, Rat.mul_one] at h
  exact ⟨h, by grind⟩

/-- Exact lower bound forced by a chain of squaring blocks. -/
def gap (n : Nat) : Rat := (1 / 2 : Rat) ^ (2^n : Nat)

private theorem next_gap (n : Nat) : gap (n+1) = gap n * gap n := by
  have addpow (x : Rat) (k l : Nat) : x^(k+l) = x^k * x^l := by
    induction l with
    | zero => rw [Nat.add_zero, Rat.pow_zero, Rat.mul_one]
    | succ l ih => rw [Nat.add_succ, Rat.pow_succ, ih, Rat.pow_succ x l, Rat.mul_assoc]
  unfold gap
  rw [Nat.pow_succ, Nat.mul_two, addpow]

theorem chain (t : Nat → Rat) (n : Nat) (start : t 0 = 1 / 2)
    (blocks : ∀ i, i < n → psd 1 (t i) (t (i+1))) :
    0 < gap n ∧ gap n ≤ t n := by
  induction n with
  | zero =>
    rw [start]
    unfold gap
    rw [Nat.pow_zero, Rat.pow_succ, Rat.pow_zero, Rat.one_mul]
    exact ⟨by grind, Rat.le_refl⟩
  | succ n ih =>
    obtain ⟨hp, hb⟩ := ih (fun i hi => blocks i (by omega))
    have test := blocks n (by omega) (-(t n)) 1
    have force : t n * t n ≤ t (n+1) := by grind
    have h1 := Rat.mul_le_mul_of_nonneg_left hb (Rat.le_of_lt hp)
    have h2 := Rat.mul_le_mul_of_nonneg_right hb (Rat.le_trans (Rat.le_of_lt hp) hb)
    rw [next_gap]
    exact ⟨Rat.mul_pos hp hp, Rat.le_trans h1 (Rat.le_trans h2 force)⟩

/-- Equality in the chain is realizable simultaneously in all blocks. -/
theorem chain_sharp : gap 0 = 1 / 2 ∧ ∀ i, psd 1 (gap i) (gap (i+1)) := by
  constructor
  · unfold gap
    rw [Nat.pow_zero, Rat.pow_succ, Rat.pow_zero, Rat.one_mul]
  · intro i u v
    rw [next_gap]
    rw [show 1*u*u + 2*gap i*u*v + gap i*gap i*v*v =
      (u + gap i*v)*(u + gap i*v) by grind]
    exact sq _

end HiddenCone
