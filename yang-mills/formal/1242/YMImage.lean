import YMReconstruct
import YMRectangle
namespace YMImage
open Function
variable {I X : Type} [DecidableEq I]
abbrev Obs (I X : Type) := (I → X) → ℝ
noncomputable def reset (b : I → X) (i : I) : Obs I X →+ Obs I X where
  toFun f x := f x - f (update x i (b i))
  map_zero' := by ext; simp
  map_add' := by intros; ext; simp; ring

theorem commute (b : I → X) (i j : I) (f : Obs I X) :
    reset b i (reset b j f) = reset b j (reset b i f) := by
  by_cases h : i = j
  · rw [h]
  ext x
  simp [reset, update_comm h]
  ring
theorem image [Fintype I] (b : I → X) (Q : I → Obs I X →+ Obs I X)
    (recover : ∀ i f, reset b i (Q i f) = reset b i f)
    (kill : ∀ i f, Q i (reset b i f) = Q i f)
    (r : I → Obs I X) :
    (∃ f, ∀ i, Q i f = r i) ↔
    (∀ i, Q i (r i) = r i) ∧
    (∀ i j, reset b i (reset b j (r j)) = reset b j (reset b i (r i))) := by
  constructor
  · rintro ⟨f,hf⟩
    constructor
    · intro i
      rw [← hf i, ← kill i (Q i f), recover, kill]
    · intro i j
      rw [← hf i, ← hf j, recover j f, recover i f, commute]
  · rintro ⟨fix,compat⟩
    have idem (i : I) (f : Obs I X) : reset b i (reset b i f) = reset b i f := by
      ext x
      simp [reset]
    obtain ⟨f,hf⟩ := YMReconstruct.simultaneous (reset b) (fun i => reset b i (r i))
      idem (commute b) (fun i => idem i _) compat
    exact ⟨f, fun i => by rw [← kill i f, hf, kill, fix]⟩
#print axioms commute
#print axioms image
end YMImage
