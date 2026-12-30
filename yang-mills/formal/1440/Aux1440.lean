import Mode1428
set_option autoImplicit false
namespace Aux1440

theorem lag (t : ℝ) (ht : 0 ≤ t) (hu : t ≤ 1) (N n : ℕ) (hn : n ≤ N) :
    N * (t^N * (1-t^n)) ≤ n * (1-t^N) := by
  have hi (i : ℕ) : 1-t^i ≤ i*(1-t) := by
    induction i with
    | zero => simp
    | succ i ih =>
      rw [pow_succ, Nat.cast_succ]
      nlinarith [mul_nonneg (sub_nonneg.mpr (pow_le_one₀ ht hu (n:=i))) (sub_nonneg.mpr hu)]
  have lo (i : ℕ) : i*(t^i*(1-t)) ≤ 1-t^i := by
    induction i with
    | zero => simp
    | succ i ih =>
      rw [pow_succ, Nat.cast_succ]
      have h : 0 ≤ ((i:ℝ)+1)*t^i*(1-t)^2 := by positivity
      nlinarith only [h, ih]
  have h := mul_le_mul_of_nonneg_left (hi n) (show 0 ≤ (N:ℝ)*t^N by positivity)
  have g := mul_le_mul_of_nonneg_left (lo N) (Nat.cast_nonneg (α:=ℝ) n)
  nlinarith only [h,g]

theorem combine (x q p u c : ℝ) (x1 : x ≤ 1) (hq : x*(1-p) ≤ q)
    (hp : u * (x*p) ≤ c*(1-x)) (hu : 0 ≤ u) :
    u*(1-q) ≤ (u+c)*(1-x) := by
  nlinarith only [hp, mul_le_mul_of_nonneg_left hq hu]

#print axioms lag
#print axioms combine
end Aux1440
