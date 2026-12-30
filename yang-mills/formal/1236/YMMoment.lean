import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic
namespace YMMoment
def Valid (t : ℝ) (m : ℕ → ℝ) : Prop :=
  m 0 = 1 ∧ 0 ≤ m 16 ∧ m 16 ≤ 1 ∧
  ∀ k : ℕ, k < 15 → t * (m k - m (k+2)) + (k:ℝ)*m (k-1) = ((k:ℝ)+3)*m (k+1)
set_option maxHeartbeats 3000000
theorem six (m : ℕ → ℝ) (h : Valid 2.682 m) : 0.53073505 < m 1 ∧ m 1 < 0.53073506 := by
  obtain ⟨h0,hl,hu,r⟩ := h
  have e0 := r 0 (by decide)
  have e1 := r 1 (by decide)
  have e2 := r 2 (by decide)
  have e3 := r 3 (by decide)
  have e4 := r 4 (by decide)
  have e5 := r 5 (by decide)
  have e6 := r 6 (by decide)
  have e7 := r 7 (by decide)
  have e8 := r 8 (by decide)
  have e9 := r 9 (by decide)
  have e10 := r 10 (by decide)
  have e11 := r 11 (by decide)
  have e12 := r 12 (by decide)
  have e13 := r 13 (by decide)
  have e14 := r 14 (by decide)
  norm_num at e0 e1 e2 e3 e4 e5 e6 e7 e8 e9 e10 e11 e12 e13 e14
  constructor <;> linarith
#print axioms six
theorem four (m : ℕ → ℝ) (h : Valid 1.788 m) : 0.39726938 < m 1 ∧ m 1 < 0.39726939 := by
  obtain ⟨h0,hl,hu,r⟩ := h
  have e0 := r 0 (by decide)
  have e1 := r 1 (by decide)
  have e2 := r 2 (by decide)
  have e3 := r 3 (by decide)
  have e4 := r 4 (by decide)
  have e5 := r 5 (by decide)
  have e6 := r 6 (by decide)
  have e7 := r 7 (by decide)
  have e8 := r 8 (by decide)
  have e9 := r 9 (by decide)
  have e10 := r 10 (by decide)
  have e11 := r 11 (by decide)
  have e12 := r 12 (by decide)
  have e13 := r 13 (by decide)
  have e14 := r 14 (by decide)
  norm_num at e0 e1 e2 e3 e4 e5 e6 e7 e8 e9 e10 e11 e12 e13 e14
  constructor <;> linarith
#print axioms four
theorem obstruction (a b : ℕ → ℝ) (ha : Valid 2.682 a) (hb : Valid 1.788 b) :
    1.20119 < 9 * (a 1 - b 1) ∧ 9 * (a 1 - b 1) < 1.20120 := by
  constructor <;> linarith [six a ha, four b hb]
#print axioms obstruction
end YMMoment
