import YMTraceBoxLaw

/-! From a single four-dimensional seed to a uniform full-spectrum ratio bound
across larger spatial cubes. All boxes use one fixed rectangular law. -/
noncomputable section
namespace YMTraceBox.Law
open YMBoxPilot
variable (L : Law)

theorem cubeCost {t : ℕ} (ht : L.m ≤ t) :
    8 * (L.S t t t).cost t ≤ delta (L.box t) := by
  have same : defect (L.box t) 0 = (L.S t t t).cost t := L.pair ht ht ht ht
  have h := (L.step ht).previous
  rw [telescoping, same]
  linarith only [h 1 (by decide), h 2 (by decide), h 3 (by decide)]

theorem cubeTail {t : ℕ} (ht : L.m ≤ t) (small : delta (L.box t) ≤ 2) :
    4 * (L.S t t t).tail t ≤ delta (L.box t) := by
  have h := L.cubeCost ht
  have b := ((L.S t t t).costSquare (L.mpos.trans_le ht) (by linarith)).1
  linarith

theorem scaledSide {n : ℕ} (hn : L.m ≤ n) (j : ℕ) : L.m ≤ n*2^j := by
  exact hn.trans (Nat.le_mul_of_pos_right _ (by positivity))

theorem deltaBound {n : ℕ} (hn : L.m ≤ n) (small : delta (L.box n) ≤ 1/1120) (k : ℕ) :
    560 * delta (L.box (n*2^k)) ≤ (1/2:ℝ)^(2^k : ℕ) := by
  refine propagate (fun i => L.box (n*2^i)) (fun i => L.side (n*2^i)) ?_ ?_ k
  · intro j
    rw [pow_succ, ← mul_assoc]
    exact L.step (L.scaledSide hn j)
  · simpa using small

theorem traceTailBound {n : ℕ} (hn : L.m ≤ n) (small : delta (L.box n) ≤ 1/1120) (k : ℕ) :
    2240 * (L.S (n*2^k) (n*2^k) (n*2^k)).tail (n*2^k) ≤ (1/2:ℝ)^(2^k : ℕ) := by
  have h := L.deltaBound hn small k
  have hp : (1/2:ℝ)^(2^k : ℕ) ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
  have h' := L.cubeTail (L.scaledSide hn k) (by linarith)
  linarith only [h, h']

theorem ratioPower {n : ℕ} (hn : L.m ≤ n) (small : delta (L.box n) ≤ 1/1120) (k i : ℕ) :
    ((L.S (n*2^k) (n*2^k) (n*2^k)).ratio i)^n ≤ 1/2 := by
  let s := L.S (n*2^k) (n*2^k) (n*2^k)
  have h := L.traceTailBound hn small k
  have ht := L.mpos.trans_le (L.scaledSide hn k)
  have h0 := s.tailPos (n*2^k)
  have hi := s.termBound ht i
  apply le_of_pow_le_pow_left₀ (by positivity : (2^k : ℕ) ≠ 0) (by norm_num)
  rw [← pow_mul]
  change (s.ratio i)^(n*2^k) ≤ _
  change 2240 * s.tail (n*2^k) ≤ _ at h
  linarith only [h, hi, h0]

theorem ratioGap {n : ℕ} (hn : L.m ≤ n) (small : delta (L.box n) ≤ 1/1120) (k i : ℕ) :
    (L.S (n*2^k) (n*2^k) (n*2^k)).ratio i ≤ Real.exp (-(Real.log 2) / n) := by
  have hn' := L.mpos.trans_le hn
  have pre : (n:ℝ) * (-(Real.log 2) / n) = -Real.log 2 := by
    have np : 0 < (n:ℝ) := by positivity
    field_simp
  apply le_of_pow_le_pow_left₀ hn'.ne' (Real.exp_pos _).le
  rw [← Real.exp_nat_mul, pre, Real.exp_neg, Real.exp_log (by norm_num : (0:ℝ)<2), ← one_div]
  exact L.ratioPower hn small k i

#print axioms cubeCost
#print axioms cubeTail
#print axioms scaledSide
#print axioms deltaBound
#print axioms traceTailBound
#print axioms ratioPower
#print axioms ratioGap
end YMTraceBox.Law

