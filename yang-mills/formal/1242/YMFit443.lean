import YMFitTail
namespace YMFit
set_option maxHeartbeats 20000000
set_option maxRecDepth 16000
set_option synthInstance.maxSize 2000

def b443 : Rat := 443/1000

theorem terminal443 :
    cells443.length = 300 ∧ admissible b443 2 117 ∧ admissible b443 1 58 ∧ admissible b443 1 67 ∧
    safe b443 b443 ∧
    2207136442/1000000000 < spatial b443 117 58 67 cells443 ∧ spatial b443 117 58 67 cells443 < 2207136443/1000000000 ∧
    2412557289/1000000000 < pin b443 cells443 ∧ pin b443 cells443 < 2412557290/1000000000 ∧
    371859789/1000000000 < bond b443 b443 ∧ bond b443 b443 < 371859790/1000000000 ∧
    49143978/1000000000 < left b443 117 58 67 cells443 ∧ left b443 117 58 67 cells443 < 49143979/1000000000 ∧
    215582920/1000000000 < right b443 cells443 ∧ right b443 cells443 < 215582921/1000000000 ∧
    948779646/1000000000 < quotient b443 117 58 67 cells443 ∧ quotient b443 117 58 67 cells443 < 948779647/1000000000 ∧
    0 < left b443 117 58 67 cells443 ∧ 0 < right b443 cells443 ∧
    0 < quotient b443 117 58 67 cells443 ∧ quotient b443 117 58 67 cells443 < 1 ∧
    pin b443 cells443 - spatial b443 117 58 67 cells443 < bond b443 b443 ∧
    fit b443 2 117 true cells443 < 2 ∧ fit b443 1 58 true cells443 < 2 ∧ fit b443 1 67 false cells443 < 2 := by
  dsimp only [admissible,safe]
  decide +kernel

#print axioms terminal443
end YMFit
