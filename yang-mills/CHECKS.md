# Reproducing the Yang–Mills checks

[Publication candidates](README.md) · [Research index](INDEX.md)

The 30 December 2026 review reran **12 selected entries** with assertions enabled. Four entries run several paper-specific scripts each. Two audit previously saved Lean reports. These are different kinds of evidence. No percentage of a proof follows from the number of checks.

## Run locally

Use Python 3.12 in an isolated environment. From the repository root on Linux or macOS, run

```bash
cd yang-mills
python3 -m venv .venv
. .venv/bin/activate
python -m pip install -r requirements.txt
python check.py
```

The [runner](check.py) copies the inputs to a temporary directory and calls the selected scripts there. The calculations run offline once the dependencies are installed. Allow several minutes for the exact spin calculations. A single suite can be run with `python check.py --suite pinned` or another name below. Only `spectra` needs the third-party packages.

| Suite | Entries | Checks rerun | What remains outside the check |
| --- | ---: | --- | --- |
| `spectra` | 4 | [XIV](papers/463-476/check.py), [XXII](papers/552-564/check.py), [XXIII](papers/565-577/check.py) and [XXIV](papers/578-595/check.py) run finite identities, numerical examples and spectral diagnostics. | Uniform estimates for the interacting Wilson measure, limit passages and novelty. |
| `pinned` | 1 | [Wilson-Pinned-Check.py](checks/coupling/Wilson-Pinned-Check.py) uses exact rational bounds and subdivision for two rows of [§790](notes/coupling/Pinned-767-790.md). | Analytic angle bounds, heat-bath comparison and the physical transfer argument. |
| `spin` | 5 | [1536](formal/1536/Check.py), [1572](formal/1572/Check.py), [Scales](formal/1572/Scales.py), [1584](formal/1584/Check.py) and [Larger](formal/1584/Larger.py) check finite truncations and example geometries. | Uniform concentration, arbitrary chord lists, usable block widths and a lower bound on the physical gap. |
| `reports` | 2 | [1236](formal/1236/Replay1236.py) and [1242](formal/1242/Replay1242.py) check source digests and stored reports. | Fresh Lean compilation, the outstanding upstream proof import and later checkpoints. |

## What the numbers mean

### Pinned comparison

The standalone standard-library command is `python3 checks/coupling/Wilson-Pinned-Check.py`. The script reconstructs the 0.600 and 0.613 rows from the pinned note using the [earlier code](checks/coupling/Wilson-731-766-Checks.py). The historical note also mentions an earlier script called `Wilson-767-790-Checks.py`. That original script is absent here.

| Coefficient | Three-site cells | Four-site cells | Minimum margin, rounded | Required margin |
| ---: | ---: | ---: | ---: | ---: |
| 0.600 | 373 | 214 | 0.021657308356 | 0.02165 |
| 0.613 | 2,990 | 3,179 | 0.000430842010675 | 0.00043 |

The margins bound the raw comparison. The last conversion to physical lattice energy uses the assumptions in the note. The script makes no statement about the exact endpoint beyond the two rows tested.

### Lean evidence

The two verification directories preserve overlapping snapshots, including source manifests, logs and declaration indexes. **Do not add their counts.** The review ran both scripts with `--check-only`. Lean was unavailable for a fresh build.

| Snapshot | Modules in the saved check | Theorems or lemmas reported | Axiom reports | Boundary |
| --- | ---: | ---: | ---: | --- |
| [§1236](formal/1236/) | 304 | 1,200 | 1,208 | Includes the conditional [finite-box implication](formal/1236/YMPeriod.lean#L72-L75). |
| [§1242](formal/1242/) | 361 | 1,483 | 1,495 | Includes earlier material. The saved audit excludes [WyattLive.lean](formal/1242/WyattLive.lean), whose upstream import was pending. |

For a fresh §1236 replay, [Replay1236.py](formal/1236/Replay1236.py) specifies Lean 4.33.0-rc1 and a pinned Mathlib revision. Set `MATH_PROJECT` to a prepared Lake project with that dependency built and run `python3 formal/1236/Replay1236.py`. The [§1242 replay guide](formal/1242/README.md) uses a different toolchain and an external checkout. Its recorded build state applies to that historical snapshot.

Later [round directories](formal/) preserve Lean sources and accompanying Python scripts, with axiom reports or evidence tables where available. They share dependencies across rounds. The historical environment scripts and compiled caches are omitted. There is no single verified Lean project covering the collection.

For the final round, [backfill.csv](formal/1584/backfill.csv) distinguishes paper claims from individual scalar checks. [D1584](formal/1584/D1584.lean) contains the weighted-estimate inequalities, [E1584](formal/1584/E1584.lean) the four-slice identities and [Window1584](formal/1584/Window1584.lean) two scalar implications. The spin-window proofs remain analytic drafts.

## Manuscript builds

The four linked volumes were rebuilt twice each with pdfLaTeX in clean working directories. Page counts matched the saved PDFs at 100, 68, 100 and 117 pages, respectively. The repository preserves the original PDFs. The rebuild checks that the sources produce readable manuscripts. It does not establish byte identity or mathematical correctness.

With a full TeX Live installation, run the following from `yang-mills/`.

```bash
set -e
for volume in 463-476 552-564 565-577 578-595
do
  (
    cd "papers/$volume"
    pdflatex -no-shell-escape -halt-on-error -interaction=nonstopmode wilson.tex
    pdflatex -no-shell-escape -halt-on-error -interaction=nonstopmode wilson.tex
  )
done
```

Other source packages include their own build notes. Stored outputs inside individual packages record historical runs. The table above defines the scope of this replay.
