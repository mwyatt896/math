import YMFitTail
namespace YMFit
set_option maxHeartbeats 20000000
set_option maxRecDepth 16000
set_option synthInstance.maxSize 2000

def b445 : Rat := 445/1000

theorem terminal445 :
    cells445.length = 300 ∧ admissible b445 2 117 ∧ admissible b445 1 59 ∧ admissible b445 1 68 ∧
    safe b445 b445 ∧
    2229502350/1000000000 < spatial b445 117 59 68 cells445 ∧ spatial b445 117 59 68 cells445 < 2229502351/1000000000 ∧
    2434998676/1000000000 < pin b445 cells445 ∧ pin b445 cells445 < 2434998677/1000000000 ∧
    373728488/1000000000 < bond b445 b445 ∧ bond b445 b445 < 373728489/1000000000 ∧
    23040672/1000000000 < left b445 117 59 68 cells445 ∧ left b445 117 59 68 cells445 < 23040673/1000000000 ∧
    191272834/1000000000 < right b445 cells445 ∧ right b445 cells445 < 191272835/1000000000 ∧
    978229461/1000000000 < quotient b445 117 59 68 cells445 ∧ quotient b445 117 59 68 cells445 < 978229462/1000000000 ∧
    0 < left b445 117 59 68 cells445 ∧ 0 < right b445 cells445 ∧
    0 < quotient b445 117 59 68 cells445 ∧ quotient b445 117 59 68 cells445 < 1 ∧
    pin b445 cells445 - spatial b445 117 59 68 cells445 < bond b445 b445 ∧
    fit b445 2 117 true cells445 < 2 ∧ fit b445 1 59 true cells445 < 2 ∧ fit b445 1 68 false cells445 < 2 := by
  dsimp only [admissible,safe]
  decide +kernel

#print axioms terminal445
end YMFit
