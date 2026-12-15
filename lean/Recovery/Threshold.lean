import Init

/-! Sign bookkeeping for a comparison transferred through a three-phase cover.
The hypotheses on the size of a gap are proved in the paper. -/
namespace Threshold

theorem shift (b a Z M : Int) :
    b * (M + 1) - a * (Z + 3) = b * M - a * Z + (b - 3 * a) := by
  simp only [Int.mul_add, Int.mul_one, Int.mul_comm a 3]
  omega

theorem large_gap (g a b : Int) (ha : 0 < a) (hb : a < b)
    (h : 2 * b < g ∨ g < -(2 * b)) :
    0 < g + (b - 3 * a) ↔ 0 < g := by
  omega

theorem complement (Z M a b : Int) :
    b * (Z - M) - a * Z = -(b * M - (b - a) * Z) := by
  simp only [Int.mul_sub, Int.sub_mul]
  omega

/-- Old count Z, old count M containing u, new marked bit the edge slack.
There are two extensions if u is present and three if u is absent. -/
theorem path_margin (Z M : Int) :
    let total := 2 * M + 3 * (Z - M)
    let marked := 2 * (Z - M)
    2 * marked - total = Z - 3 * M := by
  dsimp
  omega

theorem path_cover (Z M : Int) (h : 6 < 3 * M - Z ∨ 3 * M - Z < -6) :
    2 * (2 * (Z - M) + 1) > 2 * M + 3 * (Z - M) + 3 ↔ 3 * M < Z := by
  omega

end Threshold
#print axioms Threshold.shift
#print axioms Threshold.large_gap
#print axioms Threshold.complement
#print axioms Threshold.path_margin
#print axioms Threshold.path_cover
