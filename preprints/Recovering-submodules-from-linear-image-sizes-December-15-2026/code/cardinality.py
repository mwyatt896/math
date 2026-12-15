"""Independently minimize decision depth when only |D| is requested."""
from functools import lru_cache
import json
from pathlib import Path
from rings import Ring

if not __debug__:
    raise SystemExit("Run without -O")


def optimum(data):
    # Rows indexed by targets, columns by permitted queries. An integer
    # bitmask encodes a subset of targets. Labels are module cardinalities.
    n = len(data)
    colors = {}
    for i, (label, line) in enumerate(data):
        colors[label] = colors.get(label, 0) | (1 << i)
    cuts = []
    for col in zip(*(line for _,line in data)):
        blocks = {}
        for i,v in enumerate(col):
            blocks[v] = blocks.get(v, 0) | (1 << i)
        if len(blocks) > 1:
            cuts.append(tuple(blocks.values()))

    @lru_cache(None)
    def opt(S):
        if any(S & color == S for color in colors.values()):
            return 0
        # A separating query exists for each pair, giving this elementary bound.
        best = S.bit_count() - 1
        for cut in cuts:
            children = sorted((S & b for b in cut if S & b), key=int.bit_count, reverse=True)
            if len(children) == 1:
                continue
            worst = 0
            for child in children:
                worst = max(worst, 1 + opt(child))
                if worst >= best:
                    break
            best = min(best, worst)
        return best
    return opt((1 << n) - 1)


if __name__ == "__main__":
    cases = json.loads(Path(__file__).with_name("results.json").read_text())["cases"]
    tot = 0
    for c in cases:
        R = Ring(c['ring'], c['q'], c['m'], c['h'])
        S = R.modules()
        probes = list(R.directions())
        data = {D:(len(D), tuple(len({R.dot(x,y) for y in D}) for x in probes)) for D in S}
        assert len({t[1] for t in data.values()}) == len(data)
        for rec in c['tests']:
            d,e = rec['d'], rec['e']
            valid = [data[D] for D in S if len({x[:d] for x in D}) == R.n**d
                     and all(len({x[i] for x in D}) == R.n for i in range(d,d+e))]
            assert len(valid) == rec['modules']
            assert optimum(valid) == rec['adaptive']
            tot += 1
    print(f"Cardinality-only decision depth verified in all {tot} settings.")
