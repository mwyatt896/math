import Std
open Lean.Grind
namespace WilsonSchur
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [OrderedRing R]
variable {ι κ : Type}

def total (s : List ι) (f : ι → R) := (s.map f).sum

theorem young (w x y : R) (hw : 0 ≤ w) :
    2*w*x*y ≤ w*x^2 + w*y^2 := by
  have h : 0 ≤ (x-y)^2 := OrderedRing.sq_nonneg
  have := OrderedRing.mul_nonneg hw h
  grind

theorem row (s : List κ) (w y : κ → R) (x : R)
    (hw : ∀ j, 0 ≤ w j) :
    2*total s (fun j => w j*x*y j) ≤
      total s w*x^2 + total s (fun j => w j*(y j)^2) := by
  induction s with
  | nil => simp [total] <;> grind
  | cons j s ih =>
    have := young (w j) x (y j) (hw j)
    simp [total] at ih ⊢
    grind

omit [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R] in
theorem split (s : List κ) (f g y : κ → R) :
    total s (fun j => (f j + g j)*(y j)^2) =
    total s (fun j => f j*(y j)^2) + total s (fun j => g j*(y j)^2) := by
  induction s with
  | nil => simp [total] <;> grind
  | cons j s ih =>
    simp [total] at ih ⊢
    grind

theorem rows (s : List ι) (t : List κ) (w : ι → κ → R) (x : ι → R) (y : κ → R)
    (hw : ∀ i j, 0 ≤ w i j) (a : R) (ha : ∀ i, total t (w i) ≤ a) :
    2*total s (fun i => total t (fun j => w i j*x i*y j)) ≤
    a*total s (fun i => (x i)^2) + total t (fun j => total s (fun i => w i j)*(y j)^2) := by
  induction s with
  | nil => induction t <;> simp_all [total] <;> grind
  | cons i s ih =>
    have h := row t (w i) y (x i) (hw i)
    have hs := split t (w i) (fun j => total s (fun k => w k j)) y
    have hp := OrderedRing.mul_nonneg (show 0 ≤ a - total t (w i) by grind)
      (show 0 ≤ (x i)^2 from OrderedRing.sq_nonneg)
    simp [total] at ih h hs hp ⊢
    grind

theorem schur (s : List ι) (t : List κ) (w : ι → κ → R) (x : ι → R) (y : κ → R)
    (hw : ∀ i j, 0 ≤ w i j) (a b : R) (ha : ∀ i, total t (w i) ≤ a)
    (hb : ∀ j, total s (fun i => w i j) ≤ b) :
    2*total s (fun i => total t (fun j => w i j*x i*y j)) ≤
    a*total s (fun i => (x i)^2) + b*total t (fun j => (y j)^2) := by
  have h := rows s t w x y hw a ha
  have hc (u : List κ) : total u (fun j => total s (fun i => w i j)*(y j)^2)
      ≤ b*total u (fun j => (y j)^2) := by
    induction u with
    | nil => simp [total] <;> grind
    | cons j u ih =>
      have hb0 := hb j
      have hp := OrderedRing.mul_nonneg (show 0 ≤ b - total s (fun i => w i j) by grind)
        (show 0 ≤ (y j)^2 from OrderedRing.sq_nonneg)
      simp [total] at ih hp ⊢
      grind
  have := hc t
  grind

#print axioms young
#print axioms row
#print axioms split
#print axioms rows
#print axioms schur
end WilsonSchur
