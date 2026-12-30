import YMReconstructSphere
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Tactic.FieldSimp

/-! §1106 reductions from the radial and angular ordinary differential equations.
No compact-manifold eigenbasis is presupposed in the scalar differential identities. -/
noncomputable section
open Set Filter Topology
namespace YMSphereFlux

theorem radial (t lam : ℝ) (u v d dd : ℝ → ℝ)
    (cv : ContinuousOn v (Icc (-1) 1)) (cd : ContinuousOn (fun z => a z * d z) (Icc (-1) 1))
    (hu : ∀ z ∈ Ioo (-1 : ℝ) 1, HasDerivAt u (v z) z)
    (hv : ∀ z ∈ Ioo (-1 : ℝ) 1, HasDerivAt v (d z) z)
    (hd : ∀ z ∈ Ioo (-1 : ℝ) 1, HasDerivAt d (dd z) z)
    (eigen : ∀ z ∈ Ioo (-1 : ℝ) 1, -a z*d z + (3*z-t*a z)*v z = lam*u z)
    (active : ∃ x ∈ Ioo (-1 : ℝ) 1, ∃ y ∈ Ioo (-1 : ℝ) 1, u x ≠ u y) : 3 ≤ lam := by
  refine comparison t (2/5) lam (fun _ => 0) v d dd (by norm_num)
    (by norm_num) cv cd hv hd (fun _ _ => le_rfl) ?_ ?_
  · intro z hz
    have D := (((aDeriv z).neg.mul (hd z hz)).add
        ((((hasDerivAt_id' z).const_mul 3).sub ((aDeriv z).const_mul t)).mul (hv z hz)))
    have eq : (fun x => lam * u x) =ᶠ[𝓝 z] (-a * d + ((fun x => 3*x) - fun x => t * a x) * v) := by
      filter_upwards [Ioo_mem_nhds hz.1 hz.2] with x hx
      exact (eigen x hx).symm
    have hh := (D.congr_of_eventuallyEq eq).unique ((hu z hz).const_mul lam)
    simp only [Pi.sub_apply, Pi.neg_apply] at hh
    linarith only [hh]
  · by_contra! bad
    obtain ⟨x,hx,y,hy,hne⟩ := active
    have he : EqOn (deriv u) 0 (Ioo (-1 : ℝ) 1) :=
      fun z hz => (hu z hz).deriv.trans (bad z hz)
    exact hne (isOpen_Ioo.is_const_of_deriv_eq_zero (convex_Ioo _ _).isPreconnected
      (fun z hz => (hu z hz).differentiableAt.differentiableWithinAt) he hx hy)

/-- Logarithmic derivative of the factor √(1−z²) on the open interval. -/
theorem sqrtA {z : ℝ} (hz : z ∈ Ioo (-1 : ℝ) 1) :
    HasDerivAt (fun y => Real.sqrt (a y)) (Real.sqrt (a z) * (-z / a z)) z := by
  have hp := aPos hz
  have hr := Real.sqrt_pos_of_pos hp
  convert! (aDeriv z).sqrt hp.ne' using 1
  field_simp
  nlinarith only [congrArg (fun s => s*z) (Real.sq_sqrt hp.le)]

def polar (v : ℝ → ℝ) (z : ℝ) := Real.sqrt (a z) * v z
def polard (v d : ℝ → ℝ) (z : ℝ) := Real.sqrt (a z) * (d z - (z/a z)*v z)
def polardd (v d dd : ℝ → ℝ) (z : ℝ) :=
  Real.sqrt (a z) * (dd z - (2*z/a z)*d z - v z/(a z)^2)

theorem polarFirst {z : ℝ} (hz : z ∈ Ioo (-1 : ℝ) 1) (v d : ℝ → ℝ)
    (hv : HasDerivAt v (d z) z) : HasDerivAt (polar v) (polard v d z) z := by
  convert! (sqrtA hz).mul hv using 1
  unfold polard
  ring

theorem polarSecond {z : ℝ} (hz : z ∈ Ioo (-1 : ℝ) 1) (v d dd : ℝ → ℝ)
    (hv : HasDerivAt v (d z) z) (hd : HasDerivAt d (dd z) z) :
    HasDerivAt (polard v d) (polardd v d dd z) z := by
  have hp := aPos hz
  have aux := (hasDerivAt_id' z).div (aDeriv z) hp.ne'
  convert! (sqrtA hz).mul (hd.sub (aux.mul hv)) using 1
  simp only [polardd, Pi.sub_apply, Pi.mul_apply, Pi.div_apply]
  field_simp
  unfold a
  ring

theorem polarOperator {z : ℝ} (hz : z ∈ Ioo (-1 : ℝ) 1) (v d dd : ℝ → ℝ) (t L : ℝ) :
    -a z * polardd v d dd z + (3*z-t*a z)*polard v d z + L/a z * polar v z =
      Real.sqrt (a z) * (-a z * dd z + (5*z-t*a z)*d z +
        (3+t*z+(L-2)/a z)*v z) := by
  have hp := aPos hz
  unfold polardd polard polar
  field_simp
  unfold a
  ring

/-- A mode of angular eigenvalue L≥2, written as √a times v. -/
theorem angular (t lam L : ℝ) (hL : 2 ≤ L) (v d dd : ℝ → ℝ)
    (cv : ContinuousOn v (Icc (-1) 1)) (cd : ContinuousOn (fun z => a z * d z) (Icc (-1) 1))
    (hv : ∀ z ∈ Ioo (-1 : ℝ) 1, HasDerivAt v (d z) z)
    (hd : ∀ z ∈ Ioo (-1 : ℝ) 1, HasDerivAt d (dd z) z)
    (eigen : ∀ z ∈ Ioo (-1 : ℝ) 1,
      -a z * polardd v d dd z + (3*z-t*a z)*polard v d z + L/a z * polar v z = lam*polar v z)
    (active : ∃ z ∈ Ioo (-1 : ℝ) 1, polar v z ≠ 0) : 3 ≤ lam := by
  refine comparison t (1/5) lam (fun z => (L-2)/a z) v d dd (by norm_num)
    (by norm_num) cv cd hv hd (fun _ hz => div_nonneg (sub_nonneg.mpr hL) (aPos hz).le) ?_ ?_
  · intro z hz
    have he := eigen z hz
    rw [polarOperator hz, polar, mul_left_comm lam] at he
    convert! mul_left_cancel₀ (Real.sqrt_pos_of_pos (aPos hz)).ne' he using 1
    ring
  · obtain ⟨z,hz,hn⟩ := active
    exact ⟨z, hz, right_ne_zero_of_mul hn⟩

/-- The angular endpoint hypothesis follows from the usual factored profile.
This permits d to blow up as a^(-1/2) when L=6 and r=1/2. -/
theorem profile (r : ℝ) (hr : 0 ≤ r) (b db v d : ℝ → ℝ)
    (cb : ContinuousOn b (Icc (-1) 1)) (cdb : ContinuousOn db (Icc (-1) 1))
    (hb : ∀ z ∈ Ioo (-1 : ℝ) 1, HasDerivAt b (db z) z)
    (form : ∀ z, v z = a z ^ r * b z)
    (hv : ∀ z ∈ Ioo (-1 : ℝ) 1, HasDerivAt v (d z) z) :
    ContinuousOn v (Icc (-1) 1) ∧ ContinuousOn (fun z => a z * d z) (Icc (-1) 1) := by
  have ar : Continuous (fun z => a z ^ r) := aCont.rpow_const (fun _ => Or.inr hr)
  refine ⟨(ar.continuousOn.mul cb).congr (fun z _ => form z), ?_⟩
  have idem (z : ℝ) (hz : z ∈ Icc (-1 : ℝ) 1) :
      a z * d z = a z ^ r * (a z * db z - (2*r*z) * b z) := by
    by_cases e : a z = 0
    · rcases hr.eq_or_lt with rr | rr
      · rw [← rr, e]; ring
      · rw [e, Real.zero_rpow rr.ne']; ring
    have hi : z ∈ Ioo (-1 : ℝ) 1 := by
      constructor
      · refine lt_of_le_of_ne hz.1 ?_
        rintro rfl
        exact e (by norm_num [a])
      · refine lt_of_le_of_ne hz.2 ?_
        rintro rfl
        exact e (by norm_num [a])
    have dy := ((aDeriv z).rpow_const (Or.inl e : a z ≠ 0 ∨ 1 ≤ r)).mul (hb z hi)
    have valu := (hv z hi).unique (dy.congr_of_eventuallyEq (Eventually.of_forall form))
    have he : a z ^ (r-1) * a z = a z ^ r := by
      rw [← Real.rpow_add_one e, sub_add_cancel]
    rw [valu]
    have aux := congrArg (fun y => y * (-2*z*r*b z)) he
    linarith only [aux]
  exact (ar.continuousOn.mul ((aCont.continuousOn.mul cdb).sub
    ((continuousOn_const.mul continuousOn_id).mul cb))).congr idem

/-- Direct angular eigen-equation with actual first and second derivatives. -/
theorem angularMode (t lam ell : ℝ) (hell : 1 ≤ ell) (v d dd : ℝ → ℝ)
    (cv : ContinuousOn v (Icc (-1) 1)) (cd : ContinuousOn (fun z => a z * d z) (Icc (-1) 1))
    (hv : ∀ z ∈ Ioo (-1 : ℝ) 1, HasDerivAt v (d z) z)
    (hd : ∀ z ∈ Ioo (-1 : ℝ) 1, HasDerivAt d (dd z) z)
    (eigen : ∀ z ∈ Ioo (-1 : ℝ) 1,
      -a z * deriv (deriv (polar v)) z + (3*z-t*a z)*deriv (polar v) z +
        ell*(ell+1)/a z * polar v z = lam*polar v z)
    (active : ∃ z ∈ Ioo (-1 : ℝ) 1, polar v z ≠ 0) : 3 ≤ lam := by
  refine angular t lam (ell*(ell+1)) (by nlinarith) v d dd cv cd hv hd ?_ active
  intro z hz
  have e : deriv (polar v) =ᶠ[𝓝 z] polard v d := by
    filter_upwards [Ioo_mem_nhds hz.1 hz.2] with y hy
    exact (polarFirst hy v d (hv y hy)).deriv
  have hd2 := ((polarSecond hz v d dd (hv z hz) (hd z hz)).congr_of_eventuallyEq e).deriv
  simpa only [hd2, e.eq_of_nhds] using eigen z hz

#print axioms profile
#print axioms angularMode
#print axioms radial
#print axioms sqrtA
#print axioms polarFirst
#print axioms polarSecond
#print axioms polarOperator
#print axioms angular
end YMSphereFlux
