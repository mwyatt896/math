import WyattDensePassage

/- Exact elimination of the finite endpoint predictor. -/
set_option autoImplicit false
noncomputable section
open YangMills MeasureTheory WyattYM.Scale WyattColor.Erasure
open scoped InnerProductSpace

namespace WyattEndpoint
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

theorem optimize (K : Submodule ℝ E) (f p : E) (hp : p ∈ K)
    (orth : ∀ y ∈ K, ⟪y,f-p⟫_ℝ = 0) (u v : ℝ) (hv : 0 < v) :
    (∃ y ∈ K, ‖y‖^2 ≤ v ∧ u ≤ ⟪f,y⟫_ℝ) ↔ (max u 0)^2 / v ≤ ‖p‖^2 := by
  have ip (y : E) (hy : y ∈ K) : ⟪f,y⟫_ℝ = ⟪p,y⟫_ℝ := by
    have h := orth y hy
    rw [real_inner_comm,inner_sub_left] at h
    exact sub_eq_zero.mp h
  have den : (‖p‖ * Real.sqrt v)^2 = ‖p‖^2*v := by
    rw [mul_pow, Real.sq_sqrt hv.le]
  rw [div_le_iff₀ hv, ← den]
  constructor
  · rintro ⟨y,hy,yn,fy⟩
    rw [ip y hy] at fy
    have bn : ‖y‖ ≤ Real.sqrt v := Real.le_sqrt_of_sq_le yn
    have bound := fy.trans ((real_inner_le_norm p y).trans
      (mul_le_mul_of_nonneg_left bn (norm_nonneg p)))
    exact pow_le_pow_left₀ (le_max_right _ _) (max_le bound (by positivity)) 2
  · intro h
    have hu : u ≤ ‖p‖ * Real.sqrt v :=
      (le_max_left u 0).trans (le_of_sq_le_sq h (by positivity))
    by_cases hn : ‖p‖ = 0
    · refine ⟨0,K.zero_mem,by simpa using hv.le,?_⟩
      simpa [hn] using hu
    let c := Real.sqrt v / ‖p‖
    have hc : 0 ≤ c := div_nonneg (Real.sqrt_nonneg _) (norm_nonneg _)
    have cn : c * ‖p‖ = Real.sqrt v := div_mul_cancel₀ _ hn
    have hy := K.smul_mem c hp
    refine ⟨c • p,hy,?_,?_⟩
    · rw [norm_smul,Real.norm_eq_abs,abs_of_nonneg hc,cn,Real.sq_sqrt hv.le]
    · rw [ip _ hy,real_inner_smul_right,real_inner_self_eq_norm_sq,sq,
        ← mul_assoc,cn,mul_comm]
      exact hu
#print axioms optimize

theorem criterion {Ω : Type*} {m m₀ : MeasurableSpace Ω} {μ : Measure Ω}
    (le : m ≤ m₀) (f : Lp ℝ 2 μ) (H ε : ℝ) (h : 0 ≤ H) (e : 0 < ε) :
    (∃ y : Lp ℝ 2 μ, AEStronglyMeasurable[m] y μ ∧ ‖y‖^2 ≤ H+ε ∧ H ≤ ⟪f,y⟫_ℝ + ε) ↔
      (max (H-ε) 0)^2 / (H+ε) ≤ ‖(condExpL2 ℝ ℝ le f).val‖^2 := by
  haveI : Fact (m ≤ m₀) := ⟨le⟩
  rw [← optimize (lpMeas ℝ ℝ m 2 μ) f _ (condExpL2 ℝ ℝ le f).property
    (fun y hy => ortho le f y (mem_lpMeas_iff_aestronglyMeasurable.mp hy)) _ _ (by linarith)]
  simp only [mem_lpMeas_iff_aestronglyMeasurable,sub_le_iff_le_add]
#print axioms criterion
end WyattEndpoint

namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g)

def target (S : A.T.H.Operator) (z : A.T.H.carrier) :=
  2*(‖S z‖^2 + ‖S (S z)‖^2)

theorem crossTarget {S : A.T.H.Operator} (sp : S.IsPositive) (z : A.T.H.carrier) :
    2*(⟪S (z + S (S z)), S z⟫_ℂ).re = A.target S z := by
  unfold target
  rw [sp.inner_left_eq_inner_right, inner_add_left,
    ← sp.inner_left_eq_inner_right z (S z), Complex.add_re]
  rw [norm_sq_eq_re_inner (𝕜 := ℂ) (S z),norm_sq_eq_re_inner (𝕜 := ℂ) (S (S z))]
  rfl

def Projected (S : A.T.H.Operator) (z : A.T.H.carrier) (ε : ℝ)
    (N j : ℕ) (f : Field A N j) : Prop :=
  |‖f‖^2 - ‖z + S (S z)‖^2| ≤ ε ∧
  (max (A.target S z - ε) 0)^2 / (A.target S z + ε) ≤
    ‖(condExpL2 ℝ ℝ (ambient (g:=g) (ends A N j)) f).val‖^2

theorem eliminate {S : A.T.H.Operator} (sp : S.IsPositive) (z : A.T.H.carrier)
    (ε : ℝ) (he : 0 < ε) (N j : ℕ) (f : Field A N j) :
    (∃ y, A.GramPair S z ε N j f y) ↔ A.Projected S z ε N j f := by
  unfold Projected
  rw [← WyattEndpoint.criterion _ f (A.target S z) ε (by unfold target; positivity) he]
  constructor
  · rintro ⟨y,h⟩
    exact ⟨h.mid, y, h.read, h.edge,(A.crossTarget sp z).symm.le.trans h.cross⟩
  · rintro ⟨mid,y,read,edge,cross⟩
    exact ⟨y,read,mid,edge,(A.crossTarget sp z).le.trans cross⟩

def ProjectedWords (S : A.T.H.Operator) (V : A.Tests) : Prop :=
  ∀ z ∈ A.wordCore, ∀ ε : ℝ, 0 < ε → ∀ b : ℕ,
    ∃ j, b ≤ j ∧ ∀ k : ℕ, ∃ N, k ≤ N ∧ ∃ f : Field A N j, V N j f ∧
      A.Projected S z ε N j f

theorem projected_iff {S : A.T.H.Operator} (sp : S.IsPositive) (V : A.Tests) :
    A.ProjectedWords S V ↔ A.WordMatches S V := by
  constructor
  · intro test z hz ε he b
    obtain ⟨j,hj,h⟩ := test z hz ε he b
    refine ⟨j,hj,fun k => ?_⟩
    obtain ⟨N,hN,f,v,t⟩ := h k
    obtain ⟨y,yh⟩ := (A.eliminate sp z ε he N j f).mpr t
    exact ⟨N,hN,f,y,v,yh⟩
  · intro test z hz ε he b
    obtain ⟨j,hj,h⟩ := test z hz ε he b
    refine ⟨j,hj,fun k => ?_⟩
    obtain ⟨N,hN,f,y,v,t⟩ := h k
    exact ⟨N,hN,f,v,(A.eliminate sp z ε he N j f).mp ⟨y,t⟩⟩

theorem projectedStep :
    ∃ S : A.T.H.Operator, S.IsPositive ∧ (∀ x, ‖S x‖ ≤ ‖x‖) ∧ A.Laplace S ∧
      ∀ (V : A.Tests) (η : ℝ), 0 < η → η < 8 → A.ProjectedWords S V →
        A.Floor V η → A.excluded (Real.artanh (η/8)) := by
  obtain ⟨S,sp,contract,lap,step⟩ := A.wordStep
  exact ⟨S,sp,contract,lap,fun V η hη hu h => step V η hη hu ((A.projected_iff sp V).mp h)⟩

#print axioms crossTarget
#print axioms eliminate
#print axioms projected_iff
#print axioms projectedStep

/-- A whole ray needs one homogeneous comparison. The optimal admissible
squared norm on this ray is M + ε, at the upper end of the tolerance. -/
theorem ray (S : A.T.H.Operator) (z : A.T.H.carrier)
    (ε : ℝ) (he : 0 < ε) (N j : ℕ) (f : Field A N j) (hf : f ≠ 0) :
    (∃ c : ℝ, 0 < c ∧ A.Projected S z ε N j (c • f)) ↔
    (max (A.target S z - ε) 0)^2 / (A.target S z + ε) * ‖f‖^2 ≤
    (‖z + S (S z)‖^2 + ε) * ‖(condExpL2 ℝ ℝ (ambient (g:=g) (ends A N j)) f).val‖^2 := by
  let M := ‖z + S (S z)‖^2
  let D := (max (A.target S z - ε) 0)^2 / (A.target S z + ε)
  let P := condExpL2 ℝ ℝ (μ:=law A N j) (ambient (g:=g) (ends A N j))
  have scale (x : Field A N j) (c : ℝ) : ‖c • x‖^2 = c^2 * ‖x‖^2 := by
    rw [norm_smul,mul_pow,Real.norm_eq_abs,sq_abs]
  have scaleP (c : ℝ) : ‖(P (c • f)).val‖^2 = c^2 * ‖(P f).val‖^2 := by
    rw [map_smul]
    exact scale _ c
  change (∃ c : ℝ, 0 < c ∧ |‖c • f‖^2 - M| ≤ ε ∧ D ≤ ‖(P (c • f)).val‖^2) ↔
    D * ‖f‖^2 ≤ (M+ε) * ‖(P f).val‖^2
  constructor
  · rintro ⟨c,_,hm,hd⟩
    rw [scale] at hm
    rw [scaleP] at hd
    have ub : c^2 * ‖f‖^2 ≤ M+ε := by linarith only [(abs_le.mp hm).2]
    calc
      _ ≤ (c^2 * ‖(P f).val‖^2) * ‖f‖^2 :=
        mul_le_mul_of_nonneg_right hd (sq_nonneg _)
      _ = (c^2 * ‖f‖^2) * ‖(P f).val‖^2 := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_right ub (sq_nonneg _)
  · intro h
    have pos := norm_pos_iff.mpr hf
    have mp : 0 < M+ε := add_pos_of_nonneg_of_pos (sq_nonneg _) he
    let c := Real.sqrt (M+ε) / ‖f‖
    have eq : c^2 * ‖f‖^2 = M+ε := by
      rw [← mul_pow,div_mul_cancel₀ _ pos.ne',Real.sq_sqrt mp.le]
    refine ⟨c,div_pos (Real.sqrt_pos.mpr mp) pos,?_,?_⟩
    · rw [scale,eq,add_sub_cancel_left,abs_of_pos he]
    · rw [scaleP]
      apply le_of_mul_le_mul_right _ (pow_pos pos 2)
      rw [mul_right_comm (c^2),eq]
      exact h

#print axioms ray

end WyattYM.Selection

