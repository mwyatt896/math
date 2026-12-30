import YMPeriod
import YMSeedBound

/- The Wilson and rectangular log partition functions may differ by a bulk
normalization. All statements about the spectra require the rectangular law. -/
noncomputable section
namespace YMTraceBox.Law
open YMBoxPilot
variable (L : Law)

def matchesWilson (β c : ℝ) : Prop :=
  ∀ (t : ℕ) [NeZero t], L.m ≤ t →
    L.Z t t t t = YMSeed.Wilson.logZ t β + c * (t:ℝ)^4

theorem bulkCancel {β c : ℝ} (link : L.matchesWilson β c) {n : ℕ} [NeZero n] (hn : L.m ≤ n) :
    delta (L.box n) = YMSeed.Wilson.delta n β := by
  change 16 * L.Z n n n n - L.Z (n*2) (n*2) (n*2) (n*2) = _
  rw [Nat.mul_comm n 2, link n hn, link (2*n) (by omega), YMSeed.Wilson.delta]
  push_cast
  ring

theorem wilsonGap {β c : ℝ} (link : L.matchesWilson β c) {n s : ℕ} [NeZero n]
    (hn : L.m ≤ n) (big : 13 ≤ n) (hβ : 0 ≤ β)
    (hs : 32040960 * (n:ℝ)^4 * β^3 ≤ 1) (side : 8*n ≤ s) (i : ℕ) :
    (L.S s s s).ratio i ≤ Real.exp (-Real.log 2 / (16*n)) := by
  apply L.everyGap hn big _ side
  rw [L.bulkCancel link hn]
  exact YMSeed.Wilson.smallSeed n (by omega) β hβ hs

theorem fixedExample {β c : ℝ} (link : L.matchesWilson β c) (hn : L.m ≤ 13)
    (hβ : 0 ≤ β) (small : β ≤ 1/10000) (s : ℕ) (hs : 104 ≤ s) (i : ℕ) :
    (L.S s s s).ratio i ≤ Real.exp (-Real.log 2 / 208) := by
  have hh : 32040960 * ((13:ℕ):ℝ)^4 * β^3 ≤ 1 := by
    apply le_trans (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hβ small 3) (by positivity))
    norm_num
  convert L.wilsonGap link hn (by decide) hβ hh hs i using 1
  norm_num

#print axioms bulkCancel
#print axioms wilsonGap
#print axioms fixedExample
end YMTraceBox.Law
