import YMTraceBoxMinorSlab

/-! Decorrelation of opposite-slice tests from a periodic transfer slab.
No spectral list enters the estimate. -/
open MeasureTheory YMReference
noncomputable section
namespace YMTraceBox.Minors
variable {X : Type} [TopologicalSpace X] [CompactSpace X] [MeasurableSpace X]
    [BorelSpace X] [SecondCountableTopology X] [T2Space X]
    (μ : Measure X) [IsProbabilityMeasure μ]

abbrev Pair (X : Type) := (X × X) × (X × X)
def A (K : X × X → ℝ) (z : Pair X) := K (z.1.1,z.2.1) * K (z.1.2,z.2.2)
def B (K : X × X → ℝ) (z : Pair X) := K (z.1.2,z.2.1) * K (z.1.1,z.2.2)
def W (f g : X → ℝ) (z : Pair X) := f z.1.1 * g z.2.1
def row (K : X × X → ℝ) (g : X → ℝ) (x : X) := ∫ y, g y * K (x,y)^2 ∂μ
def raw (K : X × X → ℝ) (f g : X → ℝ) := ∫ x, f x * row μ K g x ∂μ
local notation "ν" => Measure.prod (Measure.prod μ μ) (Measure.prod μ μ)
variable (K : X × X → ℝ) (h : Continuous K)
    (f g : X → ℝ) (hf : Continuous f) (hg : Continuous g)

include h hf hg in
omit [T2Space X] in
theorem direct :
    (∫ z, W f g z * A K z ^ 2 ∂ν) = raw μ K f g * diag μ (sqK μ K) := by
  rw [integral_prod (fun z => W f g z * A K z ^ 2) (ic ν (by unfold A W; fun_prop))]
  have he (x : X × X) : (∫ y, W f g (x,y) * A K (x,y)^2 ∂μ.prod μ) =
      (f x.1 * row μ K g x.1) * sqK μ K (x.2,x.2) := by
    unfold row sqK bil
    rw [mul_assoc, ← integral_prod_mul (fun y => g y * K (x.1,y)^2)
      (fun y => K (x.2,y)*K (x.2,y)), ← integral_const_mul]
    apply integral_congr_ae
    filter_upwards with y
    unfold W A
    ring
  simp_rw [he]
  exact integral_prod_mul (fun x => f x * row μ K g x) (fun y => sqK μ K (y,y))

include h hf hg in
omit [T2Space X] in
theorem crossed :
    (∫ z, W f g z * B K z ^ 2 ∂ν) = raw μ K f (fun _ => 1) * raw μ K (fun _ => 1) g := by
  rw [integral_prod (fun z => W f g z * B K z ^ 2) (ic ν (by unfold B W; fun_prop))]
  have he (x : X × X) : (∫ y, W f g (x,y) * B K (x,y)^2 ∂μ.prod μ) =
      (f x.1 * row μ K (fun _ => 1) x.1) * (1 * row μ K g x.2) := by
    unfold row
    rw [one_mul, mul_assoc, mul_comm (∫ y, 1 * K (x.1,y)^2 ∂μ),
      ← integral_prod_mul (fun y => g y * K (x.2,y)^2)
      (fun y => 1 * K (x.1,y)^2), ← integral_const_mul]
    apply integral_congr_ae
    filter_upwards with y
    unfold W B
    ring
  simp_rw [he]
  exact integral_prod_mul (fun x => f x * row μ K (fun _ => 1) x) (fun y => 1*row μ K g y)

include h in
theorem minorNorm :
    (∫ z, (minor K z)^2 ∂ν) =
    2 * ((diag μ (sqK μ K))^2 - diag μ (sqK μ (sqK μ K))) := by
  rw [← diagMinor μ (sqCont μ h) (sqSym μ K)]
  rw [integral_prod _ (ic ν (show Continuous (fun z => (minor K z)^2) from (minorCont h).pow 2))]
  unfold diag
  rw [← integral_const_mul]
  apply integral_congr_ae
  filter_upwards with z
  simp_rw [sq]
  exact congrFun (squareMinor μ h) (z,z)

omit [T2Space X] [SecondCountableTopology X] in
theorem weighted (a b w : X → ℝ) (ha : Continuous a) (hb : Continuous b) (hw : Continuous w)
    {r : ℝ} (hr : ∀ z, |w z| ≤ r) :
    ((∫ z, w z * a z ^ 2 ∂μ) - (∫ z, w z * b z ^ 2 ∂μ)) ^ 2 ≤
      (∫ z, (a z - b z)^2 ∂μ) * (2*r^2 * ((∫ z, a z^2 ∂μ) + ∫ z, b z^2 ∂μ)) := by
  have hcs := continuousCS μ (fun z => a z - b z) (fun z => w z * (a z + b z))
    (ha.sub hb) (hw.mul (ha.add hb))
  have he (z : X) : (a z - b z)*(w z*(a z + b z)) = w z*a z^2 - w z*b z^2 := by ring
  simp_rw [he] at hcs
  erw [integral_sub (ic _ (hw.mul (ha.pow 2))) (ic _ (hw.mul (hb.pow 2)))] at hcs
  refine hcs.trans (mul_le_mul_of_nonneg_left ?_ (integral_nonneg fun z => sq_nonneg _))
  erw [← integral_add (ic _ (ha.pow 2)) (ic _ (hb.pow 2)), ← integral_const_mul]
  refine integral_mono (ic μ (by fun_prop)) (ic μ (by fun_prop)) ?_
  intro x
  change (w x*(a x+b x))^2 ≤ 2*r^2*(a x ^ 2 + b x ^ 2)
  rw [mul_pow]
  have hx := pow_le_pow_left₀ (abs_nonneg _) (hr x) 2
  rw [sq_abs] at hx
  apply (mul_le_mul_of_nonneg_right hx (sq_nonneg _)).trans
  rw [mul_comm (2:ℝ) (r^2), mul_assoc]
  apply mul_le_mul_of_nonneg_left _ (sq_nonneg _)
  nlinarith [sq_nonneg (a x - b x)]

include h hf hg in
theorem opposite {r : ℝ} (hr : ∀ x y, |f x * g y| ≤ r) :
    (raw μ K f g * diag μ (sqK μ K) - raw μ K f (fun _ => 1) * raw μ K (fun _ => 1) g) ^ 2 ≤
      8*r^2*(diag μ (sqK μ K))^2*((diag μ (sqK μ K))^2 - diag μ (sqK μ (sqK μ K))) := by
  have cs := weighted ν (A K) (B K) (W f g) (by unfold A; fun_prop) (by unfold B; fun_prop)
    (by unfold W; fun_prop) (fun z => hr z.1.1 z.2.1)
  have h1 : raw μ K (fun _ => 1) (fun _ => 1) = diag μ (sqK μ K) := by
    simp [raw, row, diag, sqK, bil, sq]
  have ha := direct μ K h (fun _ => 1) (fun _ => 1) continuous_const continuous_const
  have hb := crossed μ K h (fun _ => 1) (fun _ => 1) continuous_const continuous_const
  rw [h1] at ha hb
  simp only [W,one_mul] at ha hb
  rw [direct μ K h f g hf hg, crossed μ K h f g hf hg, ha, hb] at cs
  change _ ≤ (∫ z, (minor K z)^2 ∂ν) * _ at cs
  rw [minorNorm μ K h] at cs
  exact cs.trans (le_of_eq (by ring))

theorem normalize {a b c r z p : ℝ} (hz : 0 < z) (hp : 0 < p)
    (h : (a*z-b*c)^2 ≤ 8*r^2*z^2*(z^2-p)) :
    (a/z-(b/z)*(c/z))^2 ≤ 8*r^2*(2*Real.log z-Real.log p) := by
  have ht := Real.log_le_sub_one_of_pos (show 0 < p/z^2 by positivity)
  rw [Real.log_div hp.ne' (by positivity), Real.log_pow, Nat.cast_ofNat] at ht
  have ht' : 1-p/z^2 ≤ 2*Real.log z-Real.log p := by linarith
  refine le_trans ?_ (mul_le_mul_of_nonneg_left ht' (by positivity : 0 ≤ 8*r^2))
  field_simp
  linarith only [h]

include h hf hg in
theorem decorrelation {r : ℝ} (hr : ∀ x y, |f x * g y| ≤ r)
    {z p : ℝ} (hz : 0 < z) (hp : 0 < p) (zid : z = diag μ (sqK μ K))
    (pid : p = diag μ (sqK μ (sqK μ K))) :
    (raw μ K f g/z - (raw μ K f (fun _ => 1)/z)*(raw μ K (fun _ => 1) g/z))^2 ≤
      8*r^2*(2*Real.log z-Real.log p) := by
  subst z p
  exact normalize hz hp (opposite μ K h f g hf hg hr)

open YMBoxPilot

/- Endpoint covariance at arbitrary dyadic enlargements of the reference
cube. The actual opposite-slice law has density K(x,y)^2 / z. -/
include h hf hg in
theorem cubeCovariance (L : SlabLaw) {n : ℕ} (hn : L.m ≤ n)
    (small : delta (L.box n) ≤ 1/1120) (k : ℕ) {r : ℝ} (hr : ∀ x y, |f x * g y| ≤ r)
    {z p : ℝ} (hz : 0 < z) (hp : 0 < p) (zid : z = diag μ (sqK μ K))
    (pid : p = diag μ (sqK μ (sqK μ K)))
    (cube : Real.log z = L.Z (n*2^k) (n*2^k) (n*2^k) (n*2^k))
    (twice : Real.log p = L.Z (n*2^k*2) (n*2^k) (n*2^k) (n*2^k)) :
    560 * (raw μ K f g/z - (raw μ K f (fun _ => 1)/z)*(raw μ K (fun _ => 1) g/z))^2 ≤
      r^2 * (1/2:ℝ)^(2^k : ℕ) := by
  have bound := decorrelation μ K h f g hf hg hr hz hp zid pid
  have ht := L.scaledSide hn k
  have hcy := L.cycle (n*2^k*2) _ _ _ (by omega) ht ht ht
  have eq : 2*Real.log z - Real.log p = defect (L.box (n*2^k)) 0 := by
    rw [cube, twice, hcy]
    rfl
  rw [eq] at bound
  have b := L.deltaBound hn small k
  have hh := (L.step ht).previous
  rw [telescoping] at b
  have first : 560 * (8 * defect (L.box (n*2^k)) 0) ≤ (1/2:ℝ)^(2^k : ℕ) := by
    linarith only [b, hh 1 (by decide), hh 2 (by decide), hh 3 (by decide)]
  linarith only [bound, mul_le_mul_of_nonneg_left first (sq_nonneg r)]

#print axioms cubeCovariance
#print axioms direct
#print axioms crossed
#print axioms minorNorm
#print axioms weighted
#print axioms opposite
#print axioms normalize
#print axioms decorrelation
end YMTraceBox.Minors


