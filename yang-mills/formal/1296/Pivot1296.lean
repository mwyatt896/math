import Three1296
set_option autoImplicit false
namespace Pivot1296

/-- Entries correspond to planes 01,02,03,12,13,23. -/
theorem localRecovery (a b c d e f : ℤ)
    (row0 : a+b+c=0) (row1 : a+d+e=0) (row2 : b+d+f=0)
    (win1 : a=0) (win2 : b+d=0) (winNeg0 : a+b=0) :
    a=0 ∧ b=0 ∧ c=0 ∧ d=0 ∧ e=0 ∧ f=0 := by
  omega

/-- Finite range of base vertices, including all six planes at each. -/
theorem recover {V : Type} (I : Finset V) (h : V → ℤ)
    (a b c d e f : V → ℤ)
    (tri : ∀ v ∈ I, (∀ u ∈ I, h u < h v →
      a u=0 ∧ b u=0 ∧ c u=0 ∧ d u=0 ∧ e u=0 ∧ f u=0) →
      a v+b v+c v=0 ∧ a v+d v+e v=0 ∧ b v+d v+f v=0 ∧
      a v=0 ∧ b v+d v=0 ∧ a v+b v=0) :
    ∀ v ∈ I, a v=0 ∧ b v=0 ∧ c v=0 ∧ d v=0 ∧ e v=0 ∧ f v=0 := by
  classical
  let P := fun v => a v=0 ∧ b v=0 ∧ c v=0 ∧ d v=0 ∧ e v=0 ∧ f v=0
  intro v hv
  by_contra bad
  have ne : (I.filter fun u => ¬P u).Nonempty := ⟨v,Finset.mem_filter.mpr ⟨hv,bad⟩⟩
  obtain ⟨x,hx,hm⟩ := Finset.exists_min_image _ h ne
  obtain ⟨hx1,hx2⟩ := Finset.mem_filter.mp hx
  have prev : ∀ u ∈ I, h u < h x → P u := by
    intro u hu lt
    by_contra hn
    exact lt.not_ge (hm u (Finset.mem_filter.mpr ⟨hu,hn⟩))
  obtain ⟨p,q,r,s,t,w⟩ := tri x hx1 prev
  exact hx2 (localRecovery _ _ _ _ _ _ p q r s t w)

theorem threeError (a x y z X Y Z u v w : ℝ) (ha : 0 ≤ a)
    (hx : X-u ≤ x) (hy : y ≤ Y+v) (hz : Z-w ≤ z)
    (bound : (1+a)*Y-Z-a*X + a*u+(1+a)*v+w ≤ 0) :
    y-z ≤ a*(x-y) := by
  linarith only [bound,hz,mul_le_mul_of_nonneg_left hx ha,
    mul_le_mul_of_nonneg_left hy (show 0 ≤ 1+a by linarith)]
#print axioms localRecovery
#print axioms recover
#print axioms threeError
end Pivot1296
