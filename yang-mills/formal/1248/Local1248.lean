import WyattDensePassage
import WyattRecoverPairs

/- A relative signed pair test. The witness dictionary is allowed to
differ from the true residuals. All cutoffs use the Wilson law. -/
noncomputable section
set_option autoImplicit false
open scoped RealInnerProductSpace
open YangMills MeasureTheory WyattYM.Scale WyattColor.Erasure Finset
namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g) (N j : ℕ)

def realLoss (c : Color) : Field A N j →L[ℝ] Field A N j :=
  ContinuousLinearMap.id ℝ _ -
    (lpMeas ℝ ℝ (record g (outside A N j (index A j) c
      (Fintype.card (Centers A j)))) 2 (law A N j)).subtypeL.comp
      (condExpL2 ℝ ℝ (ambient _))

theorem realLoss_apply (c : Color) (f : Field A N j) :
    A.realLoss N j c f = loss A N j f c := rfl

variable {I : Type} [Fintype I]

def synth {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (v : I → E) (t : I → ℝ) := ∑ i, t i • v i

theorem synth_pair {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (v w : I → E) (t : I → ℝ) :
    ⟪synth v t,synth w t⟫ = ∑ i, ∑ k, t i * t k * ⟪v i,w k⟫ := by
  unfold synth
  simp_rw [sum_inner,inner_sum,real_inner_smul_left,real_inner_smul_right,mul_assoc]

variable (v : I → Field A N j) (W : Color → I → Field A N j)

def atomLoss (c : Color) (i : I) := A.realLoss N j c (v i)

theorem loss_synth (c : Color) (t : I → ℝ) :
    loss A N j (synth v t) c = synth (A.atomLoss N j v c) t := by
  rw [← realLoss_apply]
  simp only [synth,atomLoss,map_sum,map_smul]

def deficit1248 (η : ℝ) (i k : I) :=
  η * ⟪v i,v k⟫ + ∑ c, (⟪W c i,W c k⟫ - 2*⟪A.atomLoss N j v c i,W c k⟫)

theorem total_deficit1248 (η : ℝ) (t : I → ℝ) :
    (∑ i, ∑ k, t i * t k * A.deficit1248 N j v W η i k) =
    η * ‖synth v t‖^2 + ∑ c, (‖synth (W c) t‖^2 -
      2*⟪loss A N j (synth v t) c,synth (W c) t⟫) := by
  simp_rw [deficit1248,mul_add,mul_sum,sum_add_distrib]
  congr 1
  · rw [← real_inner_self_eq_norm_sq,synth_pair,mul_sum]
    refine sum_congr rfl fun i _ => ?_
    rw [mul_sum]
    exact sum_congr rfl fun k _ => by ring
  · rw [show (∑ i, ∑ k, ∑ c, t i*t k*(⟪W c i,W c k⟫ -
        2*⟪A.atomLoss N j v c i,W c k⟫)) =
        ∑ c, ∑ i, ∑ k, t i*t k*(⟪W c i,W c k⟫ -
        2*⟪A.atomLoss N j v c i,W c k⟫) by
          symm; rw [sum_comm]
          exact sum_congr rfl fun i _ => sum_comm]
    refine sum_congr rfl fun c _ => ?_
    rw [← real_inner_self_eq_norm_sq,loss_synth,synth_pair,synth_pair,
      mul_sum,← sum_sub_distrib]
    refine sum_congr rfl fun i _ => ?_
    rw [mul_sum,← sum_sub_distrib]
    exact sum_congr rfl fun k _ => by ring

def sym1248 (D : I → I → ℝ) (i k : I) := (D i k + D k i)/2

def charge1248 [DecidableEq I] (D : I → I → ℝ) (u : I → ℝ) (i k : I) :=
  if i=k then D i i else |sym1248 D i k| * u k / u i

theorem matrix1248 [DecidableEq I] (D : I → I → ℝ) (u : I → ℝ)
    (hu : ∀ i, 0 < u i) (row : ∀ i, ∑ k, charge1248 D u i k ≤ 0) (t : I → ℝ) :
    (∑ i, ∑ k, t i * t k * D i k) ≤ 0 := by
  have p (i k : I) :
      t i*t k*D i k + t k*t i*D k i ≤
      charge1248 D u i k * (t i)^2 + charge1248 D u k i * (t k)^2 := by
    by_cases h : i = k
    · subst k; rw [charge1248,if_pos rfl]; exact le_of_eq (by ring)
    have s : sym1248 D k i = sym1248 D i k := by unfold sym1248; ring
    rw [charge1248,charge1248,if_neg h,if_neg (Ne.symm h),s]
    have hh : t i*t k*D i k + t k*t i*D k i ≤
          2 * |sym1248 D i k| * |t i| * |t k| := by
      calc
        _ = 2 * sym1248 D i k * t i * t k := by unfold sym1248; ring
        _ ≤ |2 * sym1248 D i k * t i * t k| := le_abs_self _
        _ = _ := by simp only [abs_mul,abs_of_pos (by norm_num : (0:ℝ)<2)]
    simpa only [sq_abs] using WyattRecover.weighted (abs_nonneg _) (hu i) (hu k) hh
  simpa only [zero_mul] using WyattRecover.budget (fun i k => t i*t k*D i k)
    (charge1248 D u) t 0 p row

theorem local1248 [DecidableEq I] (η : ℝ) (u : I → ℝ) (hu : ∀ i, 0 < u i)
    (row : ∀ i, ∑ k, charge1248 (A.deficit1248 N j v W η) u i k ≤ 0) (t : I → ℝ) :
    η * ‖synth v t‖^2 ≤ energy (loss A N j (synth v t)) := by
  have h := matrix1248 _ u hu row t
  rw [A.total_deficit1248] at h
  have h2 : -(∑ c, ‖loss A N j (synth v t) c‖^2) ≤
      ∑ c, (‖synth (W c) t‖^2 - 2*⟪loss A N j (synth v t) c,synth (W c) t⟫) := by
    rw [← sum_neg_distrib]
    refine sum_le_sum fun c _ => ?_
    have pos := sq_nonneg ‖loss A N j (synth v t) c - synth (W c) t‖
    rw [norm_sub_sq_real] at pos
    linarith only [pos]
  unfold energy
  linarith only [h,h2]

def pairBudget1248 (V : A.Tests) (η : ℝ) : Prop :=
  ∃ b : ℕ, ∀ j, b ≤ j → ∃ k : ℕ, ∀ N, k ≤ N →
    ∃ (n : ℕ) (v : Fin n → Field A N j) (W : Color → Fin n → Field A N j)
      (u : Fin n → ℝ), (∀ i, 0 < u i) ∧
      (∀ i, ∑ l, charge1248 (A.deficit1248 N j v W η) u i l ≤ 0) ∧
      (∀ f, V N j f → ∃ t, synth v t = f)

theorem floor1248 {V : A.Tests} {η : ℝ} (p : A.pairBudget1248 V η) : A.Floor V η := by
  obtain ⟨b,hb⟩ := p
  refine ⟨b,fun j hj => ?_⟩
  obtain ⟨k,hk⟩ := hb j hj
  refine ⟨k,fun N hN f hf => ?_⟩
  obtain ⟨n,v,W,u,hu,row,covers⟩ := hk N hN
  obtain ⟨t,rfl⟩ := covers f hf
  exact A.local1248 N j v W η u hu row t

theorem exclusion1248 {S : A.T.H.Operator} {V : A.Tests} {η : ℝ}
    (sp : S.IsPositive) (con : ∀ x, ‖S x‖ ≤ ‖x‖) (lap : A.Laplace S)
    (lo : 0 < η) (hi : η < 8) (matchWords : A.WordMatches S V)
    (p : A.pairBudget1248 V η) : A.excluded (Real.artanh (η/8)) :=
  A.bridge sp con lap lo hi (A.extendMatches matchWords) (A.floor1248 p)

#print axioms realLoss_apply
#print axioms synth_pair
#print axioms loss_synth
#print axioms total_deficit1248
#print axioms matrix1248
#print axioms local1248
#print axioms floor1248
#print axioms exclusion1248
end WyattYM.Selection

namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g) (N j : ℕ)

/-- Mixing colors cannot restore endpoint information erased from each atom. -/
theorem blind1248 {n : ℕ} (v : Fin n → Field A N j) (c : Fin n → Color)
    (t : Fin n → ℝ) (y : Field A N j)
    (read : AEStronglyMeasurable[record g (ends A N j)] y (law A N j)) :
    ⟪synth (fun i => loss A N j (v i) (c i)) t,y⟫ = 0 := by
  rw [real_inner_comm,synth,inner_sum]
  apply sum_eq_zero
  intro i _
  rw [real_inner_smul_right]
  refine mul_eq_zero_of_right _ ?_
  unfold loss cutoff WyattColor.History.last chain conditional
  dsimp only
  apply ortho
  refine AEStronglyMeasurable.mono (includeRecord (D:=ends A N j) ?_) read
  rintro e ⟨a,h,eq⟩ k _ _ inside
  exact protects A N j k e.1 inside a h eq

theorem residualObstruction1248 {V : A.Tests} {S : A.T.H.Operator}
    (pure : ∀ N j f, V N j f → ∃ (n : ℕ) (v : Fin n → Field A N j)
      (c : Fin n → Color) (t : Fin n → ℝ), synth (fun i => loss A N j (v i) (c i)) t = f)
    (h : A.WordMatches S V) (z : A.T.H.carrier) (hz : z ∈ A.wordCore) :
    2*(inner ℂ (S (z+S (S z))) (S z)).re ≤ 0 := by
  apply le_of_forall_pos_le_add
  intro ε he
  obtain ⟨j,_,next⟩ := h z hz _ he 0
  obtain ⟨N,_,f,y,hf,p⟩ := next 0
  obtain ⟨n,v,c,t,rfl⟩ := pure N j f hf
  have hh := p.cross
  rw [A.blind1248 N j v c t y p.read] at hh
  exact hh

#print axioms blind1248
#print axioms residualObstruction1248
end WyattYM.Selection
