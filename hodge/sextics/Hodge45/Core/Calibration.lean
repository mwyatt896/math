import Lean
namespace H45Cal

theorem localSquares :
    (72:Int)^2 = 4*6^4 ∧ 2592^2 = (4:Int)*24^2*36*81 ∧
    93312^2 = (4:Int)*216^4 ∧ 900^2 = (30:Int)^4 := by decide

theorem rowRescaling :
    72 * 1296 = (93312:Int) ∧ 2592 * 36 = (93312:Int) ∧
    (2:Int)*1296 = 16*162 ∧ (8:Int)*36 = 16*18 := by decide

theorem triangle (a b c : Int) (ab : (a+b)%2=0) (bc : (b+c)%2=0) :
    (a-c)%2 = 0 := by omega

theorem doubleRecover (a b c ab ac bc : Int)
    (h : a+b=2*ab) (g : a+c=2*ac) (k : b+c=2*bc) :
    a=ab+ac-bc := by omega

theorem commonParity (a b c d e f : Int)
    (ab : (a+b)%2=0) (ac : (a+c)%2=0) (ad : (a+d)%2=0)
    (ae : (a+e)%2=0) (af : (a+f)%2=0) :
    (a+b+c+d+e+f)%2=0 := by omega

theorem threePairs (a b c d e f ab cd ef ac be df : Int)
    (h1 : a+b=2*ab) (h2 : c+d=2*cd) (h3 : e+f=2*ef)
    (h4 : a+c=2*ac) (h5 : b+e=2*be) (h6 : d+f=2*df) :
    ab+cd+ef=ac+be+df ∧ 2*(ab+cd+ef)=a+b+c+d+e+f := by omega

theorem supportCost : 30 + 5*3*8 + 96 = 246 ∧ 30+3*8+96=150 := by decide

theorem rationalRatio :
    (96:Int)*5*6*900*567=10*25*63*93312 ∧ (1:Int)-(-80)^3=512001 := by decide

theorem normRatio :
    81*10^2*(512001:Int) = 2150*6*567^2 ∧ (81:Int)*2150=174150 ∧
    (174150:Int)=86*45^2 := by decide

theorem normUnique (N : Int)
    (h : 6*567^2*N=81^2*10^2*512001) : N=174150 := by omega

theorem degreeSquare (Lsq d2 : Int) (h : 6*Lsq=6*174150+81^2*d2) :
    d2%2=0 := by omega

theorem removeAmbient (d d2 : Int) (h : d*d=d2) (ev : d2%2=0) :
    6 ∣ 81*d := by
  have hd := Int.mul_emod d d 2
  have cases : d%2=0 ∨ d%2=1 := by omega
  rcases cases with r | r
  · omega
  · rw [r] at hd
    omega

theorem integralCross (w : Int) (h : 81*w=174150) : w=2150 := by omega

theorem signedLattice (n m : Int) (h : 162*n=81*m) : m=2*n := by omega

theorem divisibleCandidates (k : Nat) (hk : k ∣ 45) (h : 6 ∣ 86*k^2) :
    k=3 ∨ k=9 ∨ k=15 ∨ k=45 := by
  have u := Nat.le_of_dvd (by decide : 0<45) hk
  revert h hk
  exact (by decide +kernel : ∀ j : Fin 46, j.val ∣ 45 → 6 ∣ 86*j.val^2 →
    j.val=3 ∨ j.val=9 ∨ j.val=15 ∨ j.val=45) ⟨k, by omega⟩

end H45Cal
namespace H45Cal

theorem remainingDivisor (b : Nat) (h : b ∣ 45) (g : b ∣ 2150) :
    b=1 ∨ b=5 := by
  have u := Nat.le_of_dvd (by decide : 0<45) h
  revert g h
  exact (by decide +kernel : ∀ j : Fin 46, j.val ∣ 45 → j.val ∣ 2150 →
    j.val=1 ∨ j.val=5) ⟨b, by omega⟩

theorem remainingSquare (b w : Int) (h : b=1 ∨ b=5)
    (sq : b*b*w = 174150) : w=174150 ∨ w=6966 := by
  rcases h with h|h <;> rw [h] at sq <;> omega

end H45Cal
