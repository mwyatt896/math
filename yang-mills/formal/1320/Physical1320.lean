import Pair1308
set_option autoImplicit false
noncomputable section
open YangMills YangMills.Wilson YangMills.Wilson.ObservablePhases MeasureTheory Filter
open scoped Topology InnerProductSpace
namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g)

def points1320 (v : ObservablePhases.Word A.C) : Points v.length :=
  WithLp.toLp 2 (fun i : Fin v.length => (v.get i).1)

def ordered1320 (v : ObservablePhases.Word A.C) :=
  StrictMono (fun i => time (A.points1320 v i))

def wave1320 (v : ObservablePhases.Word A.C) (i : A.T.Character) :=
  let x := A.points1320 v
  let t := fun j : Fin v.length => A.T.project (v.get j).2
  (A.sectors.source i).wave v.length (Hierarchy.imaginaryTimes x) (Hierarchy.spatialPoints x)
    (fun j => A.T.toLabel (t j).1 (t j).2)

theorem orderedWave1320 (v : ObservablePhases.Word A.C) (h : A.ordered1320 v) (i : A.T.Character) :
    A.wave1320 v i = read A.T (some i) v :=
  (A.sectors.source i).euclidean _ (fun j => A.T.project (v.get j).2) _ h

theorem mixture1320 (v : ObservablePhases.Word A.C) (h : A.ordered1320 v) :
    Continuous (A.wave1320 v) ∧
      (∫ i, (A.wave1320 v i).re ∂A.T.phaseMeasure) = (read A.T none v).re := by
  letI : IsProbabilityMeasure A.T.phaseMeasure := A.limit.reconstruction.normalized
  have sep : A.points1320 v ∈ separated v.length := by
    change Function.Injective (fun j : Fin v.length => (v.get j).1)
    intro i j e
    exact h.injective (congrArg time e)
  have c : Continuous (A.wave1320 v) := by
    rw [funext (A.orderedWave1320 v h)]
    exact A.limit.reconstruction.characterContinuity _ _ sep
  refine ⟨c,?_⟩
  have e : (∫ i, (A.wave1320 v i).re ∂A.T.phaseMeasure) =
      (∫ i, A.wave1320 v i ∂A.T.phaseMeasure).re :=
    integral_re (c.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))
  rw [e,funext (A.orderedWave1320 v h)]
  exact congrArg Complex.re (A.limit.reconstruction.mixture (fun j => A.T.project (v.get j).2) _ sep)

theorem wavePair1320 {S : A.Family} (pos : ∀ x, (S x).IsPositive)
    (z : ∀ x, A.space x) (w : SeparatedWord A.C)
    (hc : ∀ d : ℕ, Continuous (fun x => (⟪(S x ^ d) (z x),z x⟫_ℂ).re))
    {q : ℝ}
    (tests : ∀ ε : ℝ, 0 < ε → ∃ C : ℝ, ∀ k : ℕ, ∃ n, k ≤ n ∧
      ∃ c : ℝ, 0 < c ∧ A.Pair1308 w n (c*((C+ε*n)*(q^2)^n)) ∧
      A.ordered1320 (A.sites1308 w n) ∧ A.ordered1320 (A.sites1308 w (n+1)) ∧
      ∀ᵐ i ∂A.T.phaseMeasure, c*((⟪(S i ^ (2*n)) (z i),z i⟫_ℂ).re -
        (⟪(S i ^ (2*(n+1))) (z i),z i⟫_ℂ).re) ≤
        (A.wave1320 (A.sites1308 w n) i).re - (A.wave1320 (A.sites1308 w (n+1)) i).re) :
    A.Two1308 S z q := by
  letI : IsProbabilityMeasure A.T.phaseMeasure := A.limit.reconstruction.normalized
  apply A.pairBridge1308 pos z w hc
  intro ε he
  obtain ⟨C,hC⟩ := tests ε he
  refine ⟨C,fun k => ?_⟩
  obtain ⟨n,hn,c,cp,p,ord,ord',test⟩ := hC k
  refine ⟨n,hn,c,cp,p,?_⟩
  obtain ⟨c₁,m₁⟩ := A.mixture1320 _ ord
  obtain ⟨c₂,m₂⟩ := A.mixture1320 _ ord'
  have int (d : ℕ) := (hc d).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
    (μ:=A.T.phaseMeasure)
  have h₁ := (Complex.continuous_re.comp c₁).integrable_of_hasCompactSupport
    (HasCompactSupport.of_compactSpace _) (μ:=A.T.phaseMeasure)
  have h₂ := (Complex.continuous_re.comp c₂).integrable_of_hasCompactSupport
    (HasCompactSupport.of_compactSpace _) (μ:=A.T.phaseMeasure)
  unfold value1308 avg1272
  rw [← m₁,← m₂,← integral_sub (int _) (int _),← integral_const_mul]
  simp only [Function.comp_def] at h₁ h₂
  rw [← integral_sub h₁ h₂]
  exact integral_mono_ae (((int _).sub (int _)).const_mul c) (h₁.sub h₂) test

#print axioms orderedWave1320
#print axioms mixture1320
#print axioms wavePair1320
end WyattYM.Selection
