import WyattPassage

/- How much information do the three Gram tests alone carry?
The projection is in the finite Wilson L² space and uses precisely
the two recorded endpoint slices. No identification of f with z
is built into the algebra here. -/
set_option autoImplicit false
noncomputable section
open YangMills MeasureTheory WyattYM.Scale WyattColor.Erasure WyattTransfer
open scoped InnerProductSpace
namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g) {N j : ℕ}

def endProject (f : Field A N j) : Field A N j :=
  (condExpL2 ℝ ℝ (ambient (g:=g) (ends A N j)) f).val

def endFraction (f : Field A N j) : ℝ := ‖A.endProject f‖^2 / ‖f‖^2

def gramDemand (S : A.T.H.Operator) (z : A.T.H.carrier) : ℝ :=
  2*(‖S z‖^2 + ‖S (S z)‖^2) / ‖z + S (S z)‖^2

theorem endRead (f : Field A N j) :
    AEStronglyMeasurable[record g (ends A N j)] (A.endProject f) (law A N j) :=
  aestronglyMeasurable_condExpL2 (𝕜:=ℝ) (ambient _) f

theorem endSMul (f : Field A N j) (a : ℝ) :
    A.endProject (a • f) = a • A.endProject f := by
  unfold endProject
  rw [map_smul]
  rfl

theorem endInner (f y : Field A N j)
    (read : AEStronglyMeasurable[record g (ends A N j)] y (law A N j)) :
    ⟪f,y⟫_ℝ = ⟪A.endProject f,y⟫_ℝ := by
  have h : ⟪y,f - A.endProject f⟫_ℝ = 0 := ortho (ambient _) f y read
  rw [real_inner_comm,inner_sub_left] at h
  exact sub_eq_zero.mp h

theorem fractionOfFloor {η : ℝ} (f : Field A N j) (hf : f ≠ 0)
    (floor : η * ‖f‖^2 ≤ energy (loss A N j f)) :
    A.endFraction f ≤ 1 - η/8 := by
  have h := floor.trans (endpoint A N j f (A.endProject f) (A.endRead f))
  rw [norm_sub_sq_real,A.endInner f _ (A.endRead f),real_inner_self_eq_norm_sq] at h
  exact (div_le_iff₀ (pow_pos (norm_pos_iff.mpr hf) 2)).mpr (by linarith only [h])

variable {S : A.T.H.Operator} {z : A.T.H.carrier}

theorem crossValue (sp : S.IsPositive) (z : A.T.H.carrier) :
    2*(⟪S (z + S (S z)), S z⟫_ℂ).re = 2*(‖S z‖^2 + ‖S (S z)‖^2) := by
  rw [sp.inner_left_eq_inner_right, inner_add_left,
    ← sp.inner_left_eq_inner_right z (S z), Complex.add_re,
    norm_sq_eq_re_inner (𝕜 := ℂ) (S z), norm_sq_eq_re_inner (𝕜 := ℂ) (S (S z))]
  rfl

theorem gramLower (sp : S.IsPositive) {ε : ℝ} {f y : Field A N j}
    (h : A.GramPair S z ε N j f y) :
    2*(‖S z‖^2 + ‖S (S z)‖^2) - 3*ε ≤ ‖A.endProject f‖^2 := by
  have low := h.cross
  rw [A.crossValue sp, A.endInner f y h.read] at low
  have nonneg := sq_nonneg ‖A.endProject f - y‖
  rw [norm_sub_sq_real] at nonneg
  linarith only [nonneg,h.edge,low]

theorem fractionOfGram (sp : S.IsPositive) {f y : Field A N j}
    (h : A.GramPair S z 0 N j f y) :
    A.gramDemand S z ≤ A.endFraction f := by
  have mid := sub_eq_zero.mp (abs_nonpos_iff.mp h.mid)
  unfold gramDemand endFraction
  rw [mid]
  exact div_le_div_of_nonneg_right (by linarith only [A.gramLower sp h]) (sq_nonneg _)

/-- After fixing the middle norm, scale the endpoint projection so
the cross comparison is exact. The zero-target case is included. -/
theorem gramOfNorm (sp : S.IsPositive) (f : Field A N j)
    (mid : ‖f‖^2 = ‖z + S (S z)‖^2)
    (edge : 2*(‖S z‖^2 + ‖S (S z)‖^2) ≤ ‖A.endProject f‖^2) :
    ∃ y, A.GramPair S z 0 N j f y := by
  let b := 2*(‖S z‖^2 + ‖S (S z)‖^2)
  let d := ‖A.endProject f‖^2
  let t := b / d
  have hb : 0 ≤ b := by unfold b; positivity
  have hd : b ≤ d := edge
  have h0 : 0 ≤ t := div_nonneg hb (hb.trans hd)
  have eq : t * d = b := by
    rcases (hb.trans hd).eq_or_lt with e|e
    · rw [← e,mul_zero]
      exact le_antisymm hb (hd.trans e.ge)
    · exact div_mul_cancel₀ _ e.ne'
  have bound : t ≤ 1 := by
    rcases (hb.trans hd).eq_or_lt with e|e
    · simp [t,← e]
    · exact (div_le_one e).mpr hd
  refine ⟨t • A.endProject f, ?_, by simp [mid], ?_, ?_⟩
  · rw [← A.endSMul]
    exact A.endRead _
  · rw [add_zero,norm_smul,mul_pow,Real.norm_eq_abs,sq_abs]
    change t^2 * d ≤ b
    rw [sq,mul_assoc,eq]
    exact mul_le_of_le_one_left hb bound
  · rw [add_zero,A.crossValue sp,real_inner_smul_right,
      A.endInner f _ (A.endRead f), real_inner_self_eq_norm_sq]
    exact eq.ge

theorem approxOfNorm (sp : S.IsPositive) (f : Field A N j)
    (mid : ‖f‖^2 = ‖z + S (S z)‖^2) {ε : ℝ} (he : 0 ≤ ε)
    (edge : 2*(‖S z‖^2 + ‖S (S z)‖^2) ≤ ‖A.endProject f‖^2 + ε) :
    ∃ y, A.GramPair S z ε N j f y := by
  rcases le_total (2*(‖S z‖^2 + ‖S (S z)‖^2)) (‖A.endProject f‖^2) with lo|hi
  · obtain ⟨y,h⟩ := A.gramOfNorm sp f mid lo
    exact ⟨y,h.read,h.mid.trans he,h.edge.trans (by gcongr),h.cross.trans (by gcongr)⟩
  · refine ⟨_,A.endRead f,by simpa [mid] using he,hi.trans (le_add_of_nonneg_right he),?_⟩
    rw [A.crossValue sp,A.endInner f _ (A.endRead f),real_inner_self_eq_norm_sq]
    exact edge

theorem demandNormPos (sp : S.IsPositive) (hz : z ≠ 0) : 0 < ‖z+S (S z)‖^2 := by
  rw [expand sp]
  have := norm_pos_iff.mpr hz
  positivity

/-- The finite witness may be completely unrelated to the chosen test z.
Within a class closed under nonnegative scaling, the squared projection
fraction alone suffices to fit the one-sided Gram comparisons. -/
theorem approxOfFraction (sp : S.IsPositive) {V : A.Tests}
    (f : Field A N j) (hf : f ≠ 0) (ray : ∀ a : ℝ, 0 ≤ a → V N j (a • f))
    {ε : ℝ} (he : 0 ≤ ε) (large : A.gramDemand S z ≤ A.endFraction f + ε) :
    ∃ x y, V N j x ∧ A.GramPair S z (ε * ‖z+S (S z)‖^2) N j x y := by
  let a := ‖z+S (S z)‖ / ‖f‖
  have n : 0 < ‖f‖ := norm_pos_iff.mpr hf
  have ha : 0 ≤ a := by unfold a; positivity
  have mid : ‖a • f‖^2 = ‖z + S (S z)‖^2 := by
    rw [norm_smul,Real.norm_eq_abs,abs_of_nonneg ha,show a * ‖f‖ = ‖z+S (S z)‖ from
      div_mul_cancel₀ _ n.ne']
  have edge : 2*(‖S z‖^2 + ‖S (S z)‖^2) ≤ ‖A.endProject (a • f)‖^2 + ε * ‖z+S (S z)‖^2 := by
    by_cases zero : z = 0
    · simp [zero]
    have pos := A.demandNormPos sp zero
    have lo := (div_le_iff₀ pos).mp large
    rw [A.endSMul,norm_smul,Real.norm_eq_abs,mul_pow,sq_abs]
    unfold endFraction at lo
    unfold a
    rw [div_pow]
    exact lo.trans_eq (by ring)
  obtain ⟨y,h⟩ := A.approxOfNorm sp _ mid (mul_nonneg he (sq_nonneg _)) edge
  exact ⟨_,y,ray a ha,h⟩

theorem gramOfFraction (sp : S.IsPositive) {V : A.Tests}
    (f : Field A N j) (hf : f ≠ 0) (ray : ∀ a : ℝ, 0 ≤ a → V N j (a • f))
    (large : A.gramDemand S z ≤ A.endFraction f) :
    ∃ x y, V N j x ∧ A.GramPair S z 0 N j x y := by
  simpa only [zero_mul] using
    A.approxOfFraction sp f hf ray le_rfl (large.trans_eq (add_zero _).symm)

/-- Approximate matching already forces a large endpoint projection.
The loss in the numerator is at most four times the Gram tolerance. -/
theorem fractionOfApprox (sp : S.IsPositive) {ε : ℝ} {f y : Field A N j}
    (h : A.GramPair S z ε N j f y) (small : ε < ‖z+S (S z)‖^2) :
    f ≠ 0 ∧ A.gramDemand S z ≤ A.endFraction f + 4*ε/‖z+S (S z)‖^2 := by
  obtain ⟨lo,hi⟩ := abs_le.mp h.mid
  have he := (abs_nonneg _).trans h.mid
  have pos : 0 < ‖f‖^2 := by linarith only [lo,small]
  have hf : f ≠ 0 := by intro e; simp [e] at pos
  have cap : A.endFraction f ≤ 1 := by
    have h0 : (0:ℝ) * ‖f‖^2 ≤ energy (loss A N j f) := by
      rw [zero_mul]
      exact Finset.sum_nonneg fun _ _ => sq_nonneg _
    simpa using A.fractionOfFloor f hf h0
  have h0 : 0 ≤ A.endFraction f := div_nonneg (sq_nonneg _) pos.le
  have eq : A.endFraction f * ‖f‖^2 = ‖A.endProject f‖^2 := div_mul_cancel₀ _ pos.ne'
  refine ⟨hf,(div_le_iff₀ (he.trans_lt small)).mpr ?_⟩
  rw [add_mul,div_mul_cancel₀ _ (he.trans_lt small).ne']
  linarith only [A.gramLower sp h,eq,mul_le_mul_of_nonneg_left hi h0,
    mul_le_of_le_one_left he cap]

/-- Equivalent unlabelled version of Matches. The finite signal only needs
a large endpoint fraction. Its identity need have no relation to z. -/
def FractionMatches (S : A.T.H.Operator) (V : A.Tests) : Prop :=
  ∀ z, A.vacuumPerp z → z ≠ 0 → ∀ ε : ℝ, 0 < ε → ∀ b : ℕ,
    ∃ j, b ≤ j ∧ ∀ k : ℕ, ∃ N, k ≤ N ∧ ∃ f : Field A N j, V N j f ∧ f ≠ 0 ∧
      A.gramDemand S z ≤ A.endFraction f + ε

theorem matchesIffFractions (sp : S.IsPositive) {V : A.Tests}
    (zero : ∀ N j, V N j 0)
    (ray : ∀ N j f, V N j f → ∀ a : ℝ, 0 ≤ a → V N j (a • f)) :
    A.Matches S V ↔ A.FractionMatches S V := by
  constructor
  · intro h z hz hn ε he b
    have pos := A.demandNormPos sp hn
    let u := ‖z+S (S z)‖^2
    have hu : 0 < u := pos
    let δ := min (u/2) (ε*u/4)
    have hd : 0 < δ := lt_min (by positivity) (by positivity)
    have small : δ < u := (min_le_left _ _).trans_lt (half_lt_self hu)
    have cost : 4*δ / u ≤ ε := (div_le_iff₀ hu).mpr (by
      linarith only [show δ ≤ ε*u/4 from min_le_right _ _])
    obtain ⟨j,hj,later⟩ := h z hz δ hd b
    refine ⟨j,hj,fun k => ?_⟩
    obtain ⟨N,hN,f,y,hf,pair⟩ := later k
    obtain ⟨ne,large⟩ := A.fractionOfApprox sp pair small
    exact ⟨N,hN,f,hf,ne,large.trans (add_le_add_right cost _)⟩
  · intro h z hz ε he b
    by_cases hn : z = 0
    · subst z
      refine ⟨b,le_rfl,fun k => ?_⟩
      obtain ⟨y,hpair⟩ := A.approxOfNorm (z:=0) sp (0 : Field A k b)
        (by simp) he.le (by simp; positivity)
      exact ⟨k,le_rfl,0,y,zero _ _,hpair⟩
    have pos := A.demandNormPos sp hn
    obtain ⟨j,hj,later⟩ := h z hz hn _ (div_pos he pos) b
    refine ⟨j,hj,fun k => ?_⟩
    obtain ⟨N,hN,f,hf,ne,large⟩ := later k
    refine ⟨N,hN,?_⟩
    simpa only [div_mul_cancel₀ _ pos.ne'] using
      A.approxOfFraction sp f ne (ray _ _ _ hf) (div_pos he pos).le large

/-- An explicit obstruction to fitting even approximate Gram moments.
For a nonzero z the left side is the excess of gramDemand over the
erasure ceiling, multiplied by the target middle norm squared. -/
theorem gramCost (sp : S.IsPositive) {ε η : ℝ} (hi : η ≤ 8)
    {f y : Field A N j} (h : A.GramPair S z ε N j f y)
    (floor : η * ‖f‖^2 ≤ energy (loss A N j f)) :
    2*(‖S z‖^2 + ‖S (S z)‖^2) - (1 - η/8)*‖z+S (S z)‖^2 ≤ (4 - η/8)*ε := by
  have bound := floor.trans (endpoint A N j f (A.endProject f) (A.endRead f))
  rw [norm_sub_sq_real,A.endInner f _ (A.endRead f),real_inner_self_eq_norm_sq] at bound
  have size := mul_le_mul_of_nonneg_left (abs_le.mp h.mid).2 (sub_nonneg.mpr hi)
  linarith only [size,bound,A.gramLower sp h]

#print axioms gramCost
#print axioms approxOfNorm
#print axioms demandNormPos
#print axioms approxOfFraction
#print axioms fractionOfApprox
#print axioms matchesIffFractions
#print axioms endRead
#print axioms endSMul
#print axioms endInner
#print axioms fractionOfFloor
#print axioms crossValue
#print axioms gramLower
#print axioms fractionOfGram
#print axioms gramOfNorm
#print axioms gramOfFraction
end WyattYM.Selection
