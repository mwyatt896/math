import Std
namespace WilsonResolvent

theorem diff (k d a : Rat) (hd : 0 < d) (ha : 0 < d+a) :
    k/d - k/(d+a) = k*a/(d*(d+a)) := by grind

theorem nn (x y : Rat) (hx : 0 ≤ x) (hy : 0 < y) : 0 ≤ x/y := by
  have eq := Rat.div_mul_cancel (a := x) (show y ≠ 0 by grind)
  by_cases h : x/y < 0
  · have neg := Rat.mul_pos (show 0 < -(x/y) by grind) hy
    grind
  grind

theorem anti (k x y : Rat) (hk : 0 ≤ k) (hx : 0 < x) (hy : x ≤ y) :
    k/y ≤ k/x := by
  have h := diff k x (y-x) hx (by grind)
  have hn := nn _ _ (Rat.mul_nonneg hk (show 0 ≤ y-x by grind))
    (Rat.mul_pos hx (show 0 < x+(y-x) by grind))
  grind

theorem saving (k d a H : Rat) (hk : 0 ≤ k) (hd : 0 < d) (ha : 0 ≤ a)
    (cap : d+a ≤ H) : k*a/(H*H) ≤ k/d - k/(d+a) := by
  rw [diff k d a hd (by grind)]
  apply anti (k*a) _ _ (Rat.mul_nonneg hk ha) (Rat.mul_pos hd (by grind))
  have h := Rat.mul_le_mul_of_nonneg_left cap (show 0 ≤ d by grind)
  have j := Rat.mul_le_mul_of_nonneg_left (show d ≤ H by grind) (show 0 ≤ H by grind)
  grind

theorem epsilonCost (k d e L : Rat) (hk : 0 ≤ k) (hl : 0 < L) (hd : L ≤ d)
    (he : 0 ≤ e) (small : 100*e ≤ L) :
    k/(d-e) - k/d ≤ (100/99 : Rat)*k*e/(L*L) := by
  have id := diff k (d-e) e (by grind) (by grind)
  have h := Rat.mul_le_mul_of_nonneg_left hd (show 0 ≤ d-e by grind)
  have j := Rat.mul_le_mul_of_nonneg_left (show 99*L/100 ≤ d-e by grind) (show 0 ≤ L by grind)
  have q := Rat.mul_pos hl hl
  have b := anti (k*e) (99*(L*L)/100) ((d-e)*(d-e+e)) (Rat.mul_nonneg hk he) (by grind) (by grind)
  have eq : k*e/(99*(L*L)/100) = (100/99 : Rat)*k*e/(L*L) := by grind
  grind

/-- Use L = K/B and H = K/a + 25w. Here g is w times the
    conditional deviation floor. -/
theorem safety (k g L H : Rat) (hk : 0 ≤ k) (hg : 0 ≤ g)
    (hl : 0 < L) (hh : 0 < H) :
    (100/99 : Rat)*k*((95/100 : Rat)*g*(L/H)^2)/(L*L) ≤ k*g/(H*H) := by
  have l2 := Rat.mul_pos hl hl
  have h2 := Rat.mul_pos hh hh
  have pos := nn _ _ (Rat.mul_nonneg hk hg) (Rat.mul_pos hh hh)
  have eq : (100/99 : Rat)*k*((95/100 : Rat)*g*(L/H)^2)/(L*L) =
      (95/99 : Rat)*(k*g/(H*H)) := by grind
  grind

#print axioms diff
#print axioms nn
#print axioms anti
#print axioms saving
#print axioms epsilonCost
#print axioms safety
end WilsonResolvent
