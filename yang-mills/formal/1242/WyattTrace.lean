import WyattRun

/-! The grade-four trace in the selected phase. The Wilson lift of this
label is fixed once for the whole hierarchy. The upstream smeared
convergence is for the mixture, whereas TraceTest is in the selected phase. -/
set_option autoImplicit false
noncomputable section
open YangMills YangMills.Wilson MeasureTheory Filter
open scoped Topology InnerProductSpace
namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g)

abbrev traceTag : A.T.Tag := ⟨4,A.T.centeredTrace⟩
def traceToken := A.lift A.traceTag

theorem traceTokenProject : A.T.project A.traceToken = A.traceTag :=
  A.projectLift _

theorem traceCommon (n : ℕ) (t : SeparatedTest n) :
    (∀ᶠ k : ℕ in atTop, A.C.suitable (A.order k) t) ∧ ∃ row : ℕ → ℂ,
      (∀ p, A.C.suitable p t → Tendsto (fun N => A.C.smear N p
        (fun _ : Fin n => A.traceToken) t) atTop (𝓝 (row p))) ∧
      Tendsto (fun k => row (A.order k)) atTop
        (𝓝 (∫ x, t x * A.T.correlation none (fun _ : Fin n => A.traceTag) x)) :=
  A.common (fun _ => A.traceTag) t

theorem tracePositive : ∀ᶠ r : ℝ in 𝓝[>] 0, 0 < (A.T.traceTwo r).re := by
  have h := Complex.continuous_re.continuousAt.tendsto.comp A.limit.trace.shortDistance
  filter_upwards [h.eventually (lt_mem_nhds A.limit.trace.amplitudePositive)] with r hr
  change 0 < ((r^8 * (Real.log r⁻¹)^2) • A.T.traceTwo r).re at hr
  rw [Complex.smul_re, smul_eq_mul] at hr
  exact pos_of_mul_pos_right hr (by positivity)

theorem pairSeparated {r : ℝ} (hr : 0 < r) : Hierarchy.timePair r ∈ separated 2 := by
  have left : time (Hierarchy.timePair r 0) = -(r/2) := by
    simp only [time, Hierarchy.timePair, timeAxis, WithLp.ofLp_toLp, Fin.snoc_last]
    rfl
  have right : time (Hierarchy.timePair r 1) = r/2 := by
    simp only [time, Hierarchy.timePair, timeAxis, WithLp.ofLp_toLp, Fin.snoc_last]
    rfl
  have ne : Hierarchy.timePair r 0 ≠ Hierarchy.timePair r 1 := by
    intro eq
    rw [eq,right] at left
    linarith
  change Function.Injective (Hierarchy.timePair r).ofLp
  intro i j e
  fin_cases i <;> fin_cases j
  · rfl
  · exact (ne e).elim
  · exact (ne e.symm).elim
  · rfl

theorem traceLabel : A.T.toLabel 4 A.T.centeredTrace ≠ 0 := by
  obtain ⟨r,hr,hp⟩ := (A.tracePositive.and self_mem_nhdsWithin).exists
  obtain ⟨m,hm⟩ := A.limit.fieldSpace.multilinear (some A.T.selected) 2
    (Hierarchy.timePair r) (pairSeparated hp)
  intro h
  have hz : A.T.traceTwo r = 0 := by
    rw [Hierarchy.traceTwo, hm]
    exact m.map_coord_zero 0 h
  simp [hz] at hr

theorem traceField : ∃ f : YangMills.TestFunction,
    A.T.theory.fields.field (A.T.toLabel 4 A.T.centeredTrace) f ≠ 0 :=
  A.limit.reconstruction.faithful _ A.traceLabel

#print axioms traceTokenProject
#print axioms traceCommon
#print axioms tracePositive
#print axioms pairSeparated
#print axioms traceLabel
#print axioms traceField
end WyattYM.Selection
