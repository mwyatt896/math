import YMRadial

namespace YMFactor
noncomputable def m : ℝ := YMRadial.normalized 0.447 1

set_option maxHeartbeats 3000000 in
theorem first : 0.1108 < m ∧ m < 0.1109 := by
  unfold m
  have h := YMRadial.valid 0.447
  obtain ⟨h0,hl,hu,r⟩ := h
  have e0 := r 0 (by decide)
  have e1 := r 1 (by decide)
  have e2 := r 2 (by decide)
  have e3 := r 3 (by decide)
  have e4 := r 4 (by decide)
  have e5 := r 5 (by decide)
  have e6 := r 6 (by decide)
  have e7 := r 7 (by decide)
  have e8 := r 8 (by decide)
  have e9 := r 9 (by decide)
  have e10 := r 10 (by decide)
  have e11 := r 11 (by decide)
  have e12 := r 12 (by decide)
  have e13 := r 13 (by decide)
  have e14 := r 14 (by decide)
  norm_num at e0 e1 e2 e3 e4 e5 e6 e7 e8 e9 e10 e11 e12 e13 e14
  constructor <;> linarith

theorem fourth : 0.00015071 < m^4 ∧ m^4 < 0.00015127 := by
  have h := first
  constructor
  · exact lt_of_lt_of_le (by norm_num : (0.00015071 : ℝ) < 0.1108^4)
      (pow_le_pow_left₀ (by norm_num) h.1.le 4)
  · exact lt_of_le_of_lt (pow_le_pow_left₀ (by linarith : 0 ≤ m) h.2.le 4) (by norm_num)

theorem sixth : 0.000001850 < m^6 ∧ m^6 < 0.000001861 := by
  have h := first
  constructor
  · exact lt_of_lt_of_le (by norm_num : (0.000001850 : ℝ) < 0.1108^6)
      (pow_le_pow_left₀ (by norm_num) h.1.le 6)
  · exact lt_of_le_of_lt (pow_le_pow_left₀ (by linarith : 0 ≤ m) h.2.le 6) (by norm_num)

#print axioms first
#print axioms fourth
#print axioms sixth
end YMFactor
