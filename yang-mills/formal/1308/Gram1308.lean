import Pivot1296
set_option autoImplicit false
namespace Gram1308

def cornerSum (a b c d : ℕ) := max a c + max a d + max b c + max b d

theorem weights :
    cornerSum 0 8 2 3 = 13+8 ∧ cornerSum 0 8 5 6 = 13+14 ∧
    cornerSum 0 8 7 1 = 13+11 ∧ cornerSum 2 3 5 6 = 8+14 ∧
    cornerSum 2 3 7 1 = 8+11 ∧ cornerSum 5 6 7 1 = 14+11 := by decide

theorem balanced (a b c d e f : ℤ) :
    2*(21*a+27*b+24*c+22*d+19*e+25*f) =
    13*(2*(a+b+c)) + 8*(2*(a+d+e)) + 14*(2*(b+d+f)) + 11*(2*(c+e+f)) := by ring

theorem recover {V : Type} (I : Finset V) (h : V → ℤ)
    (a b c d e f : V → ℤ)
    (tri : ∀ v ∈ I, (∀ u ∈ I, h u < h v →
      a u=0 ∧ b u=0 ∧ c u=0 ∧ d u=0 ∧ e u=0 ∧ f u=0) →
      a v+b v+c v=0 ∧ a v+d v+e v=0 ∧ b v+d v+f v=0 ∧
      a v=0 ∧ b v+d v=0 ∧ c v=0) :
    ∀ v ∈ I, a v=0 ∧ b v=0 ∧ c v=0 ∧ d v=0 ∧ e v=0 ∧ f v=0 := by
  apply Pivot1296.recover I h
  intro v hv prev
  obtain ⟨p,q,r,s,t,w⟩ := tri v hv prev
  exact ⟨p,q,r,s,t,by omega⟩

theorem normDen (d b : ℕ) (hd : d ≤ 6) (hb : b ≤ d) :
    ((d+1)*Nat.choose d b)^2 ≤ 6^d := by
  interval_cases d <;> interval_cases b <;> decide

#print axioms weights
#print axioms balanced
#print axioms recover
#print axioms normDen
end Gram1308
