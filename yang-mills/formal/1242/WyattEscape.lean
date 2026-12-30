import WyattCertificate
import WyattSurvivorFinite

/- A failure of a uniform gap under matching must be visible on arbitrarily
late finite Wilson lattices. This quantifies over both cutoffs in order. -/
set_option autoImplicit false
noncomputable section
open YangMills MeasureTheory WyattYM.Scale WyattColor.Erasure
open scoped InnerProductSpace
namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g)

def escape (V : A.Tests) (η : ℝ) : Prop :=
  ∀ b : ℕ, ∃ j, b ≤ j ∧ ∀ k : ℕ, ∃ N, k ≤ N ∧
    ∃ f : Field A N j, V N j f ∧ f ≠ 0 ∧ energy (loss A N j f) < η * ‖f‖^2

theorem escapes (V : A.Tests) (η : ℝ) :
    ¬ A.Floor V η ↔ A.escape V η := by
  unfold Floor escape
  push Not
  constructor
  · intro h b
    obtain ⟨j,hj,h⟩ := h b
    refine ⟨j,hj,fun k => ?_⟩
    obtain ⟨N,hN,f,v,lt⟩ := h k
    refine ⟨N,hN,f,v,?_,lt⟩
    intro eq
    have h0 : 0 ≤ energy (loss A N j f) := Finset.sum_nonneg fun _ _ => sq_nonneg _
    rw [eq] at lt h0
    rw [norm_zero] at lt
    simp only [zero_pow (by decide : 2 ≠ 0),mul_zero] at lt
    exact (not_lt.mpr h0) lt
  intro h b
  obtain ⟨j,hj,h⟩ := h b
  refine ⟨j,hj,fun k => ?_⟩
  obtain ⟨N,hN,f,v,_,lt⟩ := h k
  exact ⟨N,hN,f,v,lt⟩

theorem obstruction {S : A.T.H.Operator} (sp : S.IsPositive)
    (contract : ∀ x, ‖S x‖ ≤ ‖x‖) (lap : A.Laplace S)
    {V : A.Tests} (matched : A.Matches S V) (nogap : ¬ ∃ m : ℝ, A.excluded m)
    {η : ℝ} (h : 0 < η) (hu : η < 8) : A.escape V η :=
  (A.escapes _ _).mp fun low => nogap ⟨_,A.bridge sp contract lap h hu matched low⟩

def Respond (V : A.Tests) (K : Set (A.space A.T.selected)) (δ : ℝ)
    (s : Finset Spacetime) (η L : ℝ) : Prop :=
  let i := A.T.selected
  ∃ b : ℕ, ∀ j, b ≤ j → ∃ k : ℕ, ∀ N, k ≤ N → ∀ f : Field A N j, V N j f → f ≠ 0 →
    energy (loss A N j f) < δ^2 * ‖f‖^2 →
    ∃ x : A.space i, ⟪(A.sectors.phaseTheory i).2.fields.vacuum.1,x⟫_ℂ = 0 ∧ ‖x‖ ≤ 1 ∧
      (∃ u ∈ K, δ ≤ ‖⟪u,x⟫_ℂ‖) ∧
      ∀ p ∈ s, ‖(A.sectors.phaseTheory i).2.translations.operator p x - x‖ * ‖f‖ ≤
        L * Real.sqrt (energy (loss A N j f)) + (η/2)*‖f‖

theorem response {K : Set (A.space A.T.selected)} (compact : IsCompact K)
    {δ : ℝ} (hd : 0 < δ) :
    ∃ s : Finset Spacetime, ∃ η : ℝ, 0 < η ∧ ∀ (V : A.Tests) (L : ℝ), 0 < L →
      A.Respond V K δ s η L → A.Floor V (min 1 (min δ (η/(2*L))) ^ 2) := by
  obtain ⟨s,η,hη,detect⟩ := Survivor.Actual.finiteTranslations A A.T.selected compact hd
  refine ⟨s,η,hη,?_⟩
  intro V L hL resp
  let d := min 1 (min δ (η/(2*L)))
  have dn : 0 ≤ d := by unfold d; positivity
  have ds : d ≤ δ := (min_le_right _ _).trans (min_le_left _ _)
  have dl : d ≤ η/(2*L) := (min_le_right _ _).trans (min_le_right _ _)
  by_contra fail
  obtain ⟨b,test⟩ := resp
  obtain ⟨j,hj,next⟩ := (A.escapes _ _).mp fail b
  obtain ⟨k,test⟩ := test j hj
  obtain ⟨N,hN,f,v,nz,lt⟩ := next k
  obtain ⟨x,orth,unit,probe,shift⟩ := test N hN f v nz
    (lt.trans_le (mul_le_mul_of_nonneg_right (pow_le_pow_left₀ dn ds 2) (sq_nonneg _)))
  obtain ⟨p,hp,hbig⟩ := detect x orth unit probe
  have rhs := (mul_le_mul_of_nonneg_right hbig (norm_nonneg f)).trans (shift p hp)
  have h0 : 0 ≤ energy (loss A N j f) := Finset.sum_nonneg fun _ _ => sq_nonneg _
  have tiny : Real.sqrt (energy (loss A N j f)) < d * ‖f‖ := by
    apply lt_of_pow_lt_pow_left₀ 2 (mul_nonneg dn (norm_nonneg _))
    rw [Real.sq_sqrt h0,mul_pow]
    exact lt
  linarith only [rhs,mul_lt_mul_of_pos_left tiny hL,
    mul_le_mul_of_nonneg_right ((le_div_iff₀ (by positivity : 0 < 2*L)).mp dl) (norm_nonneg f)]

#print axioms escapes
#print axioms obstruction
#print axioms response
end WyattYM.Selection
