import Mathlib.Tactic.FinCases
import YMPositive
import YMOneFace
open YMOneFace Matrix
namespace YMReject
variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [CompactSpace G] [MeasurableSpace G] [BorelSpace G]
  [SecondCountableTopology G]
theorem constantResidual (tr : G → ℝ) (ht : Continuous tr) (β : ℝ) (a b c d : G) :
    let h := tr (a*b*c⁻¹*d⁻¹)
    let r : Fin 4 → ℝ := ![h-mean (fun u => tr (u*b*c⁻¹*d⁻¹)) β,
      h-mean (fun u => tr (a*u*c⁻¹*d⁻¹)) β,
      h-mean (fun u => tr (a*b*u⁻¹*d⁻¹)) β,
      h-mean (fun u => tr (a*b*c⁻¹*u⁻¹)) β]
    ∀ i j, r i*r j = (h-mean tr β)^2 := by
  obtain ⟨h1,h2,h3,h4⟩ := four tr ht β a b c d
  simp only [h1,h2,h3,h4]
  intro i j
  fin_cases i <;> fin_cases j <;> simp [pow_two]
theorem reject (A : YMPositive.Mat) (c : ℝ) (hc : 0 < c) (hp : A.PosSemidef)
    (h : ∀ i j, i ≠ j → A i j = c) :
    (4*c)/6 < A.trace ∧ 0 < 12*c := by
  have hl := YMPositive.lower A c hp h
  constructor <;> linarith
#print axioms constantResidual
#print axioms reject
end YMReject
