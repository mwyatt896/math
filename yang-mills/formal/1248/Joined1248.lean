import Endpoint1248
import Local1248
import SlowBridge1248
set_option autoImplicit false
noncomputable section
open YangMills MeasureTheory WyattYM.Scale WyattColor.Erasure WyattTransfer
open scoped InnerProductSpace
namespace WyattYM.Selection
variable {g : GaugeGroup} (A : Selection g)

def SlowRays (S : A.T.H.Operator) (V : A.Tests) (η : ℝ) : Prop :=
  ∀ z ∈ A.wordCore, ratio (η/2) * ‖z‖^2 < ‖S z‖^2 →
  ∀ b : ℕ, ∃ j, b ≤ j ∧ ∀ k : ℕ, ∃ N, k ≤ N ∧ ∃ f : Field A N j,
    V N j f ∧ f ≠ 0 ∧
    let M := ‖z+S (S z)‖^2
    let ε := (η/2 * M)/(η+32)
    (max (A.target S z - ε) 0)^2 / (A.target S z + ε) * ‖f‖^2 ≤
      (M + ε) * ‖(condExpL2 ℝ ℝ (ambient (g:=g) (ends A N j)) f).val‖^2

theorem joint1248 {S : A.T.H.Operator} {V : A.Tests} {η : ℝ}
    (sp : S.IsPositive) (con : ∀ x, ‖S x‖ ≤ ‖x‖) (lap : A.Laplace S)
    (lo : 0 < η) (hi : η < 8)
    (scale : ∀ N j f, V N j f → ∀ c : ℝ, 0 < c → V N j (c • f))
    (tests : A.SlowRays S V η) (budget : A.pairBudget1248 V η) :
    A.excluded (Real.artanh ((η/2)/8)) := by
  refine A.slowExclusion sp con lap lo hi ?_ (A.floor1248 budget)
  intro z hz h b
  have nz : z ≠ 0 := by
    intro he
    rw [he, map_zero, norm_zero] at h
    simp at h
  have hm : 0 < ‖z+S (S z)‖^2 := by
    rw [expand sp]
    have h0 := norm_pos_iff.mpr nz
    positivity
  let ε := (η/2 * ‖z+S (S z)‖^2)/(η+32)
  have he : 0 < ε := by unfold ε; positivity
  obtain ⟨j,hj,next⟩ := tests z hz h b
  refine ⟨j,hj,fun k => ?_⟩
  obtain ⟨N,hN,f,hf,nf,r⟩ := next k
  obtain ⟨c,hc,proj⟩ := (A.ray S z ε he N j f nf).mpr r
  obtain ⟨y,hy⟩ := (A.eliminate sp z ε he N j (c • f)).mpr proj
  exact ⟨N,hN,c • f,y,scale N j f hf c hc,hy⟩

#print axioms joint1248

/-- An independent necessary test on every candidate signal. -/
theorem budgetAngle (N j : ℕ) (f : Field A N j) {η : ℝ}
    (hf : η * ‖f‖^2 ≤ energy (loss A N j f)) :
    8 * ‖(condExpL2 ℝ ℝ (ambient (g:=g) (ends A N j)) f).val‖^2 ≤
      (8-η)*‖f‖^2 := by
  let p := condExpL2 ℝ ℝ (ambient (g:=g) (ends A N j)) f
  have read : AEStronglyMeasurable[record g (ends A N j)] p.val (law A N j) :=
    mem_lpMeas_iff_aestronglyMeasurable.mp p.property
  have upper := hf.trans (endpoint A N j f p.val read)
  have h : ⟪p.val, f-p.val⟫_ℝ = 0 := ortho (ambient (g:=g) (ends A N j)) f p.val read
  rw [inner_sub_right,real_inner_self_eq_norm_sq,real_inner_comm] at h
  rw [norm_sub_sq_real] at upper
  change 8 * ‖p.val‖^2 ≤ _
  linarith only [upper,h]

#print axioms budgetAngle
end WyattYM.Selection
