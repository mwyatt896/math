import YMFitTail
namespace YMFit
set_option maxHeartbeats 20000000
set_option maxRecDepth 16000
set_option synthInstance.maxSize 2000

def b444 : Rat := 444/1000

theorem terminal444 :
    cells444.length = 300 ∧ admissible b444 2 117 ∧ admissible b444 1 59 ∧ admissible b444 1 67 ∧
    safe b444 b444 ∧
    2218309025/1000000000 < spatial b444 117 59 67 cells444 ∧ spatial b444 117 59 67 cells444 < 2218309026/1000000000 ∧
    2423770484/1000000000 < pin b444 cells444 ∧ pin b444 cells444 < 2423770485/1000000000 ∧
    372793967/1000000000 < bond b444 b444 ∧ bond b444 b444 < 372793968/1000000000 ∧
    36103039/1000000000 < left b444 117 59 67 cells444 ∧ left b444 117 59 67 cells444 < 36103040/1000000000 ∧
    203435548/1000000000 < right b444 cells444 ∧ right b444 cells444 < 203435549/1000000000 ∧
    964081481/1000000000 < quotient b444 117 59 67 cells444 ∧ quotient b444 117 59 67 cells444 < 964081482/1000000000 ∧
    0 < left b444 117 59 67 cells444 ∧ 0 < right b444 cells444 ∧
    0 < quotient b444 117 59 67 cells444 ∧ quotient b444 117 59 67 cells444 < 1 ∧
    pin b444 cells444 - spatial b444 117 59 67 cells444 < bond b444 b444 ∧
    fit b444 2 117 true cells444 < 2 ∧ fit b444 1 59 true cells444 < 2 ∧ fit b444 1 67 false cells444 < 2 := by
  dsimp only [admissible,safe]
  decide +kernel

#print axioms terminal444
end YMFit
