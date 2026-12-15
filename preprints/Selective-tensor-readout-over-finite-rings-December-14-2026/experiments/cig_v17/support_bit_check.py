"""Small independent check of the binomial-count support compiler.

For a word, run s lexicographically ordered parallel accepting paths, with
edge multiplicity given by residues in Z/(2^h). Count modulo two.
"""
from itertools import product
from collections import defaultdict
import random, json, time
from pathlib import Path
from graded_readout import evaluate


def binomial_bit(left,layers,right,h,word,k):
    q=1<<h;s=1<<k;d=len(left)
    Ms=[[left]]+[layer[b] for layer,b in zip(layers,word)]+[[[a] for a in right]]
    states={( (0,)*s,0 ):1}
    for M in Ms:
        options=[[(j,l) for j,c in enumerate(row) for l in range(c%q)] for row in M]
        next_states=set()
        for (positions,flags) in states:
            for edges in product(*(options[p] for p in positions)):
                newflags=flags;ok=True
                for i in range(s-1):
                    if flags>>i&1:continue
                    if edges[i]>edges[i+1]:ok=False;break
                    if edges[i]<edges[i+1]:newflags|=1<<i
                if not ok:continue
                key=(tuple(j for j,l in edges),newflags)
                if key in next_states:next_states.remove(key)
                else:next_states.add(key)
        states=dict.fromkeys(next_states,1)
    return int(((0,)*s,(1<<(s-1))-1) in states)


def test():
    rng=random.Random(153);checks=0;cases=0;start=time.perf_counter()
    for h,d,num in [(1,3,20),(2,2,40),(3,1,12)]:
        q=1<<h
        for _ in range(num):
            n=rng.randint(0,3);left=[rng.randrange(q) for _ in range(d)];right=[rng.randrange(q) for _ in range(d)]
            layers=[[[[rng.randrange(q) for _ in range(d)]for _ in range(d)] for _ in range(2)]for _ in range(n)]
            cases+=1
            for w in product((0,1),repeat=n):
                v=evaluate(left,layers,right,h,w)
                bs=[binomial_bit(left,layers,right,h,w,k) for k in range(h)]
                assert sum(b<<k for k,b in enumerate(bs))==v
                checks+=h
    return {'programs':cases,'bit_comparisons':checks,'seconds':time.perf_counter()-start}

if __name__=='__main__':
    r=test();Path(__file__).with_name('support_bit_results.json').write_text(json.dumps(r,indent=2)+'\n');print(json.dumps(r,indent=2))
