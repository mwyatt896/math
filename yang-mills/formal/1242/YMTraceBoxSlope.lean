import YMTraceBox

/-! Comparison for arbitrary later times at fixed spatial dimensions. -/
noncomputable section
namespace YMTraceBox.Spectrum
open YMBoxPilot
variable (s : Spectrum)

theorem tailLater {n m : ℕ} (hn : 0 < n) (hm : n ≤ m) : s.tail m ≤ s.tail n := by
  have h := s.ratioSum (hn.trans_le hm)
  refine h.tsum_le_tsum (fun i => ?_) (s.ratioSum hn)
  exact pow_le_pow_of_le_one (s.ratioPos i) (s.ratioMax i) hm

theorem laterSquare {n m : ℕ} (hn : 0 < n) (hm : n*2 ≤ m) (small : s.cost n ≤ 1/4) :
    s.cost m ≤ 4*(s.cost n)^2 := by
  rw [s.costEq] at small
  rw [s.costEq, s.costEq]
  have smalltail := s.tailLater (show 0 < n*2 by omega) hm
  have square := (s.tailBound hn).2
  have low := control (s.tailPos _) (s.tailBound hn).1
  have p := s.tailPos n
  have bound := (div_le_iff₀ (by positivity : 0 < 1+s.tail n)).mp low
  have h : s.tail n ≤ (4/3) * traceDefect (s.tail n) (s.tail (n*2)) := by
    nlinarith [mul_le_mul_of_nonneg_right small p]
  have hx := s.tailPos m
  have hlog := Real.log_le_sub_one_of_pos (by positivity : 0 < 1+s.tail m)
  have hpos := Real.log_nonneg (show 1 ≤ 1+s.tail (m*2) by linarith [s.tailPos (m*2)])
  have upper : traceDefect (s.tail m) (s.tail (m*2)) ≤ 2*s.tail m := by
    unfold traceDefect; linarith
  nlinarith [pow_le_pow_left₀ p h 2, sq_nonneg (traceDefect (s.tail n) (s.tail (n*2)))]

theorem laterSlope {n m : ℕ} (hn : 0 < n) (hm : n ≤ m) :
    (m:ℝ)/n * (Real.log (s.trace n) - s.cost n) ≤ Real.log (s.trace m) ∧
    Real.log (s.trace m) ≤ (m:ℝ)/n * Real.log (s.trace n) := by
  have pn := s.tailPos n
  have pm := s.tailPos m
  have pl := Real.log_nonneg (show 1 ≤ 1+s.tail m by linarith)
  have first := Real.log_le_log (show 0 < 1+s.tail m by positivity)
    (show 1 + s.tail m ≤ 1 + s.tail n by linarith [s.tailLater hn hm])
  have second := Real.log_le_log (show 0 < 1+s.tail (n*2) by linarith [s.tailPos (n*2)])
    (show 1 + s.tail (n*2) ≤ 1 + s.tail n by linarith [(s.tailBound hn).1])
  have hn' : 0 < (n:ℝ) := by positivity
  have h1 : 1 ≤ (m:ℝ)/n := (one_le_div hn').mpr (by exact_mod_cast hm)
  have h0 : 0 ≤ (m:ℝ)/n := by positivity
  have constEq : (m:ℝ)/n * ((n:ℝ) * Real.log s.top) = (m:ℝ) * Real.log s.top := by field_simp
  rw [s.logTrace n, s.logTrace m, s.costEq, traceDefect]
  constructor
  · linarith only [constEq, pl, mul_le_mul_of_nonneg_left second h0]
  · have h2 := mul_le_mul_of_nonneg_right h1 (pl.trans first)
    linarith only [constEq, first, h2]

#print axioms tailLater
#print axioms laterSquare
#print axioms laterSlope
end YMTraceBox.Spectrum
