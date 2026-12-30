import WyattTrace
import Mathlib.Data.List.Nodup

/- A reflected copy converts a phase reading into its squared norm in the
separation limit of the unselected theory. The sign cannot cancel there. -/
set_option autoImplicit false
noncomputable section
open YangMills YangMills.Wilson YangMills.Wilson.ObservablePhases MeasureTheory Filter
open scoped Topology
namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g)

theorem leftTime (r : ℝ) : time (Hierarchy.timePair r 0) = -(r/2) := by
  simp only [time, Hierarchy.timePair, timeAxis, WithLp.ofLp_toLp, Fin.snoc_last]
  rfl
theorem rightTime (r : ℝ) : time (Hierarchy.timePair r 1) = r/2 := by
  simp only [time, Hierarchy.timePair, timeAxis, WithLp.ofLp_toLp, Fin.snoc_last]
  rfl

def traceWord (r : ℝ) (hr : 0 < r) : SeparatedWord A.C :=
  ⟨[(Hierarchy.timePair r 0,A.traceToken),(Hierarchy.timePair r 1,A.traceToken)], by
    have neq : Hierarchy.timePair r 0 ≠ Hierarchy.timePair r 1 := by
      intro eq
      have he := congrArg time eq
      rw [leftTime,rightTime] at he
      linarith
    simp [neq]⟩

theorem traceSignature (r : ℝ) (hr : 0 < r) (x : A.T.Character) :
    signature A.T x (A.traceWord r hr) =
      A.T.correlation (some x) (fun _ : Fin 2 => A.traceTag) (Hierarchy.timePair r) := by
  let w := (A.traceWord r hr).val
  have hl : (fun i : Fin 2 => A.T.project (w.get i).2) = fun _ => A.traceTag := by
    funext i
    fin_cases i <;> exact A.traceTokenProject
  have hp : (WithLp.toLp 2 fun i : Fin 2 => (w.get i).1 : Points 2) = Hierarchy.timePair r := by
    ext i : 1
    fin_cases i <;> rfl
  change A.T.correlation (some x) (fun i : Fin 2 => A.T.project (w.get i).2)
    (WithLp.toLp 2 fun i : Fin 2 => (w.get i).1) = _
  rw [hl,hp]

def repeated (w : SeparatedWord A.C) (n : ℕ) : Word A.C :=
  train A.lattice (fun _ : Fin 2 => w) (fun i => decide (i = 1)) n

theorem squaredLimit (w : SeparatedWord A.C) :
    Tendsto (fun n => read A.T none (A.repeated w n)) atTop
      (𝓝 ((∫ x, ‖signature A.T x w‖^2 ∂A.T.phaseMeasure : ℝ) : ℂ)) := by
  have h := A.limit.phaseCorrelations.trains 2 (fun _ : Fin 2 => w) (fun i => decide (i = 1))
  rw [← integral_complex_ofReal]
  simpa only [Fin.prod_univ_two, show decide ((0 : Fin 2) = 1) = false by decide,
    decide_true, Bool.false_eq_true, if_false, if_true, Complex.star_def,
    Complex.mul_conj, Complex.normSq_eq_norm_sq, repeated] using h

theorem positiveTrain (r : ℝ) (hr : 0 < r) (nz : A.T.traceTwo r ≠ 0) :
    0 < ∫ x, ‖signature A.T x (A.traceWord r hr)‖^2 ∂A.T.phaseMeasure := by
  letI : IsProbabilityMeasure A.T.phaseMeasure := A.limit.reconstruction.normalized
  letI : A.T.phaseMeasure.IsOpenPosMeasure := A.limit.reconstruction.fullSupport
  have c : Continuous (fun x => signature A.T x (A.traceWord r hr)) := by
    simp_rw [A.traceSignature]
    exact A.limit.reconstruction.characterContinuity _ _ (pairSeparated hr)
  have b := c.norm.pow 2
  refine integral_pos_of_integrable_nonneg_nonzero (x:=A.T.selected) b
    (b.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))
    (fun x => sq_nonneg _) ?_
  rw [A.traceSignature]
  exact pow_ne_zero _ (norm_ne_zero_iff.mpr nz)

theorem readPositive (r : ℝ) (hr : 0 < r) (nz : A.T.traceTwo r ≠ 0) :
    ∀ᶠ n in atTop, 0 < (read A.T none (A.repeated (A.traceWord r hr) n)).re := by
  have h := Complex.continuous_re.continuousAt.tendsto.comp (A.squaredLimit (A.traceWord r hr))
  exact h.eventually (lt_mem_nhds (A.positiveTrain r hr nz))

#print axioms leftTime
#print axioms rightTime
#print axioms traceSignature
#print axioms squaredLimit
#print axioms positiveTrain
#print axioms readPositive
end WyattYM.Selection
