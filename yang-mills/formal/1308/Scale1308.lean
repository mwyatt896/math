import Blocks1296
import Physical1284
set_option autoImplicit false
namespace Scale1308

/-- One-sided error survives the passage from raw correlations to their drops
without any loss in its coefficient. -/
theorem drops {a y b z e : ℝ} (ha : a ≤ 1) (hy : 0 ≤ y) (hb : 0 ≤ b)
    (hz : 0 ≤ z) (he : 0 ≤ e) (gram : b^2 ≤ y*z) (step : b ≤ a*y + e) :
    b-z ≤ a*(y-b)+e := by
  rcases hy.eq_or_lt with eq|pos
  · have h : b = 0 := by nlinarith
    rw [← eq,h]
    linarith
  apply le_of_mul_le_mul_left _ pos
  rcases le_total b y with h|h
  · linarith only [gram,mul_le_mul_of_nonneg_right step (sub_nonneg.mpr h),mul_nonneg he hb]
  · have h₁ : a*y ≤ b := (mul_le_of_le_one_left hy ha).trans h
    linarith only [gram,mul_nonneg (sub_nonneg.mpr h₁) (sub_nonneg.mpr h),mul_nonneg hy he]

/-- Each block may be controlled by arbitrarily many auxiliary round trips.
Only the per-trip exponent survives, even with a block-dependent prefactor. -/
theorem chain (x r C : ℕ → ℝ) (n : ℕ) (hx : ∀ i ≤ n, 0 ≤ x i)
    (bound : ∀ i < n, ∀ k : ℕ, x (i+1)^k ≤ C i * (Real.exp (-r i) * x i)^k)
    (nulls : ∀ i < n, x i = 0 → x (i+1) = 0) :
    x n ≤ Real.exp (-(∑ i ∈ Finset.range n, r i)) * x 0 := by
  induction n with
  | zero => simp
  | succ n ih =>
    have step : x (n+1) ≤ Real.exp (-r n) * x n := by
      rcases (hx n (by omega)).eq_or_lt with h|h
      · rw [nulls n (by omega) h.symm, ← h, mul_zero]
      exact Blocks1296.singular (mul_pos (Real.exp_pos _) h) (bound n (by omega))
    rw [Finset.sum_range_succ, neg_add, Real.exp_add, mul_comm _ (Real.exp (-r n)), mul_assoc]
    exact step.trans (mul_le_mul_of_nonneg_left
      (ih (fun i h => hx i (by omega)) (fun i h => bound i (by omega))
        (fun i h => nulls i (by omega))) (Real.exp_pos _).le)

theorem join {a η R O f y b z near far e : ℝ}
    (ha : a ≤ 1) (cost : Real.exp (-η) ≤ a)
    (hy : 0 ≤ y) (hb : 0 ≤ b) (hz : 0 ≤ z) (he : 0 ≤ e)
    (gram : b^2 ≤ y*z) (pair : f^2 ≤ near*y)
    (n : near ≤ Real.exp (-η)*f) (d : far ≤ Real.exp (-R)*O)
    (split : b ≤ f+far) (tail : Real.exp (-R)*O ≤ e) :
    b-z ≤ a*(y-b)+e := by
  have h := Uniform1284.overlap hy (Real.exp_pos _).le pair n
  exact drops ha hy hb hz he gram (split.trans (add_le_add
    (h.trans (mul_le_mul_of_nonneg_right cost hy)) (d.trans tail)))

#print axioms drops
#print axioms chain
#print axioms join

open YangMills MeasureTheory WyattYM.Scale WyattColor.Erasure WyattYM.Selection
open scoped RealInnerProductSpace

theorem mixed {g : GaugeGroup} (A : WyattYM.Selection g) (N j : ℕ)
    {W V : A.Links1262 N j} {O P R : Field A N j}
    (old : A.Reflected1284 N j V O R)
    (later : A.Reflected1284 N j W P R)
    (off : ⟪O - A.predict1262 N j W O,R⟫ = 0) :
    ‖A.predict1262 N j V O‖^2 =
      ⟪A.predict1262 N j W O,A.predict1262 N j W P⟫ := by
  have hm : AEStronglyMeasurable[record g W] (A.predict1262 N j W O) (law A N j) :=
    aestronglyMeasurable_condExpL2 (𝕜:=ℝ) (ambient (g:=g) W) O
  rw [inner_sub_left,sub_eq_zero] at off
  rw [← A.wall1284 N j old,off,later.fix _ hm,A.predictionPairing N j W P _ hm]

theorem rawGram {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    {b : ℝ} {u v : E} (hm : b = ⟪u,v⟫) : b^2 ≤ ‖u‖^2 * ‖v‖^2 := by
  rw [hm,← sq_abs,← mul_pow]
  exact pow_le_pow_left₀ (abs_nonneg _) (abs_real_inner_le_norm u v) 2

#print axioms mixed
#print axioms rawGram
end Scale1308
