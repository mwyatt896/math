import Std
open Lean.Grind
namespace WilsonMinor
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [OrderedRing R]

/-- Scalar consequence of T = δΠ + (1−δ)Q with Πf = 0.
    m and s denote the conditional first and second moments under Q. -/
theorem centered (δ t m s : R) (split : t = δ*0 + (1-δ)*m)
    (variance : 0 ≤ s - m^2) : t^2 ≤ (1-δ)^2*s := by
  rw [split]
  have h := OrderedRing.mul_nonneg (show 0 ≤ (1-δ)^2 from OrderedRing.sq_nonneg) variance
  grind

variable {ι : Type}
def avg (rows : List ι) (w f : ι → R) : R := (rows.map fun i => w i * f i).sum

/-- Stationarity supplies the identity for the weighted second moment. -/
theorem transfer (rows : List ι) (w t m s : ι → R) (δ energy : R)
    (weights : ∀ i, 0 ≤ w i)
    (split : ∀ i, t i = δ*0 + (1-δ)*m i)
    (variance : ∀ i, 0 ≤ s i - (m i)^2)
    (stationary : avg rows w s = energy) :
    avg rows w (fun i => (t i)^2) ≤ (1-δ)^2*energy := by
  subst energy
  induction rows with
  | nil => simp [avg] <;> grind
  | cons i rows ih =>
    have h := OrderedRing.mul_le_mul_of_nonneg_left
      (centered δ (t i) (m i) (s i) (split i) (variance i)) (weights i)
    simp [avg] at ih ⊢
    grind

theorem strictFactor (δ : R) (lo : 0 < δ) (hi : δ ≤ 1) : (1-δ)^2 < 1 := by
  have h := OrderedRing.mul_pos lo (show 0 < 2-δ by grind)
  grind

#print axioms centered
#print axioms transfer
#print axioms strictFactor
end WilsonMinor
