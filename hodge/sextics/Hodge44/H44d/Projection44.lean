import Lean

namespace Projection44
/- Exact implications on already supplied maps. No geometric existence
   or comparison is asserted by the assumptions of these lemmas. -/
variable {R : Type} [Lean.Grind.CommRing R]
variable {V : Type}
attribute [local instance] Lean.Grind.Semiring.natCast

theorem dualSeparation {C : Type} (f : C → R) (functional : V → R)
    (toV : C → V) (pair : ∀ c, f c = functional (toV c))
    (span : (∀ c, functional (toV c) = 0) → ∀ v, functional v = 0)
    (detected : ∃ v, functional v ≠ 0) : ∃ c, f c ≠ 0 := by
  apply Classical.byContradiction
  intro h
  obtain ⟨v,hv⟩ := detected
  apply hv
  refine span ?_ v
  intro c
  rw [← pair c]
  exact Classical.byContradiction (fun hc => h ⟨c,hc⟩)

theorem rulingTrace (δ : R → R → R)
    (add : ∀ a b c d, δ (a+c) (b+d) = δ a b + δ c d)
    (scal : ∀ t a b, δ (t*a) (t*b) = t * δ a b)
    (diag : δ 1 1 = 0) (a b : R) :
    δ a b = (a-b)*δ 1 0 := by
  have h := add ((a-b)*1) ((a-b)*0) (b*1) (b*1)
  rw [scal,scal b,diag] at h
  have h1 : (a-b)*1+b*1 = a := by grind
  have h2 : (a-b)*0+b*1 = b := by grind
  rw [h1,h2] at h
  grind

theorem localTest (m a b z : R)
    (domain : ∀ x y : R, x*y = 0 → x=0 ∨ y=0)
    (unit : m ≠ 0) (h : z = m*(a-b)) :
    z ≠ 0 ↔ a ≠ b := by
  constructor
  · intro nz eq
    apply nz
    grind
  · intro diff eq
    have q := (domain m (a-b) (h.symm.trans eq)).resolve_left unit
    exact diff (by grind)

theorem twist (a b k : R) : (a+k)-(b+k) = a-b := by grind

theorem constantPairing (xs : List V) (f : V → R) (c : R)
    (constant : ∀ x ∈ xs, f x = c) :
    (xs.map f).sum = (Nat.cast xs.length : R)*c := by
  induction xs with
  | nil => simp; grind
  | cons x xs ih =>
    have he := constant x (by simp)
    have ht := ih (fun y hy => constant y (List.mem_cons_of_mem _ hy))
    simp only [List.map_cons,List.sum_cons,List.length_cons,he,ht]
    grind

theorem nonCancellation [Zero V] (xs : List V) (f : V → R) (c : R)
    (constant : ∀ x ∈ xs, f x = c)
    (integralDomain : ∀ x y : R, x*y = 0 → x=0 ∨ y=0)
    (nonzero : c ≠ 0) (size : (Nat.cast xs.length : R) ≠ 0)
    (six : (6:R) ≠ 0) (v h : V) (degree : R)
    (ambient : f h = 0) (atZero : f 0 = 0)
    (pair : f v = 6*(xs.map f).sum - (Nat.cast xs.length : R)*degree*(f h)) :
    v ≠ 0 := by
  rw [constantPairing xs f c constant,ambient] at pair
  intro hv
  rw [hv,atZero] at pair
  have e : (6:R)*((Nat.cast xs.length : R)*c) = 0 := by grind
  have q := (integralDomain _ _ e).resolve_left six
  exact nonzero ((integralDomain _ _ q).resolve_left size)

theorem degreeRemoval (n d : R) : 6*(n*d)-n*d*6 = 0 := by grind

-- b = sum over the orbit of S dot gS. The unnormalized primitive class
-- has self-intersection 6 n (6b - n d²). This uses n=|G| with repeats.
theorem integralSquare (n d b : R) :
    36*(n*b)-12*(n*d)*(n*d)+6*(n*d)^2 = 6*n*(6*b-n*d^2) := by grind

theorem counts : 6^4=1296 ∧ 1296=81*16 ∧ 6*1296=7776 := by decide

-- If α is nonzero on a degree-zero test s and zero on the ambient
-- vector h, then it distinguishes multiples of s in their span.
theorem detectSpan (a b f : R)
    (domain : ∀ x y : R, x*y = 0 → x=0 ∨ y=0)
    (six : (6:R) ≠ 0) (degree : 6*a = 0) (test : b*f = 0)
    (probe : f ≠ 0) : a = 0 ∧ b = 0 :=
  ⟨(domain _ _ degree).resolve_left six,(domain _ _ test).resolve_right probe⟩

-- Local contribution of each exceptional quadric in Bl X.
theorem exceptionalContribution (a b : R) :
    (a+b)^2-2*(2*a*b)=(a-b)^2 := by grind

def sumOver (xs : List (R × R)) (z : R → R → R) :=
    (xs.map (fun p => z p.1 p.2)).sum

theorem diagonalSelfIntersection (xs : List (R × R)) (h s : R)
    (self : s - sumOver xs (fun a b => (a+b)^2) =
              2*h - 2*sumOver xs (fun a b => 2*a*b)) :
    s = 2*h + sumOver xs (fun a b => (a-b)^2) := by
  have e : sumOver xs (fun a b => (a+b)^2) - 2*sumOver xs (fun a b => 2*a*b) =
            sumOver xs (fun a b => (a-b)^2) := by
    clear self
    induction xs with
    | nil => simp [sumOver]; grind
    | cons x xs ih =>
      simp only [sumOver, List.map_cons, List.sum_cons] at ih ⊢
      have q := exceptionalContribution x.1 x.2
      grind
  grind

-- Matched twists representing a check that an ambient divisor gives zero.
theorem ambientCheck (n m : R) : 6*(n*(24*m^2))-n*(12*m)^2=0 := by grind
end Projection44
