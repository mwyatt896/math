import YMTorus
import YMContinuumGap
open Filter MeasureTheory
open scoped Topology InnerProductSpace
noncomputable section
namespace YMTorus

/-- The half-period anchor only needs a finite bound C. It need not have
a continuum limit. The full-period comparison has the specified ordered
limit u. All errors may depend on the separation. -/
def Witness (h R C : ℝ) (d : ℕ) (u : ℝ) : Prop :=
  ∃ (order : ℕ → ℕ) (good : ℕ → Prop) (B : ℕ → ℕ → ℂ) (z : ℂ)
    (vol : ℕ → ℝ) (mesh : ℕ → ℕ → ℝ),
    z.re = u ∧ YMCutoff.Ordered order good B z ∧
    Tendsto (fun j => vol (order j)) atTop (𝓝 0) ∧
    (∀ p, good p → Tendsto (fun N => mesh N p) atTop (𝓝 0)) ∧
    ∀ᶠ j in atTop, ∀ᶠ N in atTop, Test h R d C
      (B N (order j)).re (vol (order j) + mesh N (order j))

theorem limit {h R C : ℝ} (hh : 0 < h) {d : ℕ} {u : ℝ}
    (w : Witness h R C d u) : u ≤ 2*C * YMAnchor.rate h R ^ d := by
  obtain ⟨order,good,B,z,vol,mesh,rfl,⟨hg,row,hrow,hz⟩,hv,hm,tests⟩ := w
  have bound : ∀ᶠ j in atTop, (row (order j)).re ≤ 2*C * YMAnchor.rate h R ^ d + vol (order j) := by
    filter_upwards [hg,tests] with j hj test
    have low := Complex.continuous_re.continuousAt.tendsto.comp (hrow (order j) hj)
    have x := le_of_tendsto_of_tendsto low
      (tendsto_const_nhds.add ((hm (order j) hj).const_add (vol (order j))))
      (test.mono (fun _ hx => testBound hh hx))
    simpa only [add_zero] using x
  have y := le_of_tendsto_of_tendsto (Complex.continuous_re.continuousAt.tendsto.comp hz)
    (tendsto_const_nhds.add hv) bound
  simpa only [add_zero] using y

variable {X W P : Type*} [TopologicalSpace X] [MeasurableSpace X] [MeasurableSpace P]
    (μ : Measure X) [Measure.IsOpenPosMeasure μ]
    {H : X → Type*} [∀ x, NormedAddCommGroup (H x)] [∀ x, InnerProductSpace ℂ (H x)]
    [∀ x, CompleteSpace (H x)]

structure Inputs (S : ∀ x, H x →L[ℂ] H x) (h R : ℝ) (v : ∀ x, H x) : Prop where
  normCont : Continuous (fun x => ‖v x‖^2)
  normInt : Integrable (fun x => ‖v x‖^2) μ
  momentCont : ∀ j : ℕ, Continuous (fun x => (⟪((S x)^(2^j : ℕ)) (v x), v x⟫_ℂ).re)
  momentInt : ∀ j : ℕ, Integrable (fun x => (⟪((S x)^(2^j : ℕ)) (v x), v x⟫_ℂ).re) μ
  anchor : ∃ C : ℝ, ∀ j : ℕ, Witness h R C (2^j)
     (∫ x, (⟪((S x)^(2^j : ℕ)) (v x), v x⟫_ℂ).re ∂μ)

omit [Measure.IsOpenPosMeasure μ] [∀ x, CompleteSpace (H x)] in
theorem words {h R : ℝ} (hh : 0 < h) {S : ∀ x, H x →L[ℂ] H x} {v : ∀ x, H x}
    (b : Inputs μ S h R v) : YMReconstruct.WordBounds μ S (YMAnchor.rate h R) v := by
  obtain ⟨C,hC⟩ := b.anchor
  exact ⟨b.normCont,b.normInt,b.momentCont,b.momentInt,2*C,fun j => limit hh (hC j)⟩

/-- Conditional composition. The PVM data, density, regularity, matching of
the limiting moments, initial box test and finite anchor remain inputs. -/
theorem exclusion (D : ∀ x, YMSectorPVM.Data P (H x))
    (cone : Set P) (hc : MeasurableSet cone) (pos : ∀ x, (D x).projection coneᶜ = 0)
    (energy : P → ℝ) (he : Measurable energy) (hp : ∀ p ∈ cone, 0 ≤ energy p)
    {h R : ℝ} (hh : 0 < h) (hr : 0 < R) :
    ∃ S : ∀ x, H x →L[ℂ] H x, (∀ x, (S x).IsPositive) ∧
      (∀ x z, ‖S x z‖ ≤ ‖z‖) ∧
      (∀ x z (n : ℕ), (∫ p, Real.exp (-h * energy p)^n ∂(D x).diagonal z) =
          (⟪((S x)^n) z,z⟫_ℂ).re) ∧
      ∀ word : W → ∀ x, H x,
      (∀ w, Inputs μ S h R (fun y => word w y - S y (word w y))) →
      ∀ x, Dense (Submodule.span ℂ (Set.range (fun w => word w x)) : Set (H x)) →
       0 < Real.log 2 / (16*R) ∧
         (D x).projection {p | energy p ∈ Set.Ioo 0 (Real.log 2 / (16*R))} = 0 := by
  obtain ⟨S,sp,sc,law,crit⟩ := YMContinuumGap.criterion (W:=W) μ D cone hc pos energy he hp hh
  refine ⟨S,sp,sc,law,?_⟩
  intro word tests x span
  obtain ⟨lo,hi,rate⟩ := YMAnchor.rateFacts hh hr
  rw [← rate]
  exact crit _ lo hi word (fun w => words μ hh (tests w)) x span

#print axioms limit
#print axioms words
#print axioms exclusion
end YMTorus
