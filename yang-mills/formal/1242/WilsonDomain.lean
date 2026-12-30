import Std
open Lean.Grind
namespace WilsonDomain

variable {Ω R : Type} [Field R] [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [OrderedRing R]

/-- Off the admissible class the values of E are arbitrary placeholders.
    No law of integration is required there. -/
structure Domain (Ω R : Type) [Field R] [LE R] where
  ok : (Ω → R) → Prop
  E : (Ω → R) → R
  one : ok (fun _ => 1)
  unit : E (fun _ => 1) = 1
  sum : ∀ {f g}, ok f → ok g → ok (fun x => f x + g x)
  smul : ∀ (a : R) {f}, ok f → ok (fun x => a * f x)
  square : ∀ {f}, ok f → ok (fun x => f x ^ 2)
  add : ∀ {f g}, ok f → ok g → E (fun x => f x + g x) = E f + E g
  scale : ∀ (a : R) {f}, ok f → E (fun x => a * f x) = a * E f
  pos : ∀ {f}, ok f → (∀ x, 0 ≤ f x) → 0 ≤ E f

variable (P : Domain Ω R) {f g : Ω → R}

theorem product (hf : P.ok f) (hg : P.ok g) : P.ok (fun x => f x * g x) := by
  have h := P.smul (1/2) (P.sum (P.square (P.sum hf hg))
    (P.smul (-1) (P.sum (P.square hf) (P.square hg))))
  have eq : (fun x => f x * g x) = (fun x => (1/2 : R) *
      ((f x + g x)^2 + (-1)*(f x ^ 2 + g x ^ 2))) := by
    funext x
    grind
  rw [eq]
  exact h

def center (f : Ω → R) (x : Ω) := f x - P.E f

omit [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R] in
theorem centered (hf : P.ok f) : P.ok (center P f) := by
  have he : center P f = fun x => f x + (-P.E f) * 1 := by
    funext x; unfold center; grind
  rw [he]
  exact P.sum hf (P.smul _ P.one)

theorem quadratic (hf : P.ok f) (hg : P.ok g) (u v : R) :
    0 ≤ u^2 * P.E (fun x => f x ^ 2) + (2*u*v) * P.E (fun x => f x * g x) +
      v^2 * P.E (fun x => g x ^ 2) := by
  have a := P.square hf
  have b := product P hf hg
  have c := P.square hg
  rw [← P.scale _ a, ← P.scale _ b, ← P.scale _ c,
      ← P.add (P.smul _ a) (P.smul _ b),
      ← P.add (P.sum (P.smul _ a) (P.smul _ b)) (P.smul _ c)]
  apply P.pos (P.sum (P.sum (P.smul _ a) (P.smul _ b)) (P.smul _ c))
  intro x
  have h : 0 ≤ (u*f x + v*g x)^2 := OrderedRing.sq_nonneg
  grind

theorem determinant (a b c : R) (ha : 0 ≤ a) (hc : 0 ≤ c)
    (q : ∀ u v : R, 0 ≤ u^2*a + (2*u*v)*b + v^2*c) : b^2 ≤ a*c := by
  by_cases neg : 0 < b^2 - a*c
  · by_cases z : a = 0
    · subst a
      have h := q (-(c+1)) b
      have := OrderedRing.mul_nonneg hc (show 0 ≤ b^2 from OrderedRing.sq_nonneg)
      grind
    have h := q b (-a)
    have := OrderedRing.mul_pos (show 0 < a by grind) neg
    grind
  grind

theorem cauchy (hf : P.ok f) (hg : P.ok g) :
    P.E (fun x => f x * g x) ^ 2 ≤
      P.E (fun x => f x ^ 2) * P.E (fun x => g x ^ 2) :=
  determinant _ _ _ (P.pos (P.square hf) (fun _ => OrderedRing.sq_nonneg))
    (P.pos (P.square hg) (fun _ => OrderedRing.sq_nonneg)) (quadratic P hf hg)

theorem centered_cauchy (hf : P.ok f) (hg : P.ok g) :
    P.E (fun x => center P f x * center P g x) ^ 2 ≤
      P.E (fun x => center P f x ^ 2) * P.E (fun x => center P g x ^ 2) :=
  cauchy P (centered P hf) (centered P hg)

#print axioms product
#print axioms centered
#print axioms quadratic
#print axioms determinant
#print axioms cauchy
#print axioms centered_cauchy
end WilsonDomain
