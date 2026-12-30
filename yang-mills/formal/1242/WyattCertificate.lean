import WyattPassage

/- Two ways to supply the finite estimate. The future lattice proof can
work on the subspace of observables it actually needs to approximate. -/
set_option autoImplicit false
noncomputable section
open YangMills MeasureTheory WyattYM.Scale WyattColor.Erasure
open scoped InnerProductSpace
namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g)

def OwnBudget (V : A.Tests) (p : ℝ) : Prop :=
  ∃ b : ℕ, ∀ j, b ≤ j → ∃ k : ℕ, ∀ N, k ≤ N → ∀ f, V N j f → Own A N j p f

theorem priceFloor (V : A.Tests) {p : ℝ} (hp : 0 ≤ p) (small : p < 1/8)
    (budget : A.OwnBudget V p) : A.Floor V (WyattRecover.gain p) := by
  obtain ⟨b,hb⟩ := budget
  refine ⟨b,fun j hj => ?_⟩
  obtain ⟨k,hk⟩ := hb j hj
  exact ⟨k,fun N hN f hf => splitLoss A N j f hp small (hk N hN f hf)⟩

abbrev Spaces := ∀ N j, Submodule ℝ (Field A N j)
def tests (V : A.Spaces) : A.Tests := fun N j f => f ∈ V N j
def residual (V : A.Spaces) (j N : ℕ) (f : V N j) := loss A N j f.val

structure Comparison (V : A.Spaces) (c D K σ : ℝ) : Prop where
  d : 0 ≤ D
  k : 0 ≤ K
  s : 0 ≤ σ
  compare : ∃ b : ℕ, ∀ j, b ≤ j →
    (∀ x : V 1 j, c * ‖x‖^2 ≤ energy (A.residual V j 1 x)) ∧
    ∀ n : ℕ, 0 < n → ∀ x : V (n+1) j,
      ∃ (y : V n j) (U W : Color → Field A (n+1) j) (w : ℝ), 0 ≤ w ∧
        ‖x‖^2 = ‖y‖^2 + w ∧ A.residual V j (n+1) x = U+W ∧
        energy (A.residual V j n y) - D*A.C.mesh (n+1)*‖y‖^2 ≤ energy U ∧
        (c+σ)*w ≤ energy W ∧
        (mixed U W)^2 ≤ (σ*w) * (K*A.C.mesh (n+1)*‖y‖^2)

theorem scaleFloor (V : A.Spaces) {c D K σ : ℝ} (h : A.Comparison V c D K σ) :
    A.Floor (A.tests V) (c-(D+K)/6) := by
  obtain ⟨b,hb⟩ := h.compare
  refine ⟨b,fun j hj => ⟨1,fun N hN f hf => ?_⟩⟩
  obtain ⟨start,step⟩ := hb j hj
  exact WyattYM.Scale.uniform A (H:=fun n => ↥(V n j)) (F:=fun n => Field A n j)
    (A.residual V j) c D K σ h.d h.k h.s start step N hN ⟨f,hf⟩

theorem certify :
    ∃ S : A.T.H.Operator, S.IsPositive ∧ (∀ x, ‖S x‖ ≤ ‖x‖) ∧ A.Laplace S ∧
      (∀ (V : A.Tests) (p : ℝ), 0 ≤ p → p < 1/8 → A.Matches S V →
        A.OwnBudget V p → A.excluded (Real.artanh (WyattRecover.gain p / 8))) ∧
      (∀ (V : A.Spaces) (c D K σ : ℝ), 0 < c-(D+K)/6 → c-(D+K)/6 < 8 →
        A.Matches S (A.tests V) → A.Comparison V c D K σ →
          A.excluded (Real.artanh ((c-(D+K)/6)/8))) := by
  obtain ⟨S,sp,contract,lap,bridge⟩ := A.oneStep
  refine ⟨S,sp,contract,lap,?_,?_⟩
  · exact fun V _ hp hs h b => bridge V _ (WyattRecover.positive hp hs)
      (WyattRecover.lessEight hp hs) h (A.priceFloor V hp hs b)
  · exact fun V _ _ _ _ hp hs h b => bridge _ _ hp hs h (A.scaleFloor V b)

#print axioms priceFloor
#print axioms scaleFloor
#print axioms certify
end WyattYM.Selection
