import Std
namespace WilsonDerivative
open Lean.Grind
variable {α R : Type} [CommRing R]

def moment (xs : List α) (w f : α → R) := (xs.map fun x => w x * f x).sum

theorem scoreIdentity (xs : List α) (w dw f s : α → R)
    (score : ∀ x, dw x = w x * s x) :
    moment xs dw f = moment xs w (fun x => f x * s x) := by
  unfold moment
  have eq : (fun x => dw x * f x) = (fun x => w x * (f x * s x)) := by
    funext x
    rw [score x]
    grind
  rw [eq]

/-- q is inverse total mass. The derivative of N = Z * mean is supplied. -/
theorem normalized (Z q N dZ dN mean dmean : R)
    (inv : q * Z = 1) (norm : mean = q * N)
    (product : dN = Z * dmean + dZ * mean) :
    dmean = q * dN - (q * N) * (q * dZ) := by
  rw [product, ← norm]
  grind

theorem finiteCovariance (xs : List α) (w dw f s : α → R) (q mean dmean : R)
    (score : ∀ x, dw x = w x * s x)
    (inv : q * (xs.map w).sum = 1)
    (norm : mean = q * moment xs w f)
    (product : moment xs dw f = (xs.map w).sum * dmean + (xs.map dw).sum * mean) :
    dmean = q * moment xs w (fun x => f x * s x) -
      (q * moment xs w f) * (q * moment xs w s) := by
  have mass : (xs.map dw).sum = moment xs w s := by
    unfold moment
    rw [funext score]
  rw [← scoreIdentity xs w dw f s score, ← mass]
  exact normalized _ _ _ _ _ _ _ inv norm product

#print axioms scoreIdentity
#print axioms normalized
#print axioms finiteCovariance
end WilsonDerivative
