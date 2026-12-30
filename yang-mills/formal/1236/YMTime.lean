import YMPencil
import YMWitness
import YMRadial
import YMPhysicalGram
open YMFlip YMPencil YMPhysicalGram YMEntries MeasureTheory
namespace YMTime
theorem radial :
    let m := fun s : Int => YMRadial.normalized (0.447 * (s : ℝ))
    let response := (neighbors.map fun e =>
      |m (score (fun _ => 1) e) 1 / 2 - m (score flip e) 1 / 2|).sum
    1.20119 < response ∧ response < 1.20120 := by
  intro m
  apply YMWitness.joint m
  · unfold m
    norm_num
    exact YMRadial.valid _
  · unfold m
    norm_num
    exact YMRadial.valid _
variable {X : Type} [MeasurableSpace X] (μ : Measure X)
  (U : Bool × Bool → X → Mat)
noncomputable def lag (i j : Bool) :=
  gram μ U (false,i) (false,j) - (gram μ U (false,i) (true,j) + gram μ U (false,j) (true,i)) / 2
theorem compareTime (r x y : ℝ) :
    let G := fun i j => gram μ U (false,i) (false,j)
    let K := fun i j => (gram μ U (false,i) (true,j) + gram μ U (false,j) (true,i)) / 2
    let D := lag μ U
    (r*G false false ≤ D false false) →
    (r*G true true ≤ D true true) →
    (D false true - r*G false true)^2 ≤
      (D false false - r*G false false)*(D true true - r*G true true) →
    form (K false false) (K false true) (K true true) x y ≤
      (1-r)*form (G false false) (G false true) (G true true) x y := by
  intro G K D h1 h2 hd
  have h := YMPencil.compare _ _ _ _ _ _ r x y h1 h2 hd
  change r * form (G false false) (G false true) (G true true) x y ≤
    form (G false false - K false false) (G false true - K false true)
      (G true true - K true true) x y at h
  unfold form at *
  linarith
#print axioms radial
#print axioms compareTime
end YMTime
