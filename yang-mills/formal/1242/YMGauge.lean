import Mathlib.Algebra.Group.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

namespace YMGauge
variable {V E G R P : Type*} [Group G]

def gauge (src dst : E → V) (g : V → G) (U : E → G) (e : E) : G :=
  g (src e) * U e * (g (dst e))⁻¹

/-- The oriented boundary follows a, b, then c and d backwards. -/
structure Face (src dst : E → V) (a b c d : E) : Prop where
  ab : dst a = src b
  bc : dst b = dst c
  cd : src c = dst d
  da : src d = src a

variable {src dst : E → V} {a b c d : E}

theorem plaquette_conjugate (h : Face src dst a b c d) (g : V → G) (U : E → G) :
    let W := gauge src dst g U
    W a * W b * (W c)⁻¹ * (W d)⁻¹ =
    g (src a) * (U a * U b * (U c)⁻¹ * (U d)⁻¹) * (g (src a))⁻¹ := by
  simp [gauge, h.ab, h.bc, h.cd, h.da, mul_assoc]

theorem plaquette_invariant (h : Face src dst a b c d) (g : V → G) (U : E → G)
    (tr : G → R) (ht : ∀ x y, tr (x * y * x⁻¹) = tr y) :
    let W := gauge src dst g U
    tr (W a * W b * (W c)⁻¹ * (W d)⁻¹) = tr (U a * U b * (U c)⁻¹ * (U d)⁻¹) :=
  (congrArg tr (plaquette_conjugate h g U)).trans (ht _ _)

theorem action_invariant [Fintype P] [AddCommMonoid R] (A B C D : P → E)
    (h : ∀ p, Face src dst (A p) (B p) (C p) (D p)) (g : V → G) (U : E → G)
    (tr : G → R) (ht : ∀ x y, tr (x * y * x⁻¹) = tr y) :
    let W := gauge src dst g U
    (∑ p, tr (W (A p) * W (B p) * (W (C p))⁻¹ * (W (D p))⁻¹)) =
    ∑ p, tr (U (A p) * U (B p) * (U (C p))⁻¹ * (U (D p))⁻¹) :=
  Finset.sum_congr rfl (fun p _ => plaquette_invariant (h p) g U tr ht)

#print axioms plaquette_conjugate
#print axioms plaquette_invariant
#print axioms action_invariant
end YMGauge
