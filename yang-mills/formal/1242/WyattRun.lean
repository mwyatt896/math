import YangMills.Existence

/- This file imports the November construction types directly. The sole
application of the upstream proof constant is isolated in WyattLive. -/
set_option autoImplicit false
noncomputable section
open YangMills YangMills.Wilson MeasureTheory Filter
open scoped Topology
namespace WyattYM

structure Run (g : GaugeGroup) where
  free : Maxwell.Reference g
  run : Construction g
  trajectory : WilsonTrajectory free run.family
  lattice : WilsonData free run.family
  values : PeriodPointTable run.family
  fixed : FixedPointReturns run.family values
  limits : ∀ (p : ℕ → ℕ) (hp : StrictMono p),
    ContinuumLimit lattice values (p ∘ (run.refine p hp).indices) (run.refine p hp).hierarchy

variable {g : GaugeGroup}
theorem bind {B : Maxwell.Reference g} {C : Construction g} (h : C.Realizes B) :
    ∃ A : Run g, A.free = B ∧ A.run = C := by
  obtain ⟨traj,D,vals,returns,all⟩ := h
  exact ⟨⟨B,C,traj,D,vals,returns,all⟩,rfl,rfl⟩

theorem fromJoint
    (joint : ∀ (G : GaugeGroup), G.IsSimple →
      ∃ (free : Maxwell.Reference G) (run : Construction G), run.Realizes free)
    (G : GaugeGroup) (simple : G.IsSimple) : Nonempty (Run G) := by
  obtain ⟨_,_,h⟩ := joint G simple
  obtain ⟨A,_,_⟩ := bind h
  exact ⟨A⟩

structure Selection (g : GaugeGroup) extends Run g where
  request : ℕ → ℕ
  increasing : StrictMono request

namespace Selection
variable (A : Selection g)
abbrev C := A.run.family
abbrev chosen := A.run.refine A.request A.increasing
abbrev T : Hierarchy A.C := A.chosen.hierarchy
def order := A.request ∘ A.chosen.indices

theorem strict : StrictMono A.order := A.increasing.comp A.chosen.increasing
theorem limit : ContinuumLimit A.lattice A.values A.order A.T :=
  A.limits A.request A.increasing

def sectors : Reconstruction.Phases A.T := Classical.choice A.limit.vacuumSectors

theorem sectorAxioms (x : A.T.Character) :
    (A.sectors.phaseTheory x).2.Axioms := (A.sectors.source x).axioms

theorem selected : A.sectors.phaseTheory A.T.selected = ⟨A.T.H,A.T.theory⟩ :=
  A.sectors.selectedTheory

theorem converges : A.C.Converges A.order
    (fun v => A.T.correlation none (A.T.project ∘ v)) := A.limit.smeared

def lift (v : A.T.Tag) : A.C.Token := (A.limit.reconstruction.represents v).choose

theorem projectLift (v : A.T.Tag) : A.T.project (A.lift v) = v :=
  (A.limit.reconstruction.represents v).choose_spec

theorem common {n : ℕ} (v : Fin n → A.T.Tag) (t : SeparatedTest n) :
    (∀ᶠ k : ℕ in atTop, A.C.suitable (A.order k) t) ∧ ∃ row : ℕ → ℂ,
      (∀ p, A.C.suitable p t → Tendsto (fun N => A.C.smear N p (A.lift ∘ v) t) atTop (𝓝 (row p))) ∧
      Tendsto (fun k => row (A.order k)) atTop (𝓝 (∫ x, t x * A.T.correlation none v x)) := by
  have h := A.converges n (A.lift ∘ v) t
  have e : A.T.project ∘ (A.lift ∘ v) = v := funext fun i => A.projectLift (v i)
  simpa only [e] using h
end Selection
#print axioms bind
#print axioms fromJoint
#print axioms Selection.strict
#print axioms Selection.limit
#print axioms Selection.sectorAxioms
#print axioms Selection.selected
#print axioms Selection.converges
#print axioms Selection.projectLift
#print axioms Selection.common
end WyattYM
