# Working with the collection

## Corrections

Please open an [issue](https://github.com/mwyatt896/math/issues) with the paper title, edition date and location of the first unsupported step. A counterexample or a reference to earlier work is especially useful.

## Preparing an edition

1. Give the family a stable number in [CONTENTS.md](../CONTENTS.md). Create a dated directory under [preprints](../preprints/) for the edition. Use an existing paper as a template.
2. Include `paper.pdf`, `build/main.tex` and a README with the summary, citation, build commands and exact scope of verification. Keep exploratory files outside this repository.
3. Put any standalone Python demonstrations in `code/`. Record their combined output in `code/expected.txt` in alphabetical filename order. The checks run each file with assertions enabled.
4. For new Lean work, update the [proof catalogue](../lean/README.md), [build targets](../lean/lakefile.toml) and [imports](../lean/Evidence.lean). State all hypotheses that remain to be verified.
5. Add the newest date at the top of [history.md](../history.md). Refresh the [landing page](../README.md) and [overview source](../preprints/overview.tex). Link earlier editions when revising a manuscript. If a result is withdrawn, explain the gap on its edition page and in the history.

Build each changed paper from its own directory as described in its README. From the repository root, run

```sh
latexmk -pdf -halt-on-error -interaction=nonstopmode preprints/overview.tex
python3 scripts/check.py
(cd lean && lake build)
```

For a first Lean build see the [setup instructions](../lean/README.md#rebuild). The automated workflow covers local links and Python examples. Inspect the PDF and Lean output separately before posting.
