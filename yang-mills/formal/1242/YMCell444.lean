import YMCell
set_option maxHeartbeats 80000000
set_option maxRecDepth 32000
namespace YMCell
theorem validated444 : audit (444/1000) YMFit.cells444 = true := by decide +kernel
#print axioms validated444
end YMCell
