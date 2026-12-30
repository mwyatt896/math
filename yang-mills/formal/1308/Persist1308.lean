import Loss1296
set_option autoImplicit false
noncomputable section
namespace Persist1308

/-- ODE for the gap between the longitudinal mean and t/(t+4). -/
theorem meanBarrier {t m v : ℝ} (ht : 0 < t)
    (ode : v = 1-m^2-3*m/t) :
    v-4/(t+4)^2 + (m+t/(t+4)+3/t)*(m-t/(t+4)) = 5*t/(t+4)^2 := by
  have hp : 0 < t+4 := by linarith
  rw [ode]
  field_simp
  ring

/-- Longitudinal variance lies above the barrier by integrating this inequality. -/
theorem varianceBarrier {t m v d : ℝ} (ht : 0 < t)
    (lo : t/(t+4) ≤ m) (hi : m ≤ 1)
    (ode : d = -(2*m+3/t)*v + 3*m/t^2) :
    0 ≤ d + 2/(t+2)^3 + (2*m+3/t)*(v-1/(t+2)^2) := by
  have ht2 : 0 < t+2 := by linarith
  have ht4 : 0 < t+4 := by linarith
  have f : 0 ≤ 3*(t/(t+4))/t^2 - (2*1+3/t)/(t+2)^2 := by
    field_simp
    nlinarith
  rw [ode]
  simp only [div_eq_mul_inv] at f ⊢
  have x := mul_le_mul_of_nonneg_right lo (inv_nonneg.mpr (sq_nonneg t))
  have y := mul_le_mul_of_nonneg_right hi (inv_nonneg.mpr (sq_nonneg (t+2)))
  rw [div_eq_mul_inv] at x
  linarith only [f,x,y,show 0 < (2:ℝ)*((t+2)^3)⁻¹ by positivity]
theorem transverse {t m : ℝ} (ht : 0 < t) (lo : t/(t+4) ≤ m) :
    1/(t+2)^2 ≤ m/t := by
  apply le_trans _ (div_le_div_of_nonneg_right lo ht.le)
  have h : 0 < t+4 := by linarith
  have j : 0 < t+2 := by linarith
  field_simp
  nlinarith

/-- Sum simultaneous independent-color risk tests. -/
theorem colorLoss {ι : Type} (I : Finset ι) (B : ι → ℝ)
    {loss total r : ℝ} (each : ∀ i ∈ I, 4*r^2*B i ≤ loss)
    (count : ∑ i ∈ I, B i = 4*total) :
    16*r^2*total ≤ I.card*loss := by
  have h := Finset.sum_le_sum each
  rw [← Finset.mul_sum,count,Finset.sum_const,nsmul_eq_mul] at h
  linarith only [h]

/-- Static susceptibility yields a contraction and vice versa near persistence. -/
theorem susceptibility {loss total r χ norm after : ℝ}
    (hl : 16*r^2*total ≤ 13*loss) (hr : loss ≤ norm-after)
    (hp : 0 < χ) (hg : norm ≤ χ*total) :
    16*r^2*norm ≤ 13*χ*(norm-after) := by
  linarith only [mul_le_mul_of_nonneg_left hl hp.le,
    mul_le_mul_of_nonneg_left hr hp.le, mul_le_mul_of_nonneg_left hg (sq_nonneg r)]

theorem robust {u v e loss c : ℝ} (hc : 0 ≤ c)
    (triangle : u ≤ v + e) (lower : c*v ≤ loss + e) :
    c*u ≤ loss + (1+c)*e := by
  linarith only [lower,mul_le_mul_of_nonneg_left triangle hc]

#print axioms robust
#print axioms meanBarrier
#print axioms varianceBarrier
#print axioms transverse
#print axioms colorLoss
#print axioms susceptibility
end Persist1308
