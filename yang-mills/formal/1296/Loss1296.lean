import Refine1284
set_option autoImplicit false
noncomputable section
open MeasureTheory YangMills WyattYM.Scale WyattColor.Erasure
open scoped RealInnerProductSpace
namespace Loss1296
variable {E H : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [NormedAddCommGroup H]

theorem drift (v y : E) (p : ⟪v,y⟫ = ‖y‖^2) :
    ‖v-y‖^2 = ‖v‖^2 - ‖y‖^2 := by
  rw [norm_sub_sq_real,p]
  ring

omit [InnerProductSpace ℝ E] in
theorem oneTest (v y : E) (T : E → H) (lip : ‖T v - T y‖ ≤ ‖v-y‖)
    {s : ℝ} (hs : 0 < s) :
    s*‖T v‖^2 ≤ s*(s+1)*‖T y‖^2 + (s+1)*‖v-y‖^2 := by
  have h : ‖T v‖ ≤ ‖T y‖ + ‖v-y‖ := by
    linarith only [norm_sub_norm_le (T v) (T y),lip]
  have t := pow_le_pow_left₀ (norm_nonneg _) h 2
  linarith only [mul_le_mul_of_nonneg_left t hs.le, sq_nonneg (s*‖T y‖-‖v-y‖)]

theorem accumulate (b w z : ℕ → ℝ) (n : ℕ) {s R : ℝ}
    (step : ∀ i < n, s*b i ≤ s*(s+1)*(z i-z (i+1)) + w i*R) :
    s*(∑ i ∈ Finset.range n, b i) ≤ s*(s+1)*(z 0-z n) + (∑ i ∈ Finset.range n, w i)*R := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ, Finset.sum_range_succ]
    linarith only [step n (by omega),ih (fun i h => step i (by omega))]

theorem frame (v : E) (y : ℕ → E) (T : ℕ → E → H) (w : ℕ → ℝ)
    (n : ℕ) {s α : ℝ} (hs : 0 < s) (start : y 0 = v)
    (pair : ∀ i < n, ⟪v,y i⟫ = ‖y i‖^2)
    (lip : ∀ i < n, ‖T i v - T i (y i)‖ ≤ ‖v-y i‖)
    (hw : ∀ i < n, 0 ≤ w i)
    (budget : ∑ i ∈ Finset.range n, w i ≤ s^2)
    (localLoss : ∀ i < n, w i * ‖T i (y i)‖^2 ≤ ‖y i‖^2 - ‖y (i+1)‖^2)
    (lower : α*‖v‖^2 ≤ ∑ i ∈ Finset.range n, w i * ‖T i v‖^2) :
    α*‖v‖^2 ≤ (1+s)^2 * (‖v‖^2 - ‖y n‖^2) := by
  have dec : ∀ i, i ≤ n → ‖y n‖^2 ≤ ‖y i‖^2 := by
    intro i hi
    induction hi using Nat.decreasingInduction with
    | self => exact le_rfl
    | of_succ i hi ih =>
      linarith only [ih,localLoss i hi,mul_nonneg (hw i hi) (sq_nonneg ‖T i (y i)‖)]
  have dn := dec 0 (Nat.zero_le _)
  rw [start] at dn
  let R := (s+1)*(‖v‖^2 - ‖y n‖^2)
  have hr : 0 ≤ R := mul_nonneg (by positivity) (sub_nonneg.mpr dn)
  have step (i : ℕ) (hi : i < n) :
      s*(w i * ‖T i v‖^2) ≤ s*(s+1)*(‖y i‖^2-‖y (i+1)‖^2) + w i * R := by
    have h := oneTest v (y i) (T i) (lip i hi) hs
    rw [drift v _ (pair i hi)] at h
    unfold R
    linarith only [mul_le_mul_of_nonneg_left h (hw i hi),
      mul_le_mul_of_nonneg_left (localLoss i hi) (show 0 ≤ s*(s+1) by positivity),
      mul_le_mul_of_nonneg_left (dec i hi.le) (show 0 ≤ w i*(s+1) from
        mul_nonneg (hw i hi) (by positivity))]
  have a := accumulate (fun i => w i * ‖T i v‖^2) w (fun i => ‖y i‖^2) n step
  rw [start] at a
  have b := mul_le_mul_of_nonneg_right budget hr
  unfold R at a b
  apply le_of_mul_le_mul_left _ hs
  linarith only [a,b,mul_le_mul_of_nonneg_left lower hs.le]
#print axioms drift
#print axioms oneTest
#print axioms accumulate
#print axioms frame
end Loss1296
