import YMCell
set_option maxHeartbeats 80000000
set_option maxRecDepth 32000
namespace YMCell
theorem validated446 : audit (446/1000) YMFit.cells446 = true := by decide +kernel
#print axioms validated446
end YMCell
