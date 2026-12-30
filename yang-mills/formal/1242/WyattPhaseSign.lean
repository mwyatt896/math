import WyattPhaseRead
/- Testing a phase inequality by squared polynomial weights. The test
retains the exact coefficients of each recipe. Its positivity concerns
the real part of a linear combination, not the sign of each term. -/
set_option autoImplicit false
noncomputable section
open YangMills YangMills.Wilson YangMills.Wilson.ObservablePhases MeasureTheory Filter
open scoped Topology
namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g)

namespace Recipe
variable {A}

def FinitePositive (r : A.Recipe) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∀ᶠ n : ℕ in atTop, ∃ X : Cutoff, Samples n r X ∧
    ∀ᶠ j : ℕ in atTop, ∀ᶠ N : ℕ in atTop,
      ‖X N j - r.observe n‖ < ε ∧ -ε ≤ (X N j).re

theorem finiteIff (r : A.Recipe) : r.FinitePositive ↔
    0 ≤ (∫ i, r.phase i ∂A.T.phaseMeasure).re := by
  let z := ∫ i, r.phase i ∂A.T.phaseMeasure
  have lim : Tendsto (fun n => (r.observe n).re) atTop (𝓝 z.re) :=
    Complex.continuous_re.continuousAt.tendsto.comp r.limit
  constructor
  · intro h
    change 0 ≤ z.re
    by_contra! bad
    have neg : z.re < -2 * (-z.re/3) := by linarith
    obtain ⟨n,⟨X,_,late⟩,neg⟩ := ((h _ (by linarith : 0 < -z.re/3)).and
      (lim.eventually (gt_mem_nhds neg))).exists
    obtain ⟨j,hj⟩ := late.exists
    obtain ⟨N,d,hN⟩ := hj.exists
    have t := (Complex.re_le_norm _).trans_lt d
    rw [Complex.sub_re] at t
    linarith
  intro lower ε he
  have lo : -(ε/2) < z.re := lt_of_lt_of_le (by linarith) lower
  filter_upwards [r.prepare,lim.eventually (lt_mem_nhds lo)] with n hn hn'
  obtain ⟨X,hX,h⟩ := hn _ (half_pos he)
  refine ⟨X,hX,?_⟩
  filter_upwards [h] with j hj
  filter_upwards [hj] with N d
  refine ⟨d.trans (half_lt_self he),?_⟩
  rw [norm_sub_rev] at d
  have t := (Complex.re_le_norm _).trans_lt d
  rw [Complex.sub_re] at t
  linarith

#print axioms finiteIff
end Recipe

theorem weightedPoly (p f : C(A.T.Character,ℂ)) (hp : p ∈ A.polys) (hf : f ∈ A.polys) :
    ∃ r : A.Recipe, ∀ x, r.phase x = (‖p x‖^2 : ℂ) * f x := by
  have hs : star p ∈ A.polys := star_mem hp
  obtain ⟨r,hr⟩ := A.compile _ (A.polys.mul_mem (A.polys.mul_mem hp hs) hf)
  refine ⟨r,fun x => ?_⟩
  rw [hr]
  change p x * star (p x) * f x = _
  rw [Complex.star_def,Complex.mul_conj,Complex.normSq_eq_norm_sq]
  simp

theorem phaseSign (f : C(A.T.Character,ℂ)) (hf : f ∈ A.polys) :
    (∀ x, 0 ≤ (f x).re) ↔
    ∀ p ∈ A.polys, (∫ i, ‖p i‖^2 ∂A.T.phaseMeasure) = 1 →
      ∃ r : A.Recipe, (∀ i, r.phase i = (‖p i‖^2 : ℂ) * f i) ∧ r.FinitePositive := by
  letI : IsProbabilityMeasure A.T.phaseMeasure := A.limit.reconstruction.normalized
  letI : A.T.phaseMeasure.IsOpenPosMeasure := A.limit.reconstruction.fullSupport
  constructor
  · intro pos p hp _
    obtain ⟨r,hr⟩ := A.weightedPoly p f hp hf
    refine ⟨r,hr,r.finiteIff.mpr ?_⟩
    have inte : Integrable r.phase A.T.phaseMeasure :=
      r.cont.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
    have eq : (∫ i, (r.phase i).re ∂A.T.phaseMeasure) =
        (∫ i, r.phase i ∂A.T.phaseMeasure).re := integral_re inte
    rw [← eq]
    apply integral_nonneg
    intro x
    change 0 ≤ (r.phase x).re
    rw [hr,← Complex.ofReal_pow,Complex.re_ofReal_mul]
    exact mul_nonneg (sq_nonneg _) (pos x)
  intro all x
  by_contra! bad
  have h : 0 < -(f x).re := neg_pos.mpr bad
  obtain ⟨p,hp,unit,est⟩ := phaseFilter A.T.phaseMeasure A.polys A.polyDense x
    (fun _ : Fin 1 => f) h
  obtain ⟨r,hr,ok⟩ := all p hp unit
  have nonneg := r.finiteIff.mp ok
  simp only [hr] at nonneg
  have t := (Complex.re_le_norm _).trans_lt (est 0)
  rw [Complex.sub_re] at t
  linarith only [t,nonneg]

#print axioms weightedPoly
#print axioms phaseSign
end WyattYM.Selection
