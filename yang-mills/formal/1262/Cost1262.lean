import YMFaceData
noncomputable section
open Finset
namespace Cost1262

/-- A local dual with squared Bessel budget B and positive Haar signal z.
The layer has at most m members per link and at most s links per member. -/
theorem extract {R Z M D V z B b m s l : ℝ} (r : 0 ≤ R) (hZ : 0 ≤ Z)
    (hm : 0 ≤ m) (hs : 0 ≤ s) (hl : 0 < l) (hz : 0 < z)
    (hB : 0 ≤ B) (hb : 0 ≤ b)
    (gram : M ≤ B*Z) (pair : l^2*Z^2 ≤ b*M*R)
    (coeff : z*V ≤ Z) (count : D ≤ m*s*V) :
    l^2*z*D ≤ m*s*b*B*R := by
  have cut : l^2*Z ≤ b*B*R := by
    rcases hZ.eq_or_lt with h|h
    · rw [← h, mul_zero]
      positivity
    apply le_of_mul_le_mul_right _ h
    linarith only [pair, mul_le_mul_of_nonneg_right
      (mul_le_mul_of_nonneg_left gram hb) r]
  linarith only [mul_le_mul_of_nonneg_left count (show 0 ≤ l^2*z by positivity),
    mul_le_mul_of_nonneg_left coeff (show 0 ≤ m*s*l^2 by positivity),
    mul_le_mul_of_nonneg_left cut (show 0 ≤ m*s by positivity)]

/-- Assembly with a signed interaction budget independent of layer count.
D and R are energies and squared generator norms. -/
theorem assemble {ι : Type*} (I : Finset ι) (d r : ι → ℝ)
    {D R K a b : ℝ} (hk : 0 ≤ K) (ha : 0 ≤ a) (hb : 0 < b)
    (localBound : ∀ i ∈ I, d i ≤ K*r i)
    (upper : D ≤ a*(∑ i ∈ I, d i))
    (lower : b*(∑ i ∈ I, r i) ≤ R) :
    b*D ≤ a*K*R := by
  have h := sum_le_sum localBound
  rw [← Finset.mul_sum] at h
  linarith only [mul_le_mul_of_nonneg_left upper hb.le,
    mul_le_mul_of_nonneg_left h (show 0 ≤ b*a by positivity),
    mul_le_mul_of_nonneg_left lower (show 0 ≤ a*K by positivity)]

#print axioms extract
#print axioms assemble
end Cost1262
