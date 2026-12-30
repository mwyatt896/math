import YMCell
set_option maxHeartbeats 80000000
set_option maxRecDepth 32000
namespace YMCell
theorem validated445 : audit (445/1000) YMFit.cells445 = true := by decide +kernel
#print axioms validated445
end YMCell
