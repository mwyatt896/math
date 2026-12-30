import WyattCompile
import WyattTrainSites
import WyattWordSmear
import WyattPhaseFilter
/- One common positive phase weight for actual, unselected Wilson smears. -/
set_option autoImplicit false
noncomputable section
open YangMills YangMills.Wilson YangMills.Wilson.ObservablePhases MeasureTheory Filter
open scoped Topology
namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g)

namespace Recipe
variable {A}
theorem prepare (r : A.Recipe) : ∀ᶠ n : ℕ in atTop, Near n r := by
  induction r with
  | cluster w a =>
    filter_upwards [A.trainSeparated w a] with n sep
    intro ε he
    obtain ⟨t,ht,h⟩ := A.approximateWord ⟨_,sep⟩ ε he
    exact ⟨_,Samples.cluster w a t ht,h⟩
  | add r s hr hs =>
    filter_upwards [hr,hs] with n u v
    exact addNear u v
  | scale c r hr =>
    filter_upwards [hr] with n u
    exact scaleNear c u

theorem sample (r : A.Recipe) (z : ℂ) (ε : ℝ)
    (h : ‖(∫ x, r.phase x ∂A.T.phaseMeasure) - z‖ < ε) :
    ∀ᶠ n : ℕ in atTop, ∃ X : Cutoff, Samples n r X ∧
      ∀ᶠ j : ℕ in atTop, ∀ᶠ N : ℕ in atTop, ‖X N j - z‖ < ε := by
  have hlim := (r.limit.sub_const z).norm.eventually (gt_mem_nhds h)
  filter_upwards [r.prepare,hlim] with n near hn
  change ‖r.observe n - z‖ < ε at hn
  obtain ⟨X,u,v⟩ := near _ (sub_pos.mpr hn)
  refine ⟨X,u,?_⟩
  filter_upwards [v] with j hj
  filter_upwards [hj] with N hN
  calc
    _ = ‖X N j-r.observe n + (r.observe n-z)‖ := by rw [sub_add_sub_cancel]
    _ ≤ _ := norm_add_le _ _
    _ < _ := (lt_sub_iff_add_lt.mp hN)

end Recipe

def Readable (x : A.T.Character) {m : ℕ} (w : Fin m → SeparatedWord A.C) (ε : ℝ) : Prop :=
  ∃ p ∈ A.polys, (∫ i, ‖p i‖^2 ∂A.T.phaseMeasure) = 1 ∧
  ∃ r : Fin m → A.Recipe,
    (∀ k i, (r k).phase i = (‖p i‖^2 : ℂ) * signature A.T i (w k)) ∧
    (∀ k, ‖(∫ i, (r k).phase i ∂A.T.phaseMeasure) - signature A.T x (w k)‖ < ε) ∧
    ∀ᶠ n : ℕ in atTop, ∃ X : Fin m → Recipe.Cutoff,
      (∀ k, Recipe.Samples n (r k) (X k)) ∧
      ∀ᶠ j : ℕ in atTop, ∀ᶠ N : ℕ in atTop,
        ∀ k, ‖X k N j - signature A.T x (w k)‖ < ε

theorem phaseRead (x : A.T.Character) {m : ℕ} (w : Fin m → SeparatedWord A.C)
    {ε : ℝ} (he : 0 < ε) : A.Readable x w ε := by
  letI : IsProbabilityMeasure A.T.phaseMeasure := A.limit.reconstruction.normalized
  letI : A.T.phaseMeasure.IsOpenPosMeasure := A.limit.reconstruction.fullSupport
  obtain ⟨p,hp,unit,est⟩ := phaseFilter A.T.phaseMeasure A.polys A.polyDense x (A.sig ∘ w) he
  choose r hr using fun k => A.weighted p hp (w k)
  have e (k : Fin m) :
      ‖(∫ i, (r k).phase i ∂A.T.phaseMeasure) - signature A.T x (w k)‖ < ε := by
    simp only [hr]
    exact est k
  refine ⟨p,hp,unit,r,hr,e,?_⟩
  have h := eventually_all.mpr fun k => (r k).sample _ ε (e k)
  filter_upwards [h] with n hn
  choose X hx seen using hn
  exact ⟨X,hx,eventually_all.mpr (fun k => seen k) |>.mono fun _ hj => eventually_all.mpr hj⟩

#print axioms Recipe.prepare
#print axioms Recipe.sample
#print axioms phaseRead
end WyattYM.Selection
