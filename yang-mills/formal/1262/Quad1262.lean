import YMFaceData
/- Scalar assembly for the quadruple comparison. The geometric and
   Haar-integral premises are proved on paper in Quad.md. -/
namespace Quad1262

theorem quadBound {D V M Z R E : ℝ} (m : 0 ≤ M) (r : 0 ≤ R)
    (e : 0 ≤ E) (d : D ≤ 701064 * V) (vZ : V ≤ 58*E*Z)
    (mZ : M ≤ E*Z) (test : 121 * Z^2 ≤ 1024632 * M * R) :
    D ≤ 344324721405 * E^2 * R := by
  by_cases hz : Z = 0
  · rw [hz] at vZ
    have h : 0 ≤ 344324721405 * E^2 * R := by positivity
    linarith
  have zp : 0 < Z := by
    by_contra! h
    have hv := mul_nonpos_of_nonneg_of_nonpos e h
    have hm : M = 0 := by linarith
    rw [hm] at test
    nlinarith [sq_pos_of_ne_zero hz]
  have c : 121 * Z ≤ 1024632 * E * R := by
    apply le_of_mul_le_mul_right _ zp
    nlinarith [mul_le_mul_of_nonneg_right mZ r]
  linarith [mul_le_mul_of_nonneg_left c e]

theorem mix {D Du Dv R Ru Rv K J : ℝ}
    (k : 0 ≤ K) (d : D ≤ 2*Du + 2*Dv) (u : Du ≤ K*Ru)
    (v : Dv ≤ J*R) (split : Ru ≤ 2*R + 2*Rv) (locality : Rv ≤ 93961*Dv) :
    D ≤ (2*J + 4*K*(1+93961*J))*R := by
  have hr : Ru ≤ 2*R + 187922*J*R := by linarith
  linarith [mul_le_mul_of_nonneg_left hr k]

#print axioms quadBound
#print axioms mix
end Quad1262
