import YMBoxWilson

noncomputable section
namespace YMTraceBox.Law
open YMBoxPilot
variable (L : Law)

/-- A bounded physical seed length suffices for the same rate at every mesh.
The number of steps may be rounded up to the next integer. -/
theorem physicalStep {n s k : ℕ} (hn : L.m ≤ n) (big : 13 ≤ n)
    (small : delta (L.box n) ≤ 1/1120) (side : 8*n ≤ s)
    {a R h : ℝ} (ha : 0 < a) (hh : 0 < h)
    (size : (n:ℝ)*a ≤ R) (time : h ≤ (k:ℝ)*a) (i : ℕ) :
    let q := Real.exp (-(Real.log 2 * h) / (16*R))
    0 < q ∧ q < 1 ∧ (L.S s s s).ratio i ^ k ≤ q ∧
    -Real.log q / h = Real.log 2 / (16*R) := by
  have hl := Real.log_pos (by norm_num : (1:ℝ) < 2)
  have hn' : 0 < (n:ℝ) := by positivity
  have hr : 0 < R := lt_of_lt_of_le (by positivity) size
  have aux : h * n ≤ k * R := calc
    _ ≤ (k:ℝ)*a*n := mul_le_mul_of_nonneg_right time hn'.le
    _ = (k:ℝ)*(n*a) := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_left size (by positivity)
  refine ⟨Real.exp_pos _, Real.exp_lt_one_iff.mpr (div_neg_of_neg_of_pos (by
    exact neg_lt_zero.mpr (by positivity)) (by positivity)), ?_, ?_⟩
  · apply le_trans (pow_le_pow_left₀ ((L.S s s s).ratioPos i) (L.everyGap hn big small side i) k)
    rw [← Real.exp_nat_mul, Real.exp_le_exp, ← mul_div_assoc]
    apply (div_le_div_iff₀ (by positivity) (by positivity)).mpr
    linarith only [mul_le_mul_of_nonneg_left aux hl.le]
  · rw [Real.log_exp]
    field_simp

/-- Use exact doublings to reach the minimum length for the
arbitrary-period argument, starting with a very small box. -/
theorem bootstrap {β c : ℝ} (link : L.matchesWilson β c) {n : ℕ} [NeZero n]
    (hn : L.m ≤ n) (h2 : 1 < n) (hβ : 0 ≤ β)
    (hs : 32040960 * (n:ℝ)^4 * β^3 ≤ 1) (k : ℕ) :
    delta (L.box (n*2^k)) ≤ 1/1120 := by
  have init : delta (L.box n) ≤ 1/1120 := by
    rw [L.bulkCancel link hn]
    exact YMSeed.Wilson.smallSeed n h2 β hβ hs
  have a := L.deltaBound hn init k
  have b : (1/2:ℝ)^(2^k : ℕ) ≤ (1/2:ℝ)^1 :=
    pow_le_pow_of_le_one (by norm_num) (by norm_num) (by exact Nat.one_le_iff_ne_zero.mpr (by positivity))
  rw [pow_one] at b
  linarith only [a,b]

theorem fourToAll {β c : ℝ} (link : L.matchesWilson β c) (hn : L.m ≤ 4)
    (hβ : 0 ≤ β) (small : β ≤ 1/2017) (s : ℕ) (hs : 128 ≤ s) (i : ℕ) :
    (L.S s s s).ratio i ≤ Real.exp (-Real.log 2 / 256) := by
  have hh : 32040960 * ((4:ℕ):ℝ)^4 * β^3 ≤ 1 := by
    apply le_trans (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hβ small 3) (by positivity))
    norm_num
  have init : delta (L.box 16) ≤ 1/1120 := L.bootstrap link hn (by decide) hβ hh 2
  convert L.everyGap (show L.m ≤ 16 by omega) (by decide) init hs i using 1
  norm_num

#print axioms physicalStep
#print axioms bootstrap
#print axioms fourToAll
end YMTraceBox.Law
