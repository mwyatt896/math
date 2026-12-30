import WyattSurvivor
open YangMills Set
open scoped InnerProductSpace
noncomputable section
namespace WyattYM.Survivor
variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    {E : Type*} [PseudoMetricSpace E]

def shell (Ω : H) : Set H := {x | ⟪Ω,x⟫_ℂ = 0 ∧ ‖x‖ = 1}

theorem closedShell (Ω : H) : IsClosed (shell Ω) :=
  (isClosed_eq (continuous_const.inner continuous_id) continuous_const).inter
    (isClosed_eq continuous_norm continuous_const)

def scan (P : Fin 8 → H →L[ℂ] H) := walk (fun i => ⇑(P i))

theorem scale (Ω : H) (P : Fin 8 → H →L[ℂ] H) {η : ℝ}
    (price : ∀ x ∈ shell Ω, η ≤ cost (fun c => ⇑(P c)) x) (x : H)
    (orth : ⟪Ω,x⟫_ℂ = 0) : η * ‖x‖^2 ≤ ∑ c : Fin 8, ‖x - P c x‖^2 := by
  by_cases zero : x = 0
  · simp [zero]
  have nz := norm_pos_iff.mpr zero
  let a : ℂ := (‖x‖ : ℂ)⁻¹
  have ha : ‖a‖ = ‖x‖⁻¹ := by simp [a]
  have unit : a • x ∈ shell Ω :=
    ⟨by rw [inner_smul_right,orth,mul_zero],
      by rw [norm_smul,ha,inv_mul_cancel₀ nz.ne']⟩
  rw [mul_comm]
  refine (mul_le_mul_of_nonneg_left (price _ unit) (sq_nonneg ‖x‖)).trans ?_
  rw [cost, Finset.mul_sum]
  apply le_of_eq
  refine Finset.sum_congr rfl ?_
  intro i _
  rw [dist_comm, dist_eq_norm, map_smul, ← smul_sub, norm_smul, ha, ← mul_pow,
    ← mul_assoc, mul_inv_cancel₀ nz.ne', one_mul]

theorem stack [CompleteSpace H] (Ω : H) (P : Fin 8 → H →L[ℂ] H)
    (short : ∀ c x, ‖P c x‖ ≤ ‖x‖)
    (cs : List (Fin 8)) (K : H → E) (compact : IsCompact (closure (K '' shell Ω)))
    {q : ℝ} (strict : q < 1) (control : ∀ x ∈ shell Ω, ∀ y ∈ shell Ω,
      dist (scan P cs x) (scan P cs y) ≤ dist (K x) (K y) + q * dist x y)
    (rigid : ∀ x : H, (∀ c, P c x = x) → ∃ z : ℂ, z • Ω = x) :
    ∃ η : ℝ, 0 < η ∧ ∀ x : H, ⟪Ω,x⟫_ℂ = 0 →
      η * ‖x‖^2 ≤ ∑ c : Fin 8, ‖x - P c x‖^2 := by
  have hs : ∀ c x y, dist (P c x) (P c y) ≤ dist x y :=
    fun c x y => by rw [dist_eq_norm, dist_eq_norm, ← map_sub]; exact short c _
  have impossible : ∀ x ∈ shell Ω, (∀ c, P c x = x) → False := by
    intro x hx all
    obtain ⟨z,hz⟩ := rigid x all
    have null : ⟪x,x⟫_ℂ = 0 := calc
      _ = ⟪z • Ω,x⟫_ℂ := by rw [hz]
      _ = 0 := by rw [inner_smul_left,hx.1,mul_zero]
    have hzero := inner_self_eq_zero.mp null
    exact (norm_pos_iff.mp (by rw [hx.2]; norm_num : 0 < ‖x‖)) hzero
  obtain ⟨η,hη,price⟩ := compactAlternative (P:=fun i => ⇑(P i)) hs
    (closedShell Ω) cs K compact strict control impossible
  exact ⟨η,hη,scale Ω P price⟩

theorem fixedStack [CompleteSpace H] (T : H →L[ℂ] H) (Ω : H) (fixedVac : T Ω = Ω)
    (P : Fin 8 → H →L[ℂ] H) (short : ∀ c x, ‖P c x‖ ≤ ‖x‖)
    (cs : List (Fin 8)) (K : H → E) (compact : IsCompact (closure (K '' shell Ω)))
    {q : ℝ} (strict : q < 1) (control : ∀ x ∈ shell Ω, ∀ y ∈ shell Ω,
      dist (scan P cs x) (scan P cs y) ≤ dist (K x) (K y) + q * dist x y)
    (rigid : ∀ x : H, (∀ c, P c x = x) → ∃ z : ℂ, z • Ω = x) :
    ∃ η : ℝ, 0 < η ∧ ∀ x : H, (∀ y, T y = y → ⟪y,x⟫_ℂ = 0) →
      η * ‖x‖^2 ≤ ∑ c : Fin 8, ‖x - P c x‖^2 := by
  obtain ⟨η,hη,price⟩ := stack Ω P short cs K compact strict control rigid
  exact ⟨η,hη,fun x hx => price x (hx Ω fixedVac)⟩

#print axioms closedShell
#print axioms scale
#print axioms stack
#print axioms fixedStack

namespace Actual
variable {g : GaugeGroup} (A : Selection g) (i : A.T.Character)

abbrev Ω : A.space i := (A.sectors.phaseTheory i).2.fields.vacuum.1

/-- Use the unique vacuum of the actual November phase. The geometric
inputs apply to that sector. Translation invariance is required only for
exact common fixed points, with no quantitative rate hypothesis. -/
theorem phase (P : Fin 8 → A.space i →L[ℂ] A.space i)
    (short : ∀ c x, ‖P c x‖ ≤ ‖x‖)
    (cs : List (Fin 8)) (K : A.space i → E)
    (compact : IsCompact (closure (K '' shell (Ω A i))))
    {q : ℝ} (strict : q < 1)
    (control : ∀ x ∈ shell (Ω A i), ∀ y ∈ shell (Ω A i),
      dist (scan P cs x) (scan P cs y) ≤ dist (K x) (K y) + q * dist x y)
    (invariant : ∀ x : A.space i, (∀ c, P c x = x) → ∀ p,
      (A.sectors.phaseTheory i).2.translations.operator p x = x) :
    ∃ η : ℝ, 0 < η ∧ ∀ x : A.space i, ⟪Ω A i,x⟫_ℂ = 0 →
      η * ‖x‖^2 ≤ ∑ c : Fin 8, ‖x - P c x‖^2 :=
  stack (Ω A i) P short cs K compact strict control
    (fun x hx => (A.sectorAxioms i).w0.uniqueVacuum x (invariant x hx))

#print axioms phase
end Actual
end WyattYM.Survivor
