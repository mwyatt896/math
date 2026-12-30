import YMResponse
import YMSum
import YMShell
import YMRecurrence
open MeasureTheory TopologicalSpace
namespace YMLocal
noncomputable section
variable {E P G : Type} [Fintype E] [Fintype P] [Group G] [TopologicalSpace G]
  [IsTopologicalGroup G] [CompactSpace G] [MeasurableSpace G] [BorelSpace G]
  [SecondCountableTopology G]
def shell (c : P → ℝ) (r : P → ℕ) (i : ℕ) : ℝ :=
  |∑ p ∈ Finset.univ.filter (fun p => r p = i), c p|
theorem bound (a b c d : P → E) (tr : G → ℝ) (ht : Continuous tr)
    (F : (E → G) → ℝ) (hf : Continuous F) (β : ℝ)
    (r : P → ℕ) (n : ℕ) (hr : ∀ p, r p < n+1)
    (q B : ℝ) (e : ℕ → ℝ) (hq : 0 ≤ q) (h1 : q < 1) :
    let A := fun p (U : E → G) => tr (U (a p)*U (b p)*(U (c p))⁻¹*(U (d p))⁻¹)
    let ν := YMMeasure.wilson a b c d tr β
    let C := fun p => (∫ x, F x * A p x ∂ν) - (∫ x, F x ∂ν)*(∫ x, A p x ∂ν)
    let s := shell C r
    (∀ i < n, s (i+1) ≤ q*s i + e i) →
    (∑ i ∈ Finset.range n, e i) ≤ B →
    |deriv (fun u => ∫ x, F x ∂(YMMeasure.wilson a b c d tr u)) β| ≤
      (s 0 + B)/(1-q) := by
  intro A ν C s step budget
  have ha (p : P) : Continuous (A p) :=
    ht.comp (YMAction.continuous_plaquette (a p) (b p) (c p) (d p))
  have hd := YMResponse.response (YMHaar.normalized (E → G)) F (fun _ => 0)
    (fun x => ∑ p, A p x) hf continuous_const (YMAction.continuous_action a b c d tr ht) β
  simp only [zero_add] at hd
  letI : IsProbabilityMeasure ν := YMMeasure.wilsonProbability a b c d tr ht β
  have eq : deriv (fun u => ∫ x, F x ∂(YMMeasure.wilson a b c d tr u)) β = ∑ p, C p :=
    hd.deriv.trans (YMSum.covariance ν F A hf ha)
  rw [eq]
  exact (YMShell.abs_sum_shells C r (n+1) hr).trans
    (YMRecurrence.shellSum s e q B n hq h1 (fun _ => abs_nonneg _) step budget)
#print axioms bound
end
end YMLocal
