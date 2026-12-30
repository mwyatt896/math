import YMFitTail
namespace YMFit
set_option maxHeartbeats 20000000
set_option maxRecDepth 16000
set_option synthInstance.maxSize 2000

def b446 : Rat := 446/1000

theorem terminal446 :
    cells446.length = 300 ∧ admissible b446 2 117 ∧ admissible b446 1 59 ∧ admissible b446 1 68 ∧
    safe b446 b446 ∧
    2240714406/1000000000 < spatial b446 117 59 68 cells446 ∧ spatial b446 117 59 68 cells446 < 2240714407/1000000000 ∧
    2446241686/1000000000 < pin b446 cells446 ∧ pin b446 cells446 < 2446241687/1000000000 ∧
    374663351/1000000000 < bond b446 b446 ∧ bond b446 b446 < 374663352/1000000000 ∧
    9958891/1000000000 < left b446 117 59 68 cells446 ∧ left b446 117 59 68 cells446 < 9958892/1000000000 ∧
    179094962/1000000000 < right b446 cells446 ∧ right b446 cells446 < 179094963/1000000000 ∧
    991113149/1000000000 < quotient b446 117 59 68 cells446 ∧ quotient b446 117 59 68 cells446 < 991113150/1000000000 ∧
    0 < left b446 117 59 68 cells446 ∧ 0 < right b446 cells446 ∧
    0 < quotient b446 117 59 68 cells446 ∧ quotient b446 117 59 68 cells446 < 1 ∧
    pin b446 cells446 - spatial b446 117 59 68 cells446 < bond b446 b446 ∧
    fit b446 2 117 true cells446 < 2 ∧ fit b446 1 59 true cells446 < 2 ∧ fit b446 1 68 false cells446 < 2 ∧
    safe b446 (weighted b446) ∧
    2997536492/1000000000 < spatial b446 117 59 68 cells446 + 2*bond b446 (weighted b446) ∧ spatial b446 117 59 68 cells446 + 2*bond b446 (weighted b446) < 2997536493/1000000000 ∧
    spatial b446 117 59 68 cells446 + 2*bond b446 (weighted b446) < 3 := by
  dsimp only [admissible,safe]
  decide +kernel

#print axioms terminal446
end YMFit
