# Can a Wilson field preserve one bit?

Periodic Wilson Time XII, CDXLII–CDLI, 18 December 2026. Working supplement for mathematical review.

## Reading guide

Start with pages 2–3 and 40–46 for the equivalence between exponential decay of a reflected time difference and exponential decay of the maximum field contrast of a persistent binary record. Pages 47–54 compare laws for opposite answers and give a recursion for the amount matched at each output. Its convergence rate does not bound the total mass from below. No physical four-dimensional rate or continuum construction has been established.

| Pages | Calculation |
| --- | --- |
| 1–4 | Physical Wilson transfer, return, limits and conditional information |
| 5–11 | Cylinder spectrum and threshold for compact connected groups with simple Lie algebra |
| 12–21 | Derivative counterexample and finite changes |
| 22–30 | Sparse changes and propagation of slow directions |
| 31–39 | Comparison of cuts and the regular-tree counterexample |
| 40–46 | Persistent bits, threshold estimates, per-link polynomial bound |
| 47–54 | Pairing, Wilson action costs, counterexample, exact matching recursion and its limits |
| 55–57 | Rough-face estimate, checks, manuscript comparison and references |

## Build the PDF

Keep all TeX files together. With TeX Live including Latin Modern, microtype, geometry, fancyhdr, hyperref and the standard AMS, table and color packages, run this command twice.

    pdflatex -halt-on-error -interaction=nonstopmode wilson.tex

The output is wilson.pdf. There are 57 pages with a bookmark for each page.

## Run the checks

Use Python with NumPy and SciPy. The recorded environment used Python 3.12.16, NumPy 2.3.5 and SciPy 1.17.0. No downloads or external datasets are required once dependencies are installed.

    python3 -B check.py > reproduced.txt
    diff -u results.txt reproduced.txt

Leave assertions enabled. The runner fixes linear algebra thread counts in each subprocess. Last digits can vary between platforms. The following nine scripts are independent of the TeX build.

| File | Main check |
| --- | --- |
| sharp.py | Character truncations and numerical form comparisons |
| adverse.py | Heat ripples, Fourier coefficients and Gaussian identities |
| pin.py | Finite channel inequalities, path motions and heat comparisons |
| space.py | Ordered scores, exchange and sparse changes |
| stable.py | Window estimates, transfers and returning components |
| transfer.py | Trace comparisons, group examples and radial ratios |
| edge.py | Enumeration, moments, generating function and edge asymptotics |
| binary.py | Entire small rings, weighted threshold sweeps and positive truncation |
| match.py | Affinities, action costs, sharp error bounds, normalized updates and the square example |

Finite checks detect errors in formulas and proposed implications. The continuum claims require separate proofs. This archive has no proof assistant dependencies or formal certification.

