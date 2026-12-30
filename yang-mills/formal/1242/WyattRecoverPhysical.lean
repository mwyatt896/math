import WyattRecoverSharp
import WyattTransferPrice

/- The split and each exterior now refer to the actual selected Wightman
transfer. The residual operator of each color is fixed before the signal.
The matching of the histories and the budget for the individual pieces
remain input hypotheses. -/
open YangMills WyattYM MeasureTheory WyattTransfer
open scoped InnerProductSpace
noncomputable section
namespace WyattRecover

variable {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℝ F]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    {T : E →L[ℂ] E}

theorem endpoint (H : Histories T F) (x y : E) (i : Fin 8) :
    ‖H.mid x - (H.history x i).last‖^2 ≤ err T x y := by
  let u := H.prev y + H.next y
  let v := (H.history x i).last
  have z : ⟪H.mid x - v, v - u⟫_ℝ = 0 := by
    rw [inner_sub_right,(H.history x i).orthLast,H.sees x i y,sub_zero]
  rw [← H.identity]
  change ‖H.mid x-v‖^2 ≤ ‖H.mid x-u‖^2
  calc
    _ ≤ ‖H.mid x-v‖^2 + ‖v-u‖^2 := le_add_of_nonneg_right (sq_nonneg _)
    _ = ‖(H.mid x-v)+(v-u)‖^2 := by rw [norm_add_sq_real,z]; ring
    _ = _ := by rw [sub_add_sub_cancel]

/-- The full constant for residuals, without the factor four needed
when only a lower bound on the history price is available. -/
theorem selected {g : GaugeGroup} (A : Selection g) {h : ℝ} (hh : 0 < h)
    {S : A.T.H.Operator} (sp : S.IsPositive) (contract : ∀ x, ‖S x‖ ≤ ‖x‖)
    (law : ∀ x, (∫ k, Real.exp (-h * time k) ∂A.T.theory.energyMomentum.diagonal x) =
      (⟪S x,x⟫_ℂ).re)
    (H : Histories S F) (Q : Fin 8 → F → F)
    (projection : ∀ i y z, ⟪Q i y,Q i z⟫_ℝ = ⟪y,Q i z⟫_ℝ)
    (matchesLast : ∀ i x, Q i (H.mid x) = H.mid x - (H.history x i).last)
    {p : ℝ} (hp : 0 ≤ p) (small : p < 1/8)
    (pieces : ∀ x, ⟪A.T.theory.fields.vacuum.1,x⟫_ℂ = 0 →
      ∃ v : Fin 8 → F, (∑ i, v i) = H.mid x ∧ energy v = ‖H.mid x‖^2 ∧
        energy (fun i => v i - Q i (v i)) ≤ p * ‖H.mid x‖^2) :
    0 < Real.artanh (gain p/8) / h ∧
      A.T.theory.energyMomentum.projection {k | time k ∈ Set.Ioo 0 (Real.artanh (gain p/8) / h)} = 0 := by
  refine direct A hh sp law (positive hp small) (lessEight hp small)
    (fun i x => ‖Q i (H.mid x)‖^2) ?_ ?_
  · intro x hx
    obtain ⟨v,split,size,price⟩ := pieces x
      ((centerIff A.limit.reconstruction.axioms hh contract law x).mp hx)
    have h := own (H.mid x) v Q split size projection hp small price
    rw [H.now] at h
    exact h
  · intro i x y _ _
    rw [matchesLast]
    exact endpoint H x y i

#print axioms endpoint
#print axioms selected
end WyattRecover
