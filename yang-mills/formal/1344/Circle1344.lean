import Gain1332
namespace Circle1344
theorem overlap (a b x y q : ℝ) (ha : 0 < a) (hq : q < 1)
    (hx : x ≤ q*a) (hy : y ≤ q*a) (cs : 2*b ≤ x+y) :
    0 < a-b ∧ (1-q)*a ≤ a-b := by
  constructor <;> nlinarith
#print axioms overlap
end Circle1344
