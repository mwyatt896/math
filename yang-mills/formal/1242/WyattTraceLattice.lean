import WyattTraceBump

/- The nonzero selected trace reading forces a positive unselected signal
already on the finite Wilson lattices. First choose the separation, then
localize. Mesh convergence is inside volume convergence throughout. -/
open YangMills YangMills.Wilson YangMills.Wilson.ObservablePhases MeasureTheory Filter
open scoped Topology
set_option autoImplicit false
noncomputable section
namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g)

theorem returns {m : ℕ} (labels : Fin m → A.C.Token) (t : SeparatedTest m)
    {δ : ℝ} (hz : δ < (∫ x, t x * A.T.correlation none (A.T.project ∘ labels) x).re) :
    ∀ᶠ j : ℕ in atTop, ∀ᶠ N : ℕ in atTop, δ < (A.C.smear N (A.order j) labels t).re := by
  obtain ⟨suitable,row,mesh,outer⟩ := A.converges m labels t
  have h := Complex.continuous_re.continuousAt.tendsto.comp outer
  filter_upwards [suitable,h.eventually (lt_mem_nhds hz)] with j hj he
  exact (Complex.continuous_re.continuousAt.tendsto.comp (mesh (A.order j) hj)).eventually
    (lt_mem_nhds he)

def witnessed (δ : ℝ) (w : Word A.C) : Prop :=
  w.length = 4 ∧ (w.map (fun p => time p.1)).Pairwise (· < ·) ∧
  ∀ U ∈ 𝓝 (WithLp.toLp 2 (fun i : Fin w.length => (w.get i).1) : Points w.length),
    ∃ t : SeparatedTest w.length, normalized t ∧ tsupport t ⊆ U ∧
      ∀ᶠ j : ℕ in atTop, ∀ᶠ N : ℕ in atTop,
        δ < (A.C.smear N (A.order j) (fun i : Fin w.length => (w.get i).2) t).re

theorem WilsonTraceTrain (r : ℝ) (hr : 0 < r) (nz : A.T.traceTwo r ≠ 0) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ᶠ n in atTop, A.witnessed δ (A.repeated (A.traceWord r hr) n) := by
  let α := ∫ χ, ‖signature A.T χ (A.traceWord r hr)‖^2 ∂A.T.phaseMeasure
  have ha : 0 < α := A.positiveTrain r hr nz
  have tend : Tendsto (fun n => (read A.T none (A.repeated (A.traceWord r hr) n)).re)
      atTop (𝓝 α) :=
    Complex.continuous_re.continuousAt.tendsto.comp (A.squaredLimit (A.traceWord r hr))
  refine ⟨α/4,by positivity,?_⟩
  filter_upwards [tend.eventually (lt_mem_nhds (half_lt_self ha)),
    tendsto_natCast_atTop_atTop.eventually (eventually_gt_atTop r)] with n hn hn'
  refine ⟨(A.orderedTrain r hr n hn').1,(A.orderedTrain r hr n hn').2,?_⟩
  intro U hu
  let w := A.repeated (A.traceWord r hr) n
  let labels := fun i : Fin w.length => (w.get i).2
  have cf := (A.limit.reconstruction.smooth none (A.T.project ∘ labels)).continuousOn
  obtain ⟨t,ht,hs,htest⟩ := lowerSmear (δ:=α/2) cf (A.separatedTrain r hr n hn') hn hu
  exact ⟨t,ht,hs,A.returns labels t (lt_of_lt_of_le (show α/4 < α/2 by linarith) htest)⟩

theorem smallWilsonTraceTrain : ∀ᶠ r : ℝ in 𝓝[>] 0, ∃ hr : 0 < r,
    ∃ δ : ℝ, 0 < δ ∧ ∀ᶠ n in atTop, A.witnessed δ (A.repeated (A.traceWord r hr) n) := by
  filter_upwards [A.tracePositive,self_mem_nhdsWithin] with r hp hr
  exact ⟨hr,A.WilsonTraceTrain r hr (by intro e; simp [e] at hp)⟩

#print axioms returns
#print axioms WilsonTraceTrain
#print axioms smallWilsonTraceTrain
end WyattYM.Selection
