# Yang–Mills verification for §§1237–1242

The interface, all six branches and the joint implication have compiled. The rebuild was paused by request. The last upstream proof import remains pending. At this snapshot 7,043 of 9,997 upstream project modules had compiled. WyattLive.lean is present as unchecked source and excluded from the verified counts.

Read Yang-Mills-1237-1242.md for the proof obligations. The local entry point WyattLive.lean imports the pinned upstream proof and all new modules through WyattJoined.lean. The public statement is Selection.Outcome. The older modules have their own independent checks.

## Stored reports

Run the command below inside the extracted directory with Python 3.9 or later. This checks each source hash and declaration report against the archive. It does not invoke Lean.

```sh
python3 Replay1242.py --check-only
```

## Full source replay

Use an installed elan and Git. Use the upstream project with the exact commit below and its pinned dependencies. The checkout and the upstream build are intentionally separate from this small archive. Compiling the existence target requires substantial time and disk space. The upstream repository contains separate instructions for Linux comparator verification.

```sh
git clone https://github.com/yang-mills-group/OpenAI-YM-20261104.git upstream
git -C upstream checkout --detach c1bb5a5566b2bad9d593980d470439f815895317
(cd upstream/lean && lake exe cache get)
python3 Replay1242.py --upstream "$PWD/upstream" --build
```

If the pinned solution is already compiled, omit the final --build option. Set YM_JOBS=1 to compile local modules sequentially. The script verifies the source manifest, Git revisions and Lean reports. It compiles local sources into a new temporary directory. It checks for the standard foundation axioms propext, Classical.choice and Quot.sound only. The inclusion of a theorem with hypotheses in the index records its implication, leaving those hypotheses to be proved in any concrete application.

The file upstream-modules.txt names project modules in the transitive import closure of Comparators.Existence.Solution. It excludes Mathlib and the other external packages. port.patch gives the exact two changes in local proof scripts since the preceding archive. No older proof file outside the new archive was changed.

