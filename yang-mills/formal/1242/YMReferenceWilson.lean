import YMReferenceField
import Mathlib.MeasureTheory.Measure.Haar.Unique
open MeasureTheory TopologicalSpace Function Finset
noncomputable section
namespace YMReference
variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [CompactSpace G] [MeasurableSpace G] [BorelSpace G] [SecondCountableTopology G]
  [T2Space G]

omit [T2Space G] in
theorem haarPi {I : Type} [Fintype I] :
    Measure.pi (fun _ : I => YMHaar.normalized G) = YMHaar.normalized (I → G) := by
  symm
  apply (Measure.haarMeasure_eq_iff (YMHaar.whole (I → G)) _).mpr
  exact measure_univ

/- Every other face sees at most one of our four links. Faces seeing no link
can be assigned to any of the four, since their current value is constant. -/
omit [Group G] [IsTopologicalGroup G] [CompactSpace G] [MeasurableSpace G] [BorelSpace G]
  [SecondCountableTopology G] [T2Space G] in
theorem absorb {P : Type} [Fintype P]
    (T : P → (Fin 4 → G) → ℝ) (ht : ∀ p, Continuous (T p)) (k : P → Fin 4)
    (one : ∀ p x y, x (k p) = y (k p) → T p x = T p y) :
    ∃ b : Fin 4 → G → ℝ, (∀ i, Continuous (b i)) ∧
      ∀ x, (∑ p, T p x) = ∑ i, b i (x i) := by
  let b := fun (i : Fin 4) (u : G) => ∑ p, if i = k p then T p (fun _ => u) else 0
  refine ⟨b, ?_, ?_⟩
  · intro i
    apply continuous_finsetSum
    intro p _
    by_cases hi : i = k p
    · simp only [if_pos hi]
      exact (ht p).comp (continuous_pi fun _ => continuous_id)
    · simp only [if_neg hi]
      exact continuous_const
  intro x
  unfold b
  rw [sum_comm (s := univ) (t := (univ : Finset P))]
  apply sum_congr rfl
  intro p _
  simpa using one p x (fun _ => x (k p)) rfl

def faceS (tr : G → ℝ) (β : ℝ) (x : Fin 4 → G) :=
  β * tr (x 0 * x 1 * (x 2)⁻¹ * (x 3)⁻¹)

def faceResidual (A f : (Fin 4 → G) → ℝ) (i : Fin 4) (x : Fin 4 → G) :=
  f x - ∫ u, f (update x i u)
    ∂YMMeasure.law (YMHaar.normalized G) (fun v => A (update x i v))

/-- Four-link Wilson estimate, with arbitrary frozen external plaquette data.
The hypothesis on the remaining terms is purely local. -/
theorem frozen {P : Type} [Fintype P] (tr : G → ℝ) (hc : Continuous tr)
    (bound : ∀ u, |tr u| ≤ 1) (β : ℝ) (T : P → (Fin 4 → G) → ℝ)
    (ht : ∀ p, Continuous (T p)) (k : P → Fin 4)
    (one : ∀ p x y, x (k p) = y (k p) → T p x = T p y)
    (f : (Fin 4 → G) → ℝ) (hf : Continuous f) :
    let A := fun x => faceS tr β x + ∑ p, T p x
    let ν := YMMeasure.law (YMHaar.normalized (Fin 4 → G)) A
    let r := faceResidual A f
    Real.exp (-2*|β|) * (∫ x, ∑ i, (r i x)^2 ∂ν) ≤
      ∫ x, (∑ i, r i x)^2 ∂ν := by
  obtain ⟨b,hb,e⟩ := absorb T ht k one
  have hs : Continuous (faceS tr β) := continuous_const.mul
    (hc.comp (YMAction.continuous_plaquette (0 : Fin 4) 1 2 3))
  have hu : ∀ x, |faceS tr β x| ≤ |β| := by
    intro x
    unfold faceS
    rw [abs_mul]
    exact mul_le_of_le_one_right (abs_nonneg _) (bound _)
  have t := fieldFloor (fun _ : Fin 4 => YMHaar.normalized G) b hb (faceS tr β) f hs hf |β| hu
  rw [haarPi] at t
  simp only [e]
  exact t

#print axioms haarPi
#print axioms absorb
#print axioms frozen
end YMReference
