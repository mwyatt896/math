Verification supplement for Yang-Mills-XXXIII-XXXIX.md
Lean 4.33.0-rc1 with Mathlib matching the toolchain. In a configured Mathlib project, run
  lake env lean WilsonBounds.lean
or set LEAN_PATH to the built package library directories and use
  lean +leanprover/lean4:v4.33.0-rc1 WilsonBounds.lean
The latter is how the included transcript was generated. Only standard axioms appear.
The file checks the mathematical statements printed in the Lean source, not the whole note.
For the numerical diagnostics use Python 3 standard library
  python3 check_series.py
