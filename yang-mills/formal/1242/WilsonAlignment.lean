import Std

namespace WilsonAlignment

/-- The five-vector alignment deficit in one rational coordinate.
    Summing the identity over coordinates gives the squared-norm identity. -/
theorem alignmentDeficit (a b c d e : Rat) :
    5*(a^2+b^2+c^2+d^2+e^2) - (a+b+c+d+e)^2 =
      (a-b)^2+(a-c)^2+(a-d)^2+(a-e)^2+
      (b-c)^2+(b-d)^2+(b-e)^2+(c-d)^2+(c-e)^2+(d-e)^2 := by
  grind

/-- Squared omitted sums exceed four times the off-diagonal dot sum
    (ordered pairs). This is the scalar coordinate of the §1064 gain. -/
theorem omittedGain (a b c d e : Rat) :
    4*((a+b+c+d+e)^2-(a^2+b^2+c^2+d^2+e^2)) ≤
    (b+c+d+e)^2+(a+c+d+e)^2+(a+b+d+e)^2+
    (a+b+c+e)^2+(a+b+c+d)^2 := by
  have sq (x : Rat) : 0 ≤ x^2 := by
    cases Rat.nonneg_total x with
    | inl h => exact Rat.pow_nonneg h
    | inr h =>
      rw [show x^2 = (-x)^2 by grind]
      exact Rat.pow_nonneg h
  rw [Rat.le_iff_sub_nonneg]
  rw [show (b+c+d+e)^2+(a+c+d+e)^2+(a+b+d+e)^2+
    (a+b+c+e)^2+(a+b+c+d)^2 - 4*((a+b+c+d+e)^2-(a^2+b^2+c^2+d^2+e^2)) =
    5*(a^2+b^2+c^2+d^2+e^2) - (a+b+c+d+e)^2 by grind,
    alignmentDeficit]
  repeat' first | apply Rat.add_nonneg | apply sq

#print axioms alignmentDeficit
#print axioms omittedGain
end WilsonAlignment
