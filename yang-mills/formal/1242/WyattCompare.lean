import WyattCube
open YangMills MeasureTheory Filter
open scoped Topology InnerProductSpace
noncomputable section
namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g)

theorem compare {R : ℕ+} (D : A.Boxes R) {d : ℕ}
    {U V W u v w} (first : A.Probe U u) (later : A.Probe V v) (fold : A.Probe W w)
    (m : ∀ᶠ i in atTop, ∀ᶠ N in atTop,
      let p := A.order i
      A.Match D d N p (U N p).re (V N p).re ‖W N p‖) :
    v.re ≤ u.re * (YMAnchor.rate 1 R.val)^d := by
  obtain ⟨r,hr,h⟩ := A.ordered first
  obtain ⟨s,hs,k⟩ := A.ordered later
  let q := (YMAnchor.rate 1 R.val)^d
  have fixed (j : ℕ) : v.re ≤ u.re * q + (1/2:ℝ)^j * (1+(‖w‖+2)) := by
    let e := (1/2:ℝ)^j * (1+(‖w‖+2))
    have he : ∀ᶠ i in atTop, (s (A.order i)).re ≤ (r (A.order i)).re * q + e := by
      filter_upwards [hr,hs,m,A.atMesh D d j,A.bounded fold] with i hu hv matching stage bound
      have b : ∀ᶠ N in atTop, (V N (A.order i)).re ≤ (U N (A.order i)).re * q + e := by
        filter_upwards [matching,stage,bound] with N hm hh hf
        exact YMAnchor.compare (by norm_num : (0:ℝ)<1) (YMSameBox.reduce (hh _ _ _ _ hm hf))
      exact le_of_tendsto_of_tendsto (Complex.continuous_re.continuousAt.tendsto.comp hv)
        (((Complex.continuous_re.continuousAt.tendsto.comp hu).mul_const q).add_const e) b
    exact le_of_tendsto_of_tendsto (Complex.continuous_re.continuousAt.tendsto.comp k)
      (((Complex.continuous_re.continuousAt.tendsto.comp h).mul_const q).add_const e) he
  have pow := tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0:ℝ) ≤ 1/2) (by norm_num)
  have last := ge_of_tendsto ((pow.mul_const (1+(‖w‖+2))).const_add (u.re*q))
    (Eventually.of_forall fixed)
  simpa only [zero_mul,add_zero] using last

abbrev Word := List (A.T.labels.carrier × YangMills.TestFunction)
def word (w : A.Word) (x : A.T.Character) : A.space x :=
  ((A.sectors.phaseTheory x).2.fields.vector w).1

theorem dense (x : A.T.Character) :
    Dense (Submodule.span ℂ (Set.range (fun w => A.word w x)) : Set (A.space x)) := by
  have H := (A.sectorAxioms x).w1.domain
  have d := H.denseDomain
  rw [H.cyclicVacuum] at d
  exact d

#print axioms compare
#print axioms dense
end WyattYM.Selection
