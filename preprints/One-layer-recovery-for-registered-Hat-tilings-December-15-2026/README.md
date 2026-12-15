# One-layer recovery for registered Hat tilings

[Paper](paper.pdf) · [Build source](build/main.tex) · [Checks](code/check.py) · [BibTeX](CITATION.bib) · [Manuscript map](../../CONTENTS.md#family-013)

Matt Wyatt · Paper 013 · 15 December 2026 · Independent research draft

A registered map gives the pose at each anchor of a known triangular grid, with zero recording an empty anchor. Every finite hole is recoverable from its first exterior layer, even for disconnected holes. In the supplied example 48 readings restore 169 missing symbols. The observation width is sharp for clean data. The general search can take exponential time. With e wrong readings and s flagged omissions, 2e + s + 1 layers suffice.

## Results and assumptions

| Claim | Proof and executable checks |
| --- | --- |
| Theorem 1.1, one-layer recovery | Section 6 splices a passing filling into the unknown tiling. The [triangle decoder](code/triangles.py) searches at most 13 to the power of the number of erased sites. |
| Theorem 1.2, bounded defects | Sections 2–3 use the full-family hypotheses. For the registered Hat shift, [Barbieri, García-Ramos and Li, Proposition 5.4](https://arxiv.org/abs/1911.00785) also gives the rigidity step. |
| Theorem 4.3, two-layer recovery | The eight-kite footprint gives a direct proof. [HatRepair.lean](../../lean/Recovery/HatRepair.lean) checks the symbolic implication. |
| Proposition 5.1 and Corollary 5.2, forests | [Enumeration of 948 stars](code/local_star.py) and [linear leaf decoder](code/forest.py). |
| Theorem 6.1, triangle characterization | [Synchronous filtering and radius-two joins](code/triangles.py) verify the counts in the paper. The all-zero plane is the only extra solution. |
| Lemma 7.1, disagreement paths | [Independent 19-site enumeration](code/independent.py), [seven-site path check](code/one_layer.py) and [alternative decoder](code/decode.py). [OneLayer.lean](../../lean/Recovery/OneLayer.lean) checks the conditional splicing and noise arguments. |

The Hat argument uses [Labbé and Selinger, §4.2](https://arxiv.org/abs/2604.20964) for the entire registered shift. The Spectre application is conditional on [Baake, Gähler, Mazáč and Sadun, §1](https://arxiv.org/abs/2411.15503v3) covering every shape-legal tiling of the specified hand and frame. [Li and Boyle](https://arxiv.org/abs/2311.13040) treat Penrose codes. The Hat question is [Batle and Bednorz, Conjecture 8](https://arxiv.org/abs/2607.15326v2). These algorithms act on classical placement records.

## Run the checks

Use Python 3.10 or later, the standard library and assertions enabled. From this directory run

```sh
sh check.sh
```

The script runs `local_star`, `forest`, `one_layer`, `independent`, `decode` and `triangles` in that order and compares their output with [expected.txt](code/expected.txt). The last program checks the reference polygon by edge cancellation, compares all twelve poses across both representations and verifies the complete triangle certificate. It also tests eight balls, every nonempty subset of the central star and 16 placements of an error and a flagged omission across four layers.

## Try the decoder

Run this example from `code/`. The signed labels are 0 for empty and ±k for k from 1 to 6. A negative sign reflects across the first grid axis before k − 1 counterclockwise turns of 60 degrees. The fixture and the path decoder use 6 + k for −k. The function `signed` converts these labels.

```python
import json
from pathlib import Path
from independent import ball
from triangles import decode, decode_noisy, first_layer, signed

sample = {(a, b): signed(v) for a, b, v in json.loads(Path("example.json").read_text())}
hole = set(ball(7))
ring = {p: sample[p] for p in first_layer(hole)}
assert len(ring) == 48
assert decode(hole, ring) == {p: sample[p] for p in hole}

hole = set(ball(1))
readings = {p: sample[p] for p in set(ball(5)) - hole}
readings[2, 0] = 0 if readings[2, 0] else 1
readings[3, 0] = None
assert decode_noisy(hole, readings, 1, 1) == {p: sample[p] for p in hole}
```

The clean decoder takes exactly the first exterior layer. For noisy data provide the full prescribed width with `None` at each flagged omission. Both routines assume a genuine underlying plane record. Passing local tests alone does not certify that arbitrary input extends to the plane.

[example.json](code/example.json) gives 217 triples on a radius-eight patch centered at site (17, −4) in a depth-three H patch of the December 12 Hat construction using Craig S. Kaplan’s hatviz geometry. The exhaustive proofs do not use the fixture.

## Lean

See [the proof catalogue](../../lean/README.md#recovery-and-counting) for the pinned toolchain and run `lake build` in the [Lean project](../../lean/). Frozen and Components prove the symbolic rigidity argument. Collar and HatRepair prove recovery from an enclosing stencil and from several rings. Information and Redundancy give the distance and disjoint-set arguments. OneLayer imports the earlier lemmas and uses the path hypothesis for the shorter width.

The Lean development does not derive the tiling classifications or formalize the Spectre reduction. It does not run the finite geometry check in the kernel. The triangle characterization, the zero-width obstruction and the finite enumeration are outside Lean.

## Build the paper

The [LaTeX source](main.tex) includes its references. The vector figure is supplied. To regenerate it, install ReportLab and run `mkdir -p build && python3 code/figure.py && cp build/collars.pdf .` from this directory. With TeX Live, compile as follows.

```sh
pdflatex -no-shell-escape -halt-on-error main.tex
pdflatex -no-shell-escape -halt-on-error main.tex
pdflatex -no-shell-escape -halt-on-error main.tex
cp main.pdf paper.pdf
```

This manuscript and the accompanying checks were developed with assistance from ChatGPT and Codex. No claim of priority is made.

## Related open problems

- [Bounded defect exclusion for Hat tilings](../../README.md#open-problems-and-related-work) · Proposed proof
- [Constant-Query Locally Decodable Codes with Polynomial Blocklength](../../README.md#open-problems-and-related-work) · Related model

## Repository checks

From this directory run `python3 -B code/check.py` with Python 3.10 or later. Compare the results with the [recorded output](code/expected.txt). These finite checks leave the general proofs and priority for independent review.
