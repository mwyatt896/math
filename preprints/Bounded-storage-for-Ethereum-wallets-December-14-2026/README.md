# [Bounded Storage for Ethereum Wallets](paper.pdf)

*Research note · Matt Wyatt · 14 December 2026* · [Family 003](../../CONTENTS.md#family-003) · [History](../../history.md#bounded-storage-for-ethereum-wallets)

**If P = NP were proved tomorrow, what could a wallet still keep private?**

Anyone who archives an encrypted payment memo today can try a better algorithm on it years from now. The [bounded-storage model](https://people.seas.harvard.edu/~salil/research/localext.pdf) takes that possibility to its limit. Give an observer unlimited computation after a deadline. What information would they have needed to save beforehand?

## Why a relay request matters

Imagine three independent fair bits. A wallet picks one at random. An observer sees all three, saves one bit, then learns which position the wallet picked. How often can the observer recover the bit the wallet wanted?

| What the observer learns before saving | An optimal way to spend one bit | Best success |
| --- | --- | --- |
| Nothing about the position | Save the majority of the three bits | 3/4 |
| Whether the wallet picked the first position | Save the first bit if yes, the second otherwise | 5/6 |
| The exact position | Save the requested bit | 1 |

Simply copying the first bit without a hint succeeds only 2/3 of the time. A privacy analysis that counts how many records the observer copies misses the better strategy. Even a partial hint can make the same storage more valuable.

Page 2 gives the optimum for any early hint that depends only on the index and independent randomness. The first row is a classical [random access code](https://arxiv.org/abs/0810.2937).

## Proposed wallet experiment

Two phones use a shared seed to sample a temporary public stream of fresh randomness. They derive a pad for a synthetic 1 KiB offchain payment memo. After the storage deadline, disclose the seed and ciphertext. Can a coalition of relays and storage providers distinguish two equally likely memos?

Compare Ethereum-style [data availability sampling](https://ethereum.org/developers/docs/data-availability/) with a plain broadcast of the same source. Measure wallet bandwidth, latency and key agreement. Include the cost of recording just one targeted interval. A full external archive defeats this design even if the observer stores nothing privately.

**Status.** The wallet experiment is proposed. The note gives a security target and a written proof for the three-bit example. It makes no security claim for Ethereum. Prepared with AI assistance.

## Reproduce the example

From this directory, run the [Python check](code/one_bit.py) with Python 3.10 or later.

```sh
python3 code/one_bit.py
```

The program enumerates all 256 one-bit summaries, optimizes the decoder for each and checks the formula on 454 integer weight triples. See the [expected output](code/expected.txt).

## Build the PDF

```sh
cd build
latexmk -pdf -halt-on-error -interaction=nonstopmode main.tex
cp main.pdf ../paper.pdf
```

## Citation

```bibtex
@misc{wyatt2026boundedstorage,
  author = {Matt Wyatt},
  title  = {Bounded Storage for {Ethereum} Wallets},
  year   = {2026},
  note   = {Research note, 14 December 2026},
  url    = {https://github.com/mwyatt896/math/tree/main/preprints/Bounded-storage-for-Ethereum-wallets-December-14-2026}
}
```
