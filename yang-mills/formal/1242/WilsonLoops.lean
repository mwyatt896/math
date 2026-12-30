import Std

namespace WilsonLoops

/- Hamilton quaternions. The scalar part is the normalized trace. -/
open Lean.Grind
structure Q (R : Type) where
  r : R
  i : R
  j : R
  k : R

variable {R : Type} [CommRing R]
def mul (a b : (Q R)) : (Q R) :=
  ⟨a.r*b.r-a.i*b.i-a.j*b.j-a.k*b.k,
   a.r*b.i+a.i*b.r+a.j*b.k-a.k*b.j,
   a.r*b.j-a.i*b.k+a.j*b.r+a.k*b.i,
   a.r*b.k+a.i*b.j-a.j*b.i+a.k*b.r⟩
infixl:70 " ⋆ " => mul

def star (a : (Q R)) : (Q R) := ⟨a.r,-a.i,-a.j,-a.k⟩
def one : (Q R) := ⟨1,0,0,0⟩
def IsUnit (a : (Q R)) := a.r*a.r+a.i*a.i+a.j*a.j+a.k*a.k = 1

theorem cyclic (a b : (Q R)) : (a ⋆ b).r = (b ⋆ a).r := by
  unfold mul
  grind

theorem assoc (a b c : (Q R)) : (a ⋆ b) ⋆ c = a ⋆ (b ⋆ c) := by
  unfold mul
  congr 1 <;> grind

theorem cancel (a : (Q R)) (h : IsUnit a) : star a ⋆ a = one := by
  unfold IsUnit at h
  unfold mul star one
  congr 1 <;> grind

theorem cancel' (a : (Q R)) (h : IsUnit a) : a ⋆ star a = one := by
  unfold IsUnit at h
  unfold mul star one
  congr 1 <;> grind

theorem left (a : (Q R)) : one ⋆ a = a := by
  cases a
  unfold one mul
  congr 1 <;> grind

theorem right (a : (Q R)) : a ⋆ one = a := by
  cases a
  unfold one mul
  congr 1 <;> grind

variable {V : Type}
def hol (U : V → V → (Q R)) (x : V) : List V → (Q R)
  | [] => one
  | y :: ys => U x y ⋆ hol U y ys

def gauge (g : V → (Q R)) (U : V → V → (Q R)) (x y : V) :=
  g x ⋆ U x y ⋆ star (g y)

theorem transport (g : V → (Q R)) (h : ∀ x, IsUnit (g x))
    (U : V → V → (Q R)) (x : V) (p : List V) :
    hol (gauge g U) x p = g x ⋆ hol U x p ⋆ star (g (p.getLastD x)) := by
  induction p generalizing x with
  | nil => rw [hol, hol, right]; exact (cancel' _ (h x)).symm
  | cons y ys ih =>
    rw [hol, gauge, ih, hol, assoc, ← assoc (star (g y)),
        ← assoc (star (g y)), cancel _ (h y), left, assoc, assoc, assoc]
    cases ys <;> rfl

theorem wilsonInvariant (g : V → (Q R)) (h : ∀ x, IsUnit (g x))
    (U : V → V → (Q R)) (x : V) (p : List V) (closed : p.getLastD x = x) :
    (hol (gauge g U) x p).r = (hol U x p).r := by
  rw [transport g h, closed, cyclic, ← assoc, cancel _ (h x), left]

#print axioms assoc
#print axioms left
#print axioms right
#print axioms cancel
#print axioms cancel'
#print axioms cyclic
#print axioms transport
#print axioms wilsonInvariant
end WilsonLoops

namespace WilsonLoops
open Lean.Grind
variable {R : Type} [CommRing R]
def dot (a b : Q R) := a.i*b.i+a.j*b.j+a.k*b.k
def volume (a b c : Q R) :=
  (a.j*b.k-a.k*b.j)*c.i + (a.k*b.i-a.i*b.k)*c.j + (a.i*b.j-a.j*b.i)*c.k

theorem dotTrace (a b : Q R) : dot a b = a.r*b.r - (mul a b).r := by
  unfold dot mul
  grind

theorem volumeTrace (a b c : Q R) :
    volume a b c = a.r*b.r*c.r - dot a b*c.r - a.r*dot b c -
    b.r*dot a c - (mul (mul a b) c).r := by
  unfold volume dot mul
  grind
#print axioms dotTrace
#print axioms volumeTrace
end WilsonLoops

namespace WilsonLoops
open Lean.Grind
variable {R : Type} [CommRing R]
def normSq (a : Q R) := a.r^2+a.i^2+a.j^2+a.k^2
theorem normProduct (a b : Q R) : normSq (mul a b) = normSq a * normSq b := by
  unfold normSq mul
  grind
theorem normStar (a : Q R) : normSq (star a) = normSq a := by
  unfold normSq star
  grind
theorem unitSandwich (a u b : Q R) (ha : normSq a = 1) (hb : normSq b = 1) :
    normSq (mul a (mul (star u) b)) = normSq u := by
  rw [normProduct, normProduct, normStar, ha, hb]
  grind
#print axioms normProduct
#print axioms normStar
#print axioms unitSandwich
end WilsonLoops
