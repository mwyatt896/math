import Std
namespace WilsonPinned

/-- Conditional scalar inputs: p is the sum of fixed-random mean dot
products, q the ordered random-random sum, a the mean length bound. -/
theorem meanBound (n a p q μ : Rat) (count : n = 3 ∨ n = 4)
    (hp : p ≤ n*a) (hq : q ≤ n*(n-1)*a^2)
    (mean : μ = n+1+2*p+q) :
    μ ≤ n+1+2*n*a+n*(n-1)*a^2 := by
  rcases count with h|h <;> subst n <;> grind

theorem highCount (n a μ : Rat) (count : n = 3 ∨ n = 4)
    (ha : 0 ≤ a) (cap : a ≤ 54/100)
    (bound : μ ≤ n+1+2*n*a+n*(n-1)*a^2) (high : 12 ≤ μ) :
    n = 4 ∧ μ ≤ 13 := by
  have h := Rat.mul_nonneg (show 0 ≤ 54/100-a by grind) (show 0 ≤ 54/100+a by grind)
  rcases count with e|e <;> subst n <;> grind

/-- s is the squared total mean including the fixed unit vector,
    d is the sum of individual random squared means. The dispersion
    hypothesis is the nonnegative sum of squared pair differences. -/
theorem linearFloor (n p q s d μ L : Rat)
    (total : s = 1+2*p+d+q) (mean : μ = n+s-d)
    (linear : L = (n-2)*s+2*(1+p)+d) (dispersion : 0 ≤ (n-1)*d-q) :
    (n-1)*(μ-n)+1 ≤ L := by
  rw [mean, linear, total]
  grind

theorem pinnedVariance (μ L linear pairs variance mad : Rat)
    (high : 12 ≤ μ) (floor : 3*(μ-4)+1 ≤ L)
    (hl : 12/100*L ≤ linear)
    (hp : 6*(2*(19/100)^2+2*(19/100)*(12/100)) ≤ pairs)
    (varianceEq : variance = 4*linear+4*pairs)
    (comparison : variance ≤ 14*mad) :
    148272/10000 ≤ variance ∧ 1059/1000 ≤ mad := by
  grind

#print axioms meanBound
#print axioms highCount
#print axioms linearFloor
#print axioms pinnedVariance
end WilsonPinned
