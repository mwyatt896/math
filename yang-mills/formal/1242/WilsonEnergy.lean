import Std
open Lean.Grind
namespace WilsonEnergy
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [OrderedRing R]
variable {ι : Type}

def total (s : List ι) (f : ι → R) := (s.map f).sum

/-- The signed upper triangle is grouped by its first layer. -/
def defect (s : List ι) (diag cross : ι → R) :=
  total s (fun i => diag i + 2*cross i)

omit [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R] in
theorem recombine (s : List ι) (d u : ι → R) :
    defect s d u = total s d + 2*total s u := by
  induction s with
  | nil => simp [defect, total] <;> grind
  | cons i s ih =>
    simp [defect, total] at ih ⊢
    grind

theorem diagonalFloor (s : List ι) (d n : ι → R) (g : R)
    (floor : ∀ i, g*n i ≤ d i) : g*total s n ≤ total s d := by
  induction s with
  | nil => simp [total] <;> grind
  | cons i s ih =>
    have hi := floor i
    simp [total] at ih ⊢
    grind

theorem charge (s : List ι) (u c : ι → R) (major : ∀ i, -u i ≤ c i) :
    -total s u ≤ total s c := by
  induction s with
  | nil => simp [total] <;> grind
  | cons i s ih =>
    have hi := major i
    simp [total] at ih ⊢
    grind

theorem gap (s : List ι) (d n u c : ι → R) (g a b : R)
    (floor : ∀ i, g*n i ≤ d i) (major : ∀ i, -u i ≤ c i)
    (schur : 2*total s c ≤ a*total s d + b*total s d)
    (budget : a+b ≤ 1) :
    (1-a-b)*g*total s n ≤ defect s d u := by
  have hc := charge s u c major
  have hf := diagonalFloor s d n g floor
  have hp := OrderedRing.mul_nonneg (show 0 ≤ 1-a-b by grind)
    (show 0 ≤ total s d - g*total s n by grind)
  rw [recombine]
  grind

theorem halfGap (s : List ι) (d n u c : ι → R) (g : R)
    (floor : ∀ i, g*n i ≤ d i) (major : ∀ i, -u i ≤ c i)
    (schur : 4*total s c ≤ total s d) :
    g*total s n ≤ 2*defect s d u := by
  have hc := charge s u c major
  have hf := diagonalFloor s d n g floor
  rw [recombine]
  grind

#print axioms recombine
#print axioms diagonalFloor
#print axioms charge
#print axioms gap
#print axioms halfGap
end WilsonEnergy
