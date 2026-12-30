import WyattTraceBump
import WyattWordSites
/- One syntax for a phase polynomial, its unselected observations at
separation n and its finite Wilson implementation. The coefficients and
word choices are fixed before n and before the two cutoff limits. -/
set_option autoImplicit false
noncomputable section
open YangMills YangMills.Wilson YangMills.Wilson.ObservablePhases MeasureTheory Filter
open scoped Topology
namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g)

inductive Recipe where
  | cluster {k : ℕ} (w : Fin k → SeparatedWord A.C) (a : Fin k → Bool)
  | add (r s : Recipe)
  | scale (c : ℂ) (r : Recipe)

namespace Recipe
variable {A}

def phase : A.Recipe → A.T.Character → ℂ
  | cluster w a => fun x => ∏ j, if a j then star (signature A.T x (w j))
        else signature A.T x (w j)
  | add r s => fun x => r.phase x + s.phase x
  | scale c r => fun x => c * r.phase x

def observe : A.Recipe → ℕ → ℂ
  | cluster w a => fun n => read A.T none (train A.lattice w a n)
  | add r s => fun n => r.observe n + s.observe n
  | scale c r => fun n => c * r.observe n

abbrev Cutoff := ℕ → ℕ → ℂ

/-- Each term uses exactly the ordered tokens of its own reflected train.
Only the normalized test may be chosen at the measurement stage. -/
inductive Samples (n : ℕ) : A.Recipe → Cutoff → Prop where
  | cluster {k : ℕ} (w : Fin k → SeparatedWord A.C) (a : Fin k → Bool)
      (t : SeparatedTest (train A.lattice w a n).length) (ht : normalized t) :
      Samples n (.cluster w a) (fun N j => A.C.smear N (A.order j)
        (fun i => ((train A.lattice w a n).get i).2) t)
  | add {r s : A.Recipe} {X Y : Cutoff} : Samples n r X → Samples n s Y →
      Samples n (.add r s) (fun N j => X N j + Y N j)
  | scale (c : ℂ) {r : A.Recipe} {X : Cutoff} : Samples n r X →
      Samples n (.scale c r) (fun N j => c * X N j)

def Near (n : ℕ) (r : A.Recipe) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ X : Cutoff, Samples n r X ∧
    ∀ᶠ j : ℕ in atTop, ∀ᶠ N : ℕ in atTop, ‖X N j - r.observe n‖ < ε

theorem addNear {n : ℕ} {r s : A.Recipe} (hr : Near n r) (hs : Near n s) :
    Near n (.add r s) := by
  intro ε he
  obtain ⟨X,hX,u⟩ := hr _ (half_pos he)
  obtain ⟨Y,hY,v⟩ := hs _ (half_pos he)
  refine ⟨_,Samples.add hX hY,?_⟩
  filter_upwards [u,v] with j hj hj'
  filter_upwards [hj,hj'] with N hN hN'
  dsimp [observe]
  rw [add_sub_add_comm]
  exact (norm_add_le _ _).trans_lt ((add_lt_add hN hN').trans_eq (add_halves _))

theorem scaleNear {n : ℕ} {r : A.Recipe} (c : ℂ) (hr : Near n r) :
    Near n (.scale c r) := by
  intro ε he
  have h : 0 < ‖c‖+1 := by positivity
  obtain ⟨X,hX,u⟩ := hr _ (div_pos he h)
  refine ⟨_,Samples.scale c hX,?_⟩
  filter_upwards [u] with j hj
  filter_upwards [hj] with N hN
  dsimp [observe]
  rw [← mul_sub,norm_mul]
  linarith only [(lt_div_iff₀ h).mp hN,norm_nonneg (X N j-r.observe n)]

theorem cont (r : A.Recipe) : Continuous r.phase := by
  induction r with
  | cluster w a =>
    simp only [phase]
    apply continuous_finsetProd
    intro i _
    by_cases h : a i = true
    · simpa [h] using (A.signatureCont (w i)).star
    · simpa [h] using A.signatureCont (w i)
  | add r s hr hs => exact hr.add hs
  | scale c r hr => exact continuous_const.mul hr

theorem limit (r : A.Recipe) :
    Tendsto r.observe atTop (𝓝 (∫ x, r.phase x ∂A.T.phaseMeasure)) := by
  letI : IsProbabilityMeasure A.T.phaseMeasure := A.limit.reconstruction.normalized
  have int (s : A.Recipe) : Integrable s.phase A.T.phaseMeasure :=
    s.cont.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  induction r with
  | cluster w a => exact A.limit.phaseCorrelations.trains _ w a
  | add r s hr hs =>
    simp only [phase,observe,integral_add (int r) (int s)]
    exact hr.add hs
  | scale c r hr =>
    simp only [phase,observe,integral_const_mul]
    exact hr.const_mul c

#print axioms addNear
#print axioms scaleNear
#print axioms cont
#print axioms limit
end Recipe
end WyattYM.Selection
