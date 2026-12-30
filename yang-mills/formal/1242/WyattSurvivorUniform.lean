import WyattSurvivorWeak
import Mathlib.Order.Filter.Curry

/- A common family of compact probes may see modes from different meshes,
volumes and Hilbert spaces. Only their readings are compared. -/
open YangMills Filter Set
open scoped Topology InnerProductSpace
noncomputable section
namespace WyattYM.Survivor

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]

/-- The residual can include cutoff error. The probes only have to
respond at small residual. They need not detect every unit vector. -/
theorem separate {I X : Type*} (U : I → H →L[ℂ] H) (Ω : H)
    (rigid : ∀ y : H, (∀ a, U a y = y) → ∃ scalar : ℂ, scalar • Ω = y)
    (J : X → H) (r : X → ℝ) (pos : ∀ w, 0 ≤ r w)
    (bounded : ∀ w, ‖J w‖ ≤ 1) (center : ∀ w, ⟪Ω,J w⟫_ℂ = 0)
    (transport : ∀ a, ∃ L : ℝ, ∀ w, ‖U a (J w) - J w‖ ≤ L*r w)
    {K : Set H} (compact : IsCompact K) {δ : ℝ} (hd : 0 < δ)
    (detect : ∀ w, r w < δ → ∃ u ∈ K, δ ≤ ‖⟪u,J w⟫_ℂ‖) :
    ∃ η : ℝ, 0 < η ∧ ∀ w, η ≤ r w := by
  by_contra fail
  push Not at fail
  choose x low using fun n : ℕ =>
    fail (min δ (1/((n:ℝ)+1))) (lt_min hd (by positivity))
  have lim : Tendsto (fun n => r (x n)) atTop (𝓝 0) :=
    tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
      tendsto_one_div_add_atTop_nhds_zero_nat (fun _ => pos _)
      (fun n => (lt_min_iff.mp (low n)).2.le)
  choose u hu reading using fun n => detect (x n) (lt_min_iff.mp (low n)).1
  refine escape U Ω rigid (J ∘ x) (fun _ => bounded _) (fun _ => center _)
    ?_ compact u hu hd reading
  intro a
  obtain ⟨L,hL⟩ := transport a
  apply tendsto_zero_iff_norm_tendsto_zero.mpr
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
    (by simpa only [mul_zero] using lim.const_mul L)
    (fun _ => norm_nonneg _) (fun n => hL (x n))

/-- A single margin for a whole family of signal spaces, after the
admissible cutoff error has fallen below half the margin. -/
theorem uniform {I ι : Type*} {X : ι → Type*} [∀ i, MetricSpace (X i)]
    (U : I → H →L[ℂ] H) (Ω : H)
    (rigid : ∀ y : H, (∀ a, U a y = y) → ∃ scalar : ℂ, scalar • Ω = y)
    (P : ∀ i, Fin 8 → X i → X i) (A : ∀ i, Set (X i)) (J : ∀ i, X i → H)
    {l : Filter ι} (err : ι → ℝ) (lim : Tendsto err l (𝓝 0))
    (bounded : ∀ i, ∀ x ∈ A i, ‖J i x‖ ≤ 1)
    (center : ∀ i, ∀ x ∈ A i, ⟪Ω,J i x⟫_ℂ = 0)
    (transport : ∀ a, ∃ L : ℝ, ∀ i, ∀ x ∈ A i,
      ‖U a (J i x) - J i x‖ ≤ L * (Real.sqrt (cost (P i) x) + |err i|))
    {K : Set H} (compact : IsCompact K) {δ : ℝ} (hd : 0 < δ)
    (detect : ∀ i, ∀ x ∈ A i, Real.sqrt (cost (P i) x) + |err i| < δ →
      ∃ u ∈ K, δ ≤ ‖⟪u,J i x⟫_ℂ‖) :
    ∃ η : ℝ, 0 < η ∧ ∀ᶠ i in l, ∀ x ∈ A i, η ≤ cost (P i) x := by
  let W := Σ i, A i
  let v : W → H := fun w => J w.1 w.2.1
  let r : W → ℝ := fun w => Real.sqrt (cost (P w.1) w.2.1) + |err w.1|
  have push : ∀ a, ∃ L : ℝ, ∀ w, ‖U a (v w) - v w‖ ≤ L*r w := by
    intro a
    obtain ⟨L,hL⟩ := transport a
    exact ⟨L,fun w => hL w.1 w.2.1 w.2.2⟩
  obtain ⟨η,hη,price⟩ := separate U Ω rigid v r (fun _ => add_nonneg
    (Real.sqrt_nonneg _) (abs_nonneg _)) (fun w => bounded _ _ w.2.2)
    (fun w => center _ _ w.2.2) push compact hd (fun w => detect _ _ w.2.2)
  refine ⟨(η/2)^2,by positivity,?_⟩
  have hl : Tendsto (fun i => |err i|) l (𝓝 0) := by simpa using lim.abs
  filter_upwards [hl.eventually (gt_mem_nhds (half_pos hη))] with i hi
  intro x hx
  have h : η ≤ Real.sqrt (cost (P i) x) + |err i| := price ⟨i,x,hx⟩
  have ht : η/2 ≤ Real.sqrt (cost (P i) x) := by linarith
  exact (pow_le_pow_left₀ (half_pos hη).le ht 2).trans_eq (Real.sq_sqrt (nonnegative x))

#print axioms separate
#print axioms uniform

namespace Actual
variable {g : GaugeGroup} (A : Selection g) (i : A.T.Character)

/-- All cutoffs refer to the same November hierarchy and the same phase.
For every sufficiently late chosen period, take every sufficiently fine
mesh. The margin does not depend on either index. -/
theorem chosen {X : ℕ × ℕ → Type*} [∀ z, MetricSpace (X z)]
    (P : ∀ z, Fin 8 → X z → X z) (D : ∀ z, Set (X z)) (J : ∀ z, X z → A.space i)
    (err : ℕ × ℕ → ℝ)
    (lim : Tendsto (fun z : ℕ × ℕ => err (z.2,A.order z.1))
      ((atTop : Filter ℕ).curry (atTop : Filter ℕ)) (𝓝 0))
    (bounded : ∀ z, ∀ x ∈ D z, ‖J z x‖ ≤ 1)
    (center : ∀ z, ∀ x ∈ D z, ⟪Ω A i,J z x⟫_ℂ = 0)
    (transport : ∀ a, ∃ L : ℝ, ∀ z, ∀ x ∈ D z,
      ‖(A.sectors.phaseTheory i).2.translations.operator a (J z x) - J z x‖ ≤
      L * (Real.sqrt (cost (P z) x) + |err z|))
    {K : Set (A.space i)} (compact : IsCompact K) {δ : ℝ} (hd : 0 < δ)
    (detect : ∀ z, ∀ x ∈ D z, Real.sqrt (cost (P z) x) + |err z| < δ →
      ∃ u ∈ K, δ ≤ ‖⟪u,J z x⟫_ℂ‖) :
    ∃ η : ℝ, 0 < η ∧ ∀ᶠ k in atTop, ∀ᶠ N in atTop,
      ∀ x ∈ D (N,A.order k), η ≤ cost (P (N,A.order k)) x := by
  let L := ((atTop : Filter ℕ).curry (atTop : Filter ℕ)).map
    (fun z => (z.2,A.order z.1))
  have hL : Tendsto err L (𝓝 0) := by
    rw [show L = _ from rfl, tendsto_map'_iff]
    exact lim
  obtain ⟨η,hη,bound⟩ := uniform (A.sectors.phaseTheory i).2.translations.operator
    (Ω A i) (A.sectorAxioms i).w0.uniqueVacuum P D J err hL bounded center
    transport compact hd detect
  refine ⟨η,hη,?_⟩
  exact eventually_curry_iff.mp (eventually_map.mp bound)

#print axioms chosen
end Actual
end WyattYM.Survivor
