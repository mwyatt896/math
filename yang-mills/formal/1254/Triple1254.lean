import YMFaceData
/- Scalar assembly for the triple comparison. The geometric and
   Haar-integral premises are proved on paper in Triple.md. -/
namespace Triple1254

theorem tripleBound {D V M Z R E : ℝ} (m : 0 ≤ M) (r : 0 ≤ R)
    (e : 0 ≤ E) (d : D ≤ 22820 * V) (vZ : V ≤ 4*E*Z)
    (mZ : M ≤ E*Z) (test : 81 * Z^2 ≤ 43358 * M * R) :
    D ≤ 48860720 * E^2 * R := by
  by_cases hz : Z = 0
  · rw [hz] at vZ
    have h : 0 ≤ 48860720 * E^2 * R := by positivity
    linarith
  have zp : 0 < Z := by
    by_contra! h
    have hv := mul_nonpos_of_nonneg_of_nonpos e h
    have hm : M = 0 := by linarith
    rw [hm] at test
    nlinarith [sq_pos_of_ne_zero hz]
  have c : 81 * Z ≤ 43358 * E * R := by
    apply le_of_mul_le_mul_right _ zp
    nlinarith [mul_le_mul_of_nonneg_right mZ r]
  linarith [mul_le_mul_of_nonneg_left c e]

theorem mix {D Du Dv R Ru Rv K J : ℝ}
    (k : 0 ≤ K) (d : D ≤ 2*Du + 2*Dv) (u : Du ≤ K*Ru)
    (v : Dv ≤ J*R) (split : Ru ≤ 2*R + 2*Rv) (locality : Rv ≤ 5527*Dv) :
    D ≤ (2*J + 4*K*(1+5527*J))*R := by
  have hr : Ru ≤ 2*R + 11054*J*R := by linarith
  linarith [mul_le_mul_of_nonneg_left hr k]

#print axioms tripleBound
#print axioms mix
end Triple1254
