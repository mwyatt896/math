# Verification checkpoint

Paused on request. Last inspected 2026-12-20T19:22:08-06:00. No restart scheduled. Both local watchers are stopped. Lake was stopped after the wrapper exited. This checkpoint records incremental build outputs, not a completed check of the proof.

* Pinned Lean 4.32.0, Yang–Mills repository c1bb5a5566b2bad9d593980d470439f815895317.
* Found 7,043 upstream project object files in the 9,997-module closure, 7,042 with corresponding Lake traces. Lake will check which are reusable when resumed. The two text lists give their module names.
* The local tree passed 361 modules with 1,483 checked theorem statements and 12 additional declaration reports. WyattLive.lean remains unverified. Its source is included.
* The first build used three Lean threads. Its free-space guard interrupted the run. The second used one thread. That was the run paused on request. The run used the target +Comparators.Existence.Solution:olean throughout.
* The original project folder retains the compiled cache in .up1242/OpenAI/lean/.lake/build, the dependencies and pinned toolchain under .up1242, and the local build in .round1242/build. The first and second logs are .up1242/full-attempt-1.log and .up1242/full.log. Compiled caches are machine-local and are excluded from this portable source archive.
* To resume in that same workspace after authorization, retain those directories, the toolchain and all dependency revisions. Use Lake's incremental build on the existing checkout. The portable replay instructions in README.md also allow an independent check on a different machine. A fresh checkout does not automatically inherit the local cache.
