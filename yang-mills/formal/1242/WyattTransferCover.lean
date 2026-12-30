import WyattTransferBand

noncomputable section
open MeasureTheory YangMills WyattYM
open scoped InnerProductSpace
namespace WyattTransfer

theorem cover {m : ℝ} {p : Spacetime} (hp : time p ∈ Set.Ioo 0 m) :
    ∃ j : ℕ, p ∈ band (m / 2^j) := by
  have t := hp.1
  have hi := hp.2
  obtain ⟨k,lo,up⟩ := exists_nat_pow_near ((one_le_div t).mpr hi.le) (by norm_num : (1:ℝ) < 2)
  have a := (le_div_iff₀ t).mp lo
  have b := (div_lt_iff₀ t).mp up
  cases k with
  | zero =>
    refine ⟨0, ?_, by simpa using hi⟩
    norm_num at b ⊢
    linarith
  | succ j =>
    have hpos : (0:ℝ) < 2^j := by positivity
    rw [pow_succ] at a
    rw [pow_succ, pow_succ] at b
    refine ⟨j,?_,?_⟩
    · rw [div_lt_iff₀ (by norm_num : (0:ℝ)<4), div_lt_iff₀ hpos]
      linarith only [b]
    · rw [lt_div_iff₀ hpos]
      linarith only [a,mul_pos hpos t]

variable {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    [CompleteSpace E] [NormedAddCommGroup F] [InnerProductSpace ℝ F] {T : E →L[ℂ] E}

/-- Every nonzero state in the open energy window pays strictly less
than the stated price. Unlike an eigenfunction proof this includes
continuous spectrum. The predictor is a scalar multiple of this very state. -/
theorem bandBound (D : YMSectorPVM.Data Spacetime E)
    (hp : ∀ x, ∀ᵐ p ∂D.diagonal x, 0 ≤ time p) {h s : ℝ} (hh : 0 < h) (hs : 0 < s)
    (hT : T.IsPositive)
    (law : ∀ x (n : ℕ), (∫ p, Real.exp (-h*time p)^n ∂D.diagonal x) = (⟪(T^n) x,x⟫_ℂ).re)
    (H : Histories T F) (x : E) (hx : x ≠ 0) (wherein : ∀ᵐ p ∂D.diagonal x, p ∈ band s) :
    (∑ c, (H.history x c).price^2) < 32 * Real.tanh (h*s) * ‖x‖^2 := by
  let q := Real.exp (-(h*s))
  let d := q/(1+q^2)
  have qpos := Real.exp_pos (-(h*s))
  have qlt : q < 1 := Real.exp_lt_one_iff.mpr (neg_lt_zero.mpr (mul_pos hh hs))
  have b := moments D hp hh hT law x hx wherein
  have e : err T x ((d:ℂ) • x) < Real.tanh (h*s)*‖x‖^2 := by
    rw [endpoint,← tanhFormula]
    exact scalarBand qpos qlt b.1 b.2
  have price := WyattColor.eight (H.history x) (fun c => H.sees x c ((d:ℂ) • x))
  rw [H.identity] at price
  linarith only [price,e]

theorem union (D : YMSectorPVM.Data Spacetime E) {m : ℝ}
    (zero : ∀ j : ℕ, D.projection (band (m / 2^j)) = 0) :
    D.projection {p | time p ∈ Set.Ioo 0 m} = 0 := by
  ext x
  apply (YMSectorPVM.zeroMass D (timeContinuous.measurable measurableSet_Ioo) x).mp
  have h : ∀ j : ℕ, D.diagonal x (band (m / 2^j)) = 0 := fun j =>
    (YMSectorPVM.zeroMass D (bandMeasurable _) x).mpr (by rw [zero j];rfl)
  apply measure_mono_null _ (measure_iUnion_null h)
  intro p hp
  exact Set.mem_iUnion.mpr (cover hp)


/-- One costly projected witness per occupied dyadic window suffices.
The required price threshold tends to zero with the window. -/
theorem narrow {g : GaugeGroup} (A : Selection g) {h m : ℝ} (hh : 0 < h) (hm : 0 < m)
    {S : A.T.H.Operator} (sp : S.IsPositive)
    (law : ∀ x (n : ℕ), (∫ p, Real.exp (-h*time p)^n ∂A.T.theory.energyMomentum.diagonal x) = (⟪(S^n) x,x⟫_ℂ).re)
    (H : Histories S F)
    (test : ∀ j : ℕ, let s := m / 2^j
                     let P := A.T.theory.energyMomentum.projection (band s)
                     P ≠ 0 → ∃ w, P w ≠ 0 ∧
                       32 * Real.tanh (h*s) * ‖P w‖^2 ≤ ∑ i, (H.history (P w) i).price^2) :
    A.T.theory.energyMomentum.projection {p | time p ∈ Set.Ioo 0 m} = 0 := by
  let D := resolution A.T.theory.energyMomentum
  have hp := YMSectorPVM.support D forwardCone coneMeasurable
    A.limit.reconstruction.axioms.w0.positiveEnergy time nonneg
  apply union D (m:=m)
  intro j
  by_contra v
  obtain ⟨w,nz,low⟩ := test j v
  exact (bandBound D hp hh (show 0 < m / 2^j by positivity) sp law H _ nz
    (YMSectorPVM.localized D (bandMeasurable _) w)).not_ge low

#print axioms cover
#print axioms bandBound
#print axioms union
#print axioms narrow
end WyattTransfer
