import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith

/-! Exact transfer using a weighted sum. A hidden affine set has indicator
given by a normalized sum of signed characters. Multiply it by the shifted
score. Each nonconstant term must still have mean zero on the samples. -/
namespace Transfer
variable {X Y I : Type} (U : Finset X) (S : Finset Y)
    (p : Y → X) (D : X → Prop) [DecidablePred D] (f : X → ℤ) (K : ℤ)
    (T : Finset I) (a : I → ℤ) (g : I → X → ℤ)

theorem transfer (hne : S.Nonempty)
    (ideal : 0 < ∑ x ∈ U, if D x then f x - K + 1 else 0)
    (rep : ∀ x, (if D x then f x - K + 1 else 0) = ∑ i ∈ T, a i * g i x)
    (preserve : ∀ i ∈ T,
        (U.card : ℤ) * (∑ y ∈ S, g i (p y)) = (S.card : ℤ) * (∑ x ∈ U, g i x)) :
    ∃ y ∈ S, D (p y) ∧ K ≤ f (p y) := by
  let h := fun x => if D x then f x - K + 1 else 0
  have eq : (U.card : ℤ) * (∑ y ∈ S, h (p y)) = (S.card : ℤ) * (∑ x ∈ U, h x) := by
    have eqU : (∑ x ∈ U, h x) = ∑ i ∈ T, a i * (∑ x ∈ U, g i x) := by
      simp only [h, rep, Finset.mul_sum]
      exact Finset.sum_comm
    have eqS : (∑ y ∈ S, h (p y)) = ∑ i ∈ T, a i * (∑ y ∈ S, g i (p y)) := by
      simp only [h, rep, Finset.mul_sum]
      exact Finset.sum_comm
    rw [eqS, eqU, Finset.mul_sum, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i hi
    rw [mul_left_comm, preserve i hi, mul_left_comm]
  have positive : (0 : ℤ) < (S.card : ℤ) * (∑ x ∈ U, h x) :=
    mul_pos (by have := Finset.card_pos.mpr hne; omega) ideal
  rw [← eq] at positive
  by_contra! bad
  have neg : ∑ y ∈ S, h (p y) ≤ 0 := by
    apply Finset.sum_nonpos
    intro y hy
    by_cases ok : D (p y)
    · have lt := bad y hy ok
      simp only [h, if_pos ok]
      omega
    · simp [h,ok]
  exact (not_lt_of_ge (mul_nonpos_of_nonneg_of_nonpos (Int.natCast_nonneg _) neg)) positive
#print axioms transfer
end Transfer
