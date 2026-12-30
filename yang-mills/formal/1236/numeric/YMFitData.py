"""Regenerate the 300-cell witnesses from the unmodified Wilson script.
Each entry is numerator over 2**25. Python only chooses candidates.
The Lean fit checker independently tests the upper envelope given this list.
"""
from pathlib import Path
from fractions import Fraction as Q
src=Path("Wilson-1126-1132.py").read_text()
src=src.replace('    M=5+20*','    global cells\n    cells=list(bounds)\n    M=5+20*')
src=src.replace('        best=min(bound(i) for i in range(lo,hi+1))','''        best=min(bound(i) for i in range(lo,hi+1))
        idx=next(i for i in range(lo,hi+1) if bound(i)==best)
        print("fit",n,idx,float(best),best.numerator.bit_length(),best.denominator.bit_length(),flush=True)
        slope=Q(idx,100000)
        a=1-slope*M
        ys=[y-K+K/(a+slope*x) for x,y in pts]
        print("q",ys.index(max(ys)),float(max(ys)), "eps", float(max(ys)-best),flush=True)''')
src=src.replace('        c=max(c,c2)','''        print("cost c",float(c),"c2",float(c2),"w",float(w),"vmean",float(vmean), "L",float(L),"shift",float(shift),flush=True)
        c=max(c,c2)''')
env={'__name__':'_input_'}
exec(compile(src,"Wilson-1126-1132.py","exec"),env)
lines=["/- 60-subintervals-per-unit witnesses over five units. Pair entries are adjacent and",
       "opposite numerators in units of 2^-25, increasing by the left endpoint from zero. -/","namespace YMFit"]
for n in [446,445,444,443]:
    print(n,flush=True)
    result=env['cert'](Q(n,1000),60)
    print("m e q sp pin bond", *map(float,result),flush=True)
    print("max", *[max(map(float,x)) for x in zip(*env['cells'])],flush=True)
    def num(x):
        y=x*2**25
        assert y.denominator==1
        return y.numerator
    pairs=[f'({num(x)},{num(y)})' for x,y in env['cells']]
    assert len(pairs)==300
    lines.extend(['',f'def cells{n} : List (Nat × Nat) := [',',\n'.join('  '+','.join(pairs[i:i+6]) for i in range(0,len(pairs),6))+']'])
    Path("YMFitData.lean").write_text('\n'.join(lines+["end YMFit",""]))
