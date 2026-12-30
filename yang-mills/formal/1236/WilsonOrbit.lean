import Std
namespace WilsonOrbit
open Lean.Grind
variable {G X R : Type} [CommRing R]

/-- q is the reciprocal list length when the normalization hypothesis holds. -/
def avg (gs : List G) (act : G → X → X) (q : R) (f : X → R) (x : X) :=
  q * (gs.map fun g => f (act g x)).sum

theorem permSum {xs ys : List R} (h : xs.Perm ys) : xs.sum = ys.sum := by
  induction h with
  | nil => rfl
  | cons a _ ih => rw [List.sum_cons, List.sum_cons, ih]
  | swap a b xs => simp only [List.sum_cons]; grind
  | trans _ _ ih ik => exact ih.trans ik

theorem invariant (gs : List G) (mul : G → G → G) (act : G → X → X)
    (row : ∀ g, (gs.map (mul g)).Perm gs)
    (law : ∀ g h x, act h (act g x) = act (mul g h) x)
    (q : R) (f : X → R) (g : G) (x : X) :
    avg gs act q f (act g x) = avg gs act q f x := by
  have e := permSum ((row g).map (fun h => f (act h x)))
  simp only [List.map_map, Function.comp_def] at e
  unfold avg
  simp only [law, e]

theorem constantSum (gs : List G) (a : R) :
    (gs.map fun _ => a).sum = (gs.map fun _ => (1 : R)).sum * a := by
  induction gs with
  | nil => simp <;> grind
  | cons g gs ih =>
    simp only [List.map_cons, List.sum_cons]
    grind

theorem idempotent (gs : List G) (mul : G → G → G) (act : G → X → X)
    (row : ∀ g, (gs.map (mul g)).Perm gs)
    (law : ∀ g h x, act h (act g x) = act (mul g h) x)
    (q : R) (norm : q * (gs.map fun _ => (1 : R)).sum = 1) (f : X → R) :
    avg gs act q (avg gs act q f) = avg gs act q f := by
  funext x
  rw [avg]
  simp only [invariant gs mul act row law q f]
  rw [constantSum, ← Semiring.mul_assoc, norm, Semiring.one_mul]

#print axioms permSum
#print axioms invariant
#print axioms constantSum
#print axioms idempotent
end WilsonOrbit
