import Std
namespace WilsonProjection

/-- a,...,f are the coordinate second moments of a unit vector in six
    dimensions. Only the two discarded coordinates need lower bounds. -/
theorem projected (a b c d e f D : Rat)
    (norm : a+b+c+d+e+f = 1) (he : 1/D ≤ e) (hf : 1/D ≤ f) :
    a+b+c+d ≤ 1-2/D := by
  have eq : 2/D = 1/D + 1/D := by
    simp only [Rat.div_def]
    grind
  grind

/-- m is the squared length of the projected mean. -/
theorem centered (a b c d e f D m variance : Rat)
    (norm : a+b+c+d+e+f = 1) (he : 1/D ≤ e) (hf : 1/D ≤ f)
    (varId : variance = a+b+c+d-m) :
    variance ≤ 1-m-2/D := by
  have := projected a b c d e f D norm he hf
  grind

/-- Propagate the projected second moment through a squared field estimate.
    h is the expected inner product with the fixed external field. -/
theorem field (M D l h β : Rat) (hm : M ≤ 1-2/D) :
    l^2+2*β*h+β^2*M ≤ l^2+2*β*h+β^2-β^2*(2/D) := by
  have hs : 0 ≤ β^2 := Lean.Grind.OrderedRing.sq_nonneg
  have := Rat.mul_nonneg hs (show 0 ≤ 1-2/D-M by grind)
  grind

#print axioms projected
#print axioms centered
#print axioms field
end WilsonProjection
