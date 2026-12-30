import Lean

/- Arithmetic companion to the Pham projection and saturation argument.
   The integral generator, Poincare duality and Pham form are geometric inputs. -/
namespace H45Lattice

theorem character_eval : (1-(-1) : Int)^6 = 64 ∧
    (6:Int)^5 = 7776 ∧ (6:Int)^4 = 1296 := by decide

theorem signPair (p : Int) (h : 7776 * (p*p) = 486 * 64) :
    p = 2 ∨ p = -2 := by
  have sq : p*p = 4 := by omega
  have hp : (p-2)*(p+2) = 0 := by grind
  rcases Int.mul_eq_zero.mp hp with h | h <;> omega

theorem primitive (d n m p : Int) (pos : d > 0)
    (h : 7776*(p*p) = 486*64) (hp : p = d*n) (hp' : 9 = d*m) :
    d = 1 := by
  have div : d ∣ (1:Int) := by
    rcases signPair p h with h|h
    · exact ⟨m-4*n, by grind⟩
    · exact ⟨m+4*n, by grind⟩
  have bd := Int.le_of_dvd (by decide : (0:Int)<1) div
  omega

def M (p q r s t : Int) :=
  (2*p-6*q+15*r-20*s+15*t, -6*p+2*q-6*r+15*s-20*t,
   15*p-6*q+2*r-6*s+15*t, -20*p+15*q-6*r+2*s-6*t, 15*p-20*q+15*r-6*s+2*t)

def A (a b c d e : Int) :=
  (795*a+1248*b+891*c-96*d-453*e,
   1248*a+2496*b+2592*c+1248*d-96*e,
   891*a+2592*b+3483*c+2592*d+891*e,
   -96*a+1248*b+2592*c+2496*d+1248*e,
   -453*a-96*b+891*c+1248*d+795*e)

theorem inv (a b c d e : Int) :
    let (p,q,r,s,t) := A a b c d e
    M p q r s t = (2592*a,2592*b,2592*c,2592*d,2592*e) := by
  simp only [M,A,Prod.mk.injEq]
  omega

def twiceSquare (a b c d e : Int) :=
  let (p,q,r,s,t) := A a b c d e
  a*p+b*q+c*r+d*s+e*t

theorem parity (a b c d e : Int) :
    2 ∣ twiceSquare a b c d e ↔ 2 ∣ a+c+e := by
  let j := a+c+e
  let k := 397*a*a+1248*a*b+890*a*c-96*a*d-454*a*e+
    1248*b*b+2592*b*c+1248*b*d-96*b*e+
    1741*c*c+2592*c*d+890*c*e+1248*d*d+1248*d*e+397*e*e
  have h : twiceSquare a b c d e = 2*k + j*j := by
    simp only [twiceSquare,A,k,j]
    grind
  have hm : (j*j) % 2 = j % 2 := by
    rw [Int.mul_emod]
    have hn : j%2 = 0 ∨ j%2 = 1 := by omega
    rcases hn with hu|hu <;> rw [hu] <;> decide
  change 2 ∣ twiceSquare a b c d e ↔ 2 ∣ j
  omega

theorem glue (r : Int) : 6 ∣ r*r ↔ 6 ∣ r := by
  have hs : (r*r)%6 = (r%6 * (r%6))%6 := Int.mul_emod _ _ _
  have h : r%6=0 ∨ r%6=1 ∨ r%6=2 ∨ r%6=3 ∨ r%6=4 ∨ r%6=5 := by omega
  rcases h with h|h|h|h|h|h <;> rw [h] at hs <;> omega

theorem coords (x c e : Int) :
    2 ∣ x+c+e ↔ ∃ a, x=2*a-c-e := by
  constructor
  · rintro ⟨a,ha⟩; exact ⟨a,by omega⟩
  · rintro ⟨a,ha⟩; exact ⟨a,by omega⟩

def K (a b c d e : Int) :=
  (1590*a+1248*b+96*c-96*d-1248*e,
   1248*a+1248*b+672*c+624*d-672*e,
   96*a+672*b+1248*c+1344*d+624*e,
   -96*a+624*b+1344*c+1248*d+672*e,
   -1248*a-672*b+624*c+672*d+1248*e)

def normK (a b c d e : Int) :=
  let (p,q,r,s,t) := K a b c d e
  a*p+b*q+c*r+d*s+e*t

theorem basis (a b c d e : Int) :
    twiceSquare (2*a-c-e) b c d e = 2*normK a b c d e := by
  simp only [twiceSquare,A,normK,K]
  grind

theorem signCoords (a : Int) :
    2 ∣ a+a+a ↔ 2 ∣ a := by omega

theorem signNorm (a : Int) :
    twiceSquare a (-a) a (-a) a = 243*(a*a) := by
  simp only [twiceSquare,A]
  grind

theorem normMinimum (a n : Int)
    (hz : a ≠ 0) (he : 2 ∣ a+a+a)
    (hn : twiceSquare a (-a) a (-a) a = 2*n) :
    486 ≤ n := by
  obtain ⟨b,hb⟩ := (signCoords a).mp he
  have bne : b ≠ 0 := by omega
  have bpos : 0 < b*b := by
    by_cases hp : 0 < b
    · exact Int.mul_pos hp hp
    · have hh : 0 < -b := by omega
      have hz : (-b)*(-b) = b*b := by grind
      rw [← hz]
      exact Int.mul_pos hh hh
  rw [signNorm] at hn
  have h : a*a = 4*(b*b) := by grind
  omega

theorem beta : K 3 (-2) 2 (-2) 2 = (162,0,0,0,0) ∧
    normK 3 (-2) 2 (-2) 2 = 486 := by decide

theorem earlier : K 443 (-546) 546 (-280) 60 =
    (27378,23328,18144,41472,41472) ∧
    normK 443 (-546) 546 (-280) 60 = 174150 ∧
    (2*443 - 546 - 60 : Int) = 280 := by decide

theorem earlierPrimitive (d a b u v : Int) (hp : 0 < d)
    (ha : d*a=443) (hb : d*b= -546) (hu : d*u= -280) (hv : d*v=60) :
    d=1 := by
  have div : d ∣ (1:Int) := ⟨-5*a-6*b+4*u+v,by grind⟩
  have bd := Int.le_of_dvd (by decide : (0:Int)<1) div
  omega
end H45Lattice

namespace H45Lattice

/-- The inequalities follow from N(q) = q0² N(X), N(q) = 174150, 2 < N(X) < 3. -/
theorem markedBound (x : Int) (h : 2*(x*x) < 174150) (g : 174150 < 3*(x*x)) :
    (241 ≤ x ∧ x ≤ 295) ∨ (-295 ≤ x ∧ x ≤ -241) := by
  have hi : x < 296 := by
    apply Classical.byContradiction
    intro ht
    have h1 : 0 ≤ (x-296)*(x+296) := Int.mul_nonneg (by omega) (by omega)
    have hw : (x-296)*(x+296) = x*x-87616 := by grind
    omega
  have lo : -296 < x := by
    apply Classical.byContradiction
    intro ht
    have h1 : 0 ≤ (-x-296)*(-x+296) := Int.mul_nonneg (by omega) (by omega)
    have hw : (-x-296)*(-x+296) = x*x-87616 := by grind
    omega
  by_cases hu : -240 ≤ x ∧ x ≤ 240
  · have h1 : 0 ≤ (240-x)*(240+x) := Int.mul_nonneg (by omega) (by omega)
    have hw : (240-x)*(240+x) = 57600-x*x := by grind
    omega
  · omega

/-- Scaled integer version of the strict coordinate bound from the marked ball. -/
theorem roundCoord (x y r : Int) (h : 2*(x*x) < 174150) (g : 174150 < 3*(x*x))
    (hl : -280*(x.natAbs:Int) < (10:Int)^40*(280*y-x*r))
    (hu : (10:Int)^40*(280*y-x*r) < 280*(x.natAbs:Int)) :
    280*y = x*r := by
  have hb := markedBound x h g
  have hs : (10:Int)^40 = 10000000000000000000000000000000000000000 := by decide
  rw [hs] at hl hu
  omega

theorem markedScale (x y z : Int) (h : 2*(x*x) < 174150) (g : 174150 < 3*(x*x))
    (hy : 280*y = x*(-546)) (hz : 280*z = x*60) :
    x = 280 ∨ x = -280 := by
  have hb := markedBound x h g
  have hd : 140 ∣ x := ⟨26*x+13*y-3*z, by omega⟩
  omega

theorem markedSign (x y r : Int) (h : 280*y = x*r) (g : x = 280 ∨ x = -280) :
    (x = 280 ∧ y = r) ∨ (x = -280 ∧ y = -r) := by
  rcases g with hg | hg <;> rw [hg] at h <;> omega

end H45Lattice
