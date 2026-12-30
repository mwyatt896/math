import WyattTrainRecipe
import WyattPhasePoly
set_option autoImplicit false
noncomputable section
open YangMills YangMills.Wilson YangMills.Wilson.ObservablePhases MeasureTheory Filter
open scoped Topology
namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g)

theorem compile (p : C(A.T.Character,ℂ)) (hp : p ∈ A.polys) :
    ∃ r : A.Recipe, ∀ x, r.phase x = p x := by
  apply A.polyInduction (P:=fun p => ∃ r : A.Recipe, ∀ x, r.phase x = p x) _ _ _ p hp
  · intro k w a
    refine ⟨.cluster w a,fun x => ?_⟩
    rw [Recipe.phase,ContinuousMap.prod_apply]
    refine Finset.prod_congr rfl ?_
    intro j _
    cases h : a j <;> simp [sig]
  · rintro f h ⟨r,hr⟩ ⟨s,hs⟩
    exact ⟨.add r s,fun x => by simp [Recipe.phase,hr,hs]⟩
  · rintro c f ⟨r,hr⟩
    exact ⟨.scale c r,fun x => by simp [Recipe.phase,hr]⟩

theorem weighted (p : C(A.T.Character,ℂ)) (hp : p ∈ A.polys)
    (w : SeparatedWord A.C) :
    ∃ r : A.Recipe, ∀ x, r.phase x = (‖p x‖^2 : ℂ) * signature A.T x w := by
  have hs : star p ∈ A.polys := star_mem hp
  obtain ⟨r,hr⟩ := A.compile _ (A.polys.mul_mem
    (A.polys.mul_mem hp hs) (A.sigMem w))
  refine ⟨r,fun x => ?_⟩
  rw [hr]
  change p x * star (p x) * signature A.T x w = _
  rw [Complex.star_def,Complex.mul_conj,Complex.normSq_eq_norm_sq]
  simp

#print axioms compile
#print axioms weighted
end WyattYM.Selection
