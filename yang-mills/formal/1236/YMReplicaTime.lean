import YMTriangularEndpoint

open scoped RealInnerProductSpace
open Finset YMTriangular
noncomputable section
namespace YMReplicaTime

def side (m i j : ℕ) : ℝ := if j + m ≤ i then 1 else 0

theorem row (N m i : ℕ) (hi : i < N) :
    ∑ j ∈ range N, side m i j = ((i + 1 - m : ℕ) : ℝ) := by
  have h : (range N).filter (fun j => j + m ≤ i) = range (i + 1 - m) := by
    ext j
    simp only [mem_filter, mem_range]
    omega
  unfold side
  rw [← Finset.sum_filter, h]
  simp

theorem stairs (N m : ℕ) :
    ∑ i ∈ range N, ((i + 1 - m : ℕ) : ℝ) =
      ((N-m:ℕ):ℝ)*(((N-m:ℕ):ℝ)+1)/2 := by
  induction N with
  | zero => simp
  | succ N ih =>
    rw [sum_range_succ, ih]
    by_cases e : m ≤ N
    · rw [show N+1-m = N-m+1 by omega]
      push_cast
      ring
    · rw [show N+1-m = 0 by omega, show N-m = 0 by omega]
      norm_num

theorem farCount (N m : ℕ) :
    ∑ i ∈ range N, ∑ j ∈ range N, (side m i j + side m j i) =
      ((N-m:ℕ):ℝ)*(((N-m:ℕ):ℝ)+1) := by
  have one : (∑ i ∈ range N, ∑ j ∈ range N, side m i j) =
      ((N-m:ℕ):ℝ)*(((N-m:ℕ):ℝ)+1)/2 := by
    rw [← stairs]
    exact sum_congr rfl (fun i hi => row N m i (mem_range.mp hi))
  simp_rw [sum_add_distrib]
  rw [sum_comm (f := fun i j => side m j i), one]
  ring

theorem fraction (N k : ℕ) (h : 4*k ≤ N) :
    (N:ℝ)^2 / 4 ≤ (∑ i ∈ range N, ∑ j ∈ range N, (side (2*k) i j + side (2*k) j i)) := by
  rw [farCount]
  have hw : (N:ℝ) ≤ 2 * ((N-2*k : ℕ) : ℝ) := by exact_mod_cast (show N ≤ 2 * (N-2*k) by omega)
  have hp := pow_le_pow_left₀ (Nat.cast_nonneg N : (0:ℝ) ≤ N) hw 2
  nlinarith [show (0:ℝ) ≤ ((N-2*k : ℕ) : ℝ) from Nat.cast_nonneg _]

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  {T : E →L[ℝ] E}

theorem lagShift (hT : T.IsPositive) (z : E) (k r : ℕ) :
    ⟪(T ^ (r+2*k)) z, z⟫ = ⟪(T^r) ((T^k) z), (T^k) z⟫ := by
  induction k generalizing z with
  | zero => simp
  | succ k ih =>
    rw [show r + 2*(k+1) = 1 + (r + 2*k) + 1 by omega, pow_succ, pow_add, pow_one,
      mul_apply_eq_comp, mul_apply_eq_comp, hT.inner_left_eq_inner_right, pow_succ, mul_apply_eq_comp]
    exact ih (z := T z)

theorem splitBound (hT : T.IsPositive) (hU : ‖T‖ ≤ 1) (z : E)
    {k : ℕ} (hk : 1 ≤ k) (i j : ℕ) :
    ⟪(T ^ Nat.dist i j) z, z⟫ ≤
      ‖z‖^2 - (side (2*k) i j + side (2*k) j i) * (‖z‖^2 - ‖(T^k) z‖^2) := by
  have hl (y : E) (r : ℕ) : ⟪(T^r) y,y⟫ ≤ ‖y‖^2 := by
    simpa [sq] using (le_trans (le_abs_self _) (lagBound hU y y r))
  have far (h : 2*k ≤ Nat.dist i j) : ⟪(T ^ Nat.dist i j) z, z⟫ ≤ ‖(T^k) z‖^2 := by
    obtain ⟨r,hr⟩ : ∃ r, Nat.dist i j = r + 2*k := ⟨Nat.dist i j - 2*k, by omega⟩
    rw [hr, lagShift hT]
    exact hl _ _
  unfold side
  by_cases e : j + 2*k ≤ i
  · rw [if_pos e, if_neg (by omega : ¬ i + 2*k ≤ j)]
    have hm := far (by unfold Nat.dist; omega)
    linarith
  · rw [if_neg e]
    by_cases d : i + 2*k ≤ j
    · rw [if_pos d]
      have hm := far (by unfold Nat.dist; omega)
      linarith
    · rw [if_neg d]
      simpa using hl z (Nat.dist i j)

theorem covarianceBound (hT : T.IsPositive) (hU : ‖T‖ ≤ 1) (z : E)
    {N k : ℕ} (hk : 1 ≤ k) (hN : 4*k ≤ N) :
    covariance T N z ≤ (N:ℝ)^2 * (‖z‖^2 - (‖z‖^2 - ‖(T^k) z‖^2) / 4) := by
  have nonneg : 0 ≤ ‖z‖^2 - ‖(T^k) z‖^2 := by
    have ha := lagBound hU z z (0+2*k)
    rw [lagShift hT, pow_zero, one_apply_eq_self, real_inner_self_eq_norm_sq,
      abs_of_nonneg (sq_nonneg _), one_pow, one_mul, ← sq] at ha
    exact sub_nonneg.mpr ha
  unfold covariance
  refine le_trans (sum_le_sum (s := range N) (fun i _ => sum_le_sum (s := range N)
    (fun j _ => splitBound hT hU z hk i j))) ?_
  simp_rw [sum_sub_distrib, ← sum_mul]
  simp only [sum_const, card_range, nsmul_eq_mul]
  linarith only [mul_le_mul_of_nonneg_right (fraction N k hN) nonneg]

#print axioms row
#print axioms stairs
#print axioms farCount
#print axioms fraction
#print axioms lagShift
#print axioms splitBound
#print axioms covarianceBound
end YMReplicaTime
