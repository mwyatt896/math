import YMBoxPilot
import Mathlib.Topology.Algebra.InfiniteSum.Order
import Mathlib.Topology.Algebra.InfiniteSum.Ring

/-! Positive rectangular transfer traces. Each spectrum lists a distinguished top
eigenvalue and all remaining eigenvalues with multiplicity. Zeros pad finite lists.
No strict separation is assumed. The rectangular application requires the trace
formula in each spatial size and two symmetries of the resulting partition law. -/
noncomputable section
namespace YMTraceBox
open YMBoxPilot

structure Spectrum where
  top : ℝ
  eig : ℕ → ℝ
  positive : 0 < top
  nonneg : ∀ i, 0 ≤ eig i
  maximal : ∀ i, eig i ≤ top
  traceClass : ∀ n : ℕ, 0 < n → Summable (fun i => (eig i)^n)

namespace Spectrum

variable (s : Spectrum)

def ratio (i : ℕ) := s.eig i / s.top
def tail (t : ℕ) := ∑' i, (s.ratio i)^t
def trace (t : ℕ) := s.top ^ t + ∑' i, (s.eig i)^t
def cost (t : ℕ) := 2 * Real.log (s.trace t) - Real.log (s.trace (t*2))

theorem ratioPos (i : ℕ) : 0 ≤ s.ratio i :=
  div_nonneg (s.nonneg i) s.positive.le

theorem ratioMax (i : ℕ) : s.ratio i ≤ 1 :=
  (div_le_one s.positive).mpr (s.maximal i)

theorem ratioSum {t : ℕ} (ht : 0 < t) : Summable (fun i => (s.ratio i)^t) := by
  simpa only [ratio, div_pow] using (s.traceClass t ht).div_const (s.top^t)

theorem tailPos (t : ℕ) : 0 ≤ s.tail t :=
  tsum_nonneg (fun i => pow_nonneg (s.ratioPos i) _)

theorem termBound {t : ℕ} (ht : 0 < t) (i : ℕ) : (s.ratio i)^t ≤ s.tail t :=
  (s.ratioSum ht).le_tsum i (fun j _ => pow_nonneg (s.ratioPos j) _)

theorem tailBound {t : ℕ} (ht : 0 < t) : s.tail (t*2) ≤ s.tail t ∧
    s.tail (t*2) ≤ s.tail t ^ 2 := by
  have hs := s.ratioSum (show 0 < t * 2 by positivity)
  constructor
  · refine hs.tsum_le_tsum (fun i => ?_) (s.ratioSum ht)
    rw [pow_mul, sq]
    exact mul_le_of_le_one_right (pow_nonneg (s.ratioPos i) _)
      (pow_le_one₀ (s.ratioPos i) (s.ratioMax i))
  · rw [sq, show s.tail t * s.tail t = ∑' i, (s.ratio i)^t * s.tail t from
      (tsum_mul_right (f := fun i => (s.ratio i)^t)).symm]
    refine hs.tsum_le_tsum (fun i => ?_) ((s.ratioSum ht).mul_right (s.tail t))
    rw [pow_mul, sq]
    exact mul_le_mul_of_nonneg_left (s.termBound ht i) (pow_nonneg (s.ratioPos i) _)

theorem split (t : ℕ) : s.trace t = s.top ^ t * (1 + s.tail t) := by
  have h := s.positive
  simp only [trace, tail, ratio, div_pow, tsum_div_const]
  field_simp

theorem logTrace (t : ℕ) :
    Real.log (s.trace t) = t * Real.log s.top + Real.log (1 + s.tail t) := by
  have h := s.positive
  have h' := s.tailPos t
  rw [s.split, Real.log_mul (by positivity) (by positivity), Real.log_pow]

theorem costEq (t : ℕ) : s.cost t = traceDefect (s.tail t) (s.tail (t*2)) := by
  rw [cost, s.logTrace, s.logTrace, traceDefect]
  push_cast
  ring

theorem costPos {t : ℕ} (ht : 0 < t) : 0 ≤ s.cost t := by
  rw [s.costEq]
  apply le_trans _ (control (s.tailPos _) (s.tailBound ht).1)
  have h := s.tailPos t
  positivity

theorem costSquare {t : ℕ} (ht : 0 < t) (small : s.cost t ≤ 1/4) :
    s.tail t ≤ 2*s.cost t ∧ s.cost (t*2) ≤ 4*(s.cost t)^2 := by
  rw [s.costEq t] at small ⊢
  rw [s.costEq (t*2)]
  exact traceSquare (s.tailPos _) (s.tailBound ht).1 (s.tailBound ht).2 (s.tailPos _) small

#print axioms ratioPos
#print axioms ratioMax
#print axioms ratioSum
#print axioms tailPos
#print axioms termBound
#print axioms tailBound
#print axioms split
#print axioms logTrace
#print axioms costEq
#print axioms costPos
#print axioms costSquare
end Spectrum
end YMTraceBox
