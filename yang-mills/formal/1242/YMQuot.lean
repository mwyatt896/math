import YMGauge
open YMGauge
namespace YMQuot
variable {V E G R : Type*} [Group G] (src dst : E → V)

def orbit : Setoid (E → G) where
  r U W := ∃ g : V → G, gauge src dst g U = W
  iseqv := by
    constructor
    · intro U
      exact ⟨fun _ => 1, by funext e; simp [gauge]⟩
    · rintro U W ⟨g, rfl⟩
      exact ⟨fun v => (g v)⁻¹, by funext e; simp [gauge, mul_assoc]⟩
    · rintro U W Z ⟨g, rfl⟩ ⟨k, rfl⟩
      exact ⟨fun v => k v * g v, by funext e; simp [gauge, mul_assoc]⟩

def project (U : E → G) := Quotient.mk (orbit src dst) U

theorem same_iff (U W : E → G) :
    project src dst U = project src dst W ↔ ∃ g, gauge src dst g U = W :=
  by
    constructor
    · exact Quotient.exact
    · intro h
      unfold project
      apply Quotient.sound
      exact h

variable {src dst} {a b c d : E}
def plaquette (h : Face src dst a b c d) (tr : G → R)
    (ht : ∀ x y, tr (x*y*x⁻¹) = tr y) :
    Quotient (orbit (G := G) src dst) → R :=
  Quotient.lift (fun U => tr (U a * U b * (U c)⁻¹ * (U d)⁻¹)) (by
    rintro U W ⟨g, rfl⟩
    exact (plaquette_invariant h g U tr ht).symm)

theorem plaquette_project (h : Face src dst a b c d) (tr : G → R)
    (ht : ∀ x y, tr (x*y*x⁻¹) = tr y) (U : E → G) :
    plaquette h tr ht (project src dst U) = tr (U a * U b * (U c)⁻¹ * (U d)⁻¹) := rfl

#print axioms orbit
#print axioms same_iff
#print axioms plaquette
#print axioms plaquette_project
end YMQuot
