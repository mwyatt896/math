import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FieldSimp
import Mathlib.Data.Real.Basic

/- Scalar certificates in LVII. The integral estimates and comparison
   proof are outside this file. WilsonPairs.py checks the series. -/
namespace WyattPairs

-- Positive series weights. First factor 1/(4*(j+2)).
theorem secondMoment (j : ℝ) (hj : 0 ≤ j) :
    (2/3:ℝ)*(1/(4*(j+2)))^2 ≤ 1/(16*(j+2)*(j+3)) := by
  have h : 0 < j+2 := by linarith
  have k : 0 < j+3 := by linarith
  field_simp
  nlinarith

theorem curvature (x y : ℝ) (hx : 0 ≤ x) (h : x ≤ 1/8)
    (hy : (2/3)*x^2 ≤ y) :
    x^2-y ≤ 1/192 := by
  nlinarith [mul_nonneg (sub_nonneg.mpr h) (show 0 ≤ 1/8+x by linarith)]

-- P^{-1} has diagonal D and off-diagonal -rD.
theorem inversePair (p r : ℝ) (hp : 0 < p) (hr : 0 < 1-r^2) :
    let D := 1/(p*(1-r^2))
    D*p - r*D*(p*r) = 1 ∧ D*(p*r)-r*D*p = 0 := by
  dsimp only
  constructor
  · rw [show 1/(p*(1-r^2))*p - r*(1/(p*(1-r^2)))*(p*r) =
      (1/(p*(1-r^2)))*(p*(1-r^2)) by ring]
    exact one_div_mul_cancel (ne_of_gt (mul_pos hp hr))
  · ring

-- The four contributions to the block Schur decrease.
theorem revealPair (a b c d x y z w u : ℝ)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d)
    (hx : u ≤ x) (hy : u ≤ y) (hz : u ≤ z) (hw : u ≤ w) :
    u*((a+b)*(c+d)) ≤ a*x*c + a*y*d + b*z*c + b*w*d := by
  nlinarith only [mul_nonneg (mul_nonneg ha hc) (sub_nonneg.mpr hx),
    mul_nonneg (mul_nonneg ha hd) (sub_nonneg.mpr hy),
    mul_nonneg (mul_nonneg hb hc) (sub_nonneg.mpr hz),
    mul_nonneg (mul_nonneg hb hd) (sub_nonneg.mpr hw)]

-- The conservative comparison uses 2*r*D + 12*s < D.
theorem beyondSingle :
    let t : ℝ := 179/625
    let r := t/4
    let ε := t^2*(5*t)^2/96
    let p := 1/4 + 3*ε/10
    let D := 1/(p*(1-r^2))
    14*t > 4 ∧ D > 4 ∧ D > 2*r*D+12*t ∧
    (D-12*t)/(2*r*D) > 800/799 := by
  norm_num

-- a is the free-chain multiplier, x+y the sum of endpoint powers.
-- h = 3*beta, k = beta/4. The missing two tails are compensated
-- using the constant row sum at the threshold and the boundary bonds.
theorem pathRow (a x y h k : ℝ)
    (ha : 0 ≤ a) (hlt : a < 1)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (he : x+y ≤ 2)
    (ht : 1-a ≤ h*(1+a)) (hk : a ≤ k) :
    1 ≤ h*((1+a-a*(x+y))/(1-a)) + k*(x+y) := by
  have hp : 0 < 1-a := by linarith
  have hq : 0 < 1+a := by linarith
  have hn : 0 ≤ 1+a-a*(x+y) := by nlinarith
  have hb : a ≤ k*(1+a) := by nlinarith
  have ht' := mul_nonneg (sub_nonneg.mpr ht) hn
  have hk' := mul_nonneg (mul_nonneg (sub_nonneg.mpr hb) (add_nonneg hx hy)) hp.le
  rw [← mul_div_assoc, ← sub_le_iff_le_add, le_div_iff₀ hp]
  apply (mul_le_mul_iff_right₀ hq).mp
  nlinarith only [ht', hk']

theorem ceilingChecks :
    let t : ℝ := 2887/10000
    let a := t/(4+t^2/6)
    let u : ℝ := 2875/10000
    let v := u/(4+u^2/6)
    1-a < 3*t*(1+a) ∧ 4 < 13*u*(1+v) := by
  norm_num

#print axioms secondMoment
#print axioms curvature
#print axioms inversePair
#print axioms revealPair
#print axioms beyondSingle
#print axioms pathRow
#print axioms ceilingChecks
end WyattPairs
