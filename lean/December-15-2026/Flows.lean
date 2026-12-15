import Std

/-! Arithmetic of the cut test with three distinguished edges.
All counts except the signed imbalance are nonnegative. -/
namespace FlowCuts

/-- Reversing the arcs with value −2 changes the two boundary counts.
The hypothesis is conservation of the lifted circulation on the cut. -/
theorem cut_test (p q outRev inRev : Nat) (d : Int)
    (ho : outRev ≤ p) (hi : inRev ≤ q)
    (conservation : (p : Int) - q = 3 * ((outRev : Int) - inRev)) :
    ((↑(p - outRev + inRev) : Int) + d ≤ 3 * ↑(q - inRev + outRev)) ↔
    3 * d ≤ (p : Int) + 5 * q := by
  omega

/-- The four rows of the obstruction table, including the size of the
original cut. An outgoing distinguished edge contributes +1. -/
theorem obstruction_table (p q fwd back : Nat) (d : Int)
    (nontrivial : 0 < p + q) (balance : p % 3 = q % 3)
    (crossing : fwd + back ≤ 3) (imbalance : d = (fwd : Int) - back) :
    3 * d > (p : Int) + 5 * q ↔
      (d = 2 ∧ p = 3 ∧ q = 0 ∧ fwd + back = 2 ∧ p + q + fwd + back = 5) ∨
      (d = 3 ∧ p = 1 ∧ q = 1 ∧ fwd + back = 3 ∧ p + q + fwd + back = 5) ∨
      (d = 3 ∧ p = 3 ∧ q = 0 ∧ fwd + back = 3 ∧ p + q + fwd + back = 6) ∨
      (d = 3 ∧ p = 6 ∧ q = 0 ∧ fwd + back = 3 ∧ p + q + fwd + back = 9) := by
  by_cases hq : q = 0
  · subst q
    omega
  · by_cases hq1 : q = 1
    · subst q
      omega
    · omega

end FlowCuts
