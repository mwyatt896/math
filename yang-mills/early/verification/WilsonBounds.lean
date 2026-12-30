import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Real.Basic

/-! Algebraic and finite-dimensional parts only. The Wilson kernel estimates,
probabilistic coupling, and operator limits are separate analytical arguments. -/
namespace WyattWilson

-- If the ratio I_(j+1)/I_j is at the proposed barrier,
-- its differential equation gives a negative derivative after clearing denominators.
theorem barrier (x b : ℝ) (hb : 0 < b) :
    (x+b)^2 - x^2 - 2*b*(x+b) < 0 := by
  nlinarith [mul_pos hb hb]

-- Telescoping the dimension-squared tail using
-- P(d,q) = d²(1-q)² + 2 d q (1-q) + q(1+q).
def polyTail (d q : ℝ) : ℝ := d^2 * (1-q)^2 + 2*d*q*(1-q) + q*(1+q)
theorem tailStep (d q : ℝ) :
    polyTail d q - q * polyTail (d+1) q = d^2*(1-q)^3 := by
  unfold polyTail
  ring

theorem finiteTail (N : ℕ) :
    (∑ i ∈ Finset.range N, ((i:ℝ)+1)^2*(1/20:ℝ)^i) * (1-1/20:ℝ)^3 =
    polyTail 1 (1/20) - (1/20:ℝ)^N * polyTail ((N:ℝ)+1) (1/20) := by
  induction N with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ, add_mul, ih, pow_succ, Nat.cast_succ]
    unfold polyTail
    ring

theorem tailConstant : (1 + 1/20:ℝ) / (1 - 1/20)^3 - 1 < 1/4 := by
  norm_num

-- If the kernel error is at most 1/4, n beta_s <= 1/100,
-- and the block coefficient is bounded as in the note, its weighted
-- time row sum is strictly less than 2/3.
theorem rowBound (b err t : ℝ) (hb : b ≤ 1/100)
    (he : err ≤ 1/4) (ht : t ≤ err + 4*b) :
    t < 3/10 ∧ 36*b/(1-(3/2)*t) < 2/3 := by
  have hp : 0 < 1 - 3/2*t := by linarith
  constructor
  · linarith
  · apply (div_lt_iff₀ hp).mpr
    linarith

-- A finite-step comparison principle for random whole-column resampling.
-- D is the time-weighted interior oscillation, B the initial-slice oscillation.
theorem scanInvariant (D B : ℕ → ℝ) (m : ℝ)
    (hin : ∀ j, D (j+1) ≤ (1-m/3)*D j)
    (hbd : ∀ j, B (j+1) ≤ B j + (3*m/2)*D j)
    (j : ℕ) : B j + (9/2)*D j ≤ B 0 + (9/2)*D 0 := by
  induction j with
  | zero => exact le_rfl
  | succ i ih => linarith [hin i, hbd i]

-- Finite scalar transfer test that removes time-independent phase mixtures.
def defect (r x : ℝ) : ℝ := x^2 - (1+r)*x + r
theorem spectralSign (r x : ℝ) (hx : x ≤ 1) :
    0 ≤ defect r x ↔ x ≤ r ∨ x = 1 := by
  have hid : defect r x = (1-x)*(r-x) := by unfold defect; ring
  rw [hid]
  constructor
  · intro h
    by_cases hh : x = 1
    · exact Or.inr hh
    · left
      by_contra hg
      have h1 : 0 < 1-x := sub_pos.mpr (lt_of_le_of_ne hx hh)
      have h2 : r-x < 0 := by linarith
      exact (not_lt_of_ge h) (mul_neg_of_pos_of_neg h1 h2)
  · rintro (h | h)
    · exact mul_nonneg (by linarith) (by linarith)
    · simp [h]

theorem finiteSpectralCriterion {ι : Type} (s : Finset ι) (r : ℝ)
    (x : ι → ℝ) (hx : ∀ i ∈ s, x i ≤ 1) :
    (∀ w : ι → ℝ, 0 ≤ ∑ i ∈ s, (w i)^2 * defect r (x i)) ↔
    ∀ i ∈ s, x i ≤ r ∨ x i = 1 := by
  classical
  constructor
  · intro h i hi
    apply (spectralSign r (x i) (hx i hi)).mp
    have hp := h (fun j => if i = j then 1 else 0)
    rw [Finset.sum_eq_single_of_mem i hi] at hp
    · simpa using hp
    · intro j _ hne
      simp [Ne.symm hne]
  · intro h w
    exact Finset.sum_nonneg (fun i hi =>
      mul_nonneg (sq_nonneg _) ((spectralSign r (x i) (hx i hi)).mpr (h i hi)))

#print axioms barrier
#print axioms finiteTail
#print axioms tailConstant
#print axioms rowBound
#print axioms scanInvariant
#print axioms finiteSpectralCriterion
end WyattWilson

namespace WyattWilson

-- Control the finite sums without taking a series limit in Lean.
theorem finiteTailBound (N : ℕ) :
    (∑ i ∈ Finset.range N, ((i:ℝ)+1)^2*(1/20:ℝ)^i) < 5/4 := by
  have hpos : 0 < (1-1/20:ℝ)^3 := by norm_num
  have ht : 0 ≤ (1/20:ℝ)^N * polyTail ((N:ℝ)+1) (1/20) := by
    have hN : 0 ≤ (N:ℝ) := Nat.cast_nonneg _
    unfold polyTail
    apply mul_nonneg (pow_nonneg (by norm_num) _)
    exact add_nonneg (add_nonneg (mul_nonneg (sq_nonneg _) (sq_nonneg _))
      (mul_nonneg (mul_nonneg (mul_nonneg (by norm_num) (by linarith)) (by norm_num)) (by norm_num))) (by norm_num)
  apply lt_of_mul_lt_mul_right _ hpos.le
  rw [finiteTail]
  have h : polyTail 1 (1/20) < 5/4 * (1-1/20:ℝ)^3 := by unfold polyTail; norm_num
  linarith

#print axioms finiteTailBound
end WyattWilson

namespace WyattWilson
-- Conditional second moment inequalities, after integration by parts on S^3.
theorem momentLower (b a r : ℝ) (hb : 0 ≤ b) (hid : r = b*a)
    (hc : 1-4*a ≤ b*a) : b/(b+4) ≤ r := by
  subst r
  apply (div_le_iff₀ (by linarith : 0 < b+4)).mpr
  nlinarith [mul_le_mul_of_nonneg_left hc hb]

theorem rowObstruction (b r : ℝ) (hb : 4/11 < b) (hr : b/(b+4) ≤ r) :
    1 < 12*r := by
  have hp : 0 < b+4 := by linarith
  have hl : (1:ℝ)/12 < b/(b+4) := by
    apply (lt_div_iff₀ hp).mpr
    linarith
  linarith

-- In the independent-chain exterior use ±b insertions, at each of 12 neighbors.
-- With u = 1-rho_t, 12 r_s (2-u)/u > 1 is precisely this condition.
theorem rowFailure (r u : ℝ) (hu : 0 < u) :
    1 < 12*r*((2-u)/u) ↔ u < 12*r*(2-u) := by
  rw [← mul_div_assoc, lt_div_iff₀ hu, one_mul]

#print axioms momentLower
#print axioms rowObstruction
#print axioms rowFailure
end WyattWilson
