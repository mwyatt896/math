import Land1272
import Dual1272
set_option autoImplicit false
noncomputable section
open YangMills MeasureTheory WyattYM.Scale WyattColor.Erasure
open scoped RealInnerProductSpace
namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g) (N j : ℕ)
theorem mirrorBudget {D : A.Links1262 N j} {q x y w : Field A N j}
    (hq : q ∈ A.trial1272 N j D) (hx : x ∈ A.trial1272 N j D)
    (heq : A.predict1262 N j D y = A.predict1262 N j D w)
    (vis : A.visible1262 N j y) (vw : A.visible1262 N j w)
    (hn : ‖y‖^2 = ‖w‖^2) (cs : List Color)
    {n : ℕ} (hp : 0 < n) {c κ R δ f : ℝ}
    (hf : |⟪y,w⟫ - c| ≤ f)
    (cost : ‖x-q‖^2 ≤ R*‖y‖^2) (budget : R ≤ n*δ)
    (margin : 2 * ‖A.sweep1262 N j q cs - (1/2 : ℝ) • (y+w)‖^2 +
      f + 2 * (κ+δ) * ‖y‖^2 ≤ ‖y‖^2 - c) :
    c + κ * ‖y‖^2 ≤ A.credit1262 N j (A.land1272 N j D cs y x n) y cs := by
  apply A.landBudget N j hq hx vis hp cost budget
  have h := A.mirrorIdentity N j D q y w
    (mem_lpMeas_iff_aestronglyMeasurable.mp hq) heq vis vw hn cs
  linarith only [h,margin,(abs_le.mp hf).1]
#print axioms mirrorBudget
end WyattYM.Selection

