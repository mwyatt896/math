"""Turn the rational-output log into proposed one-billionth intervals.
The intended checks are explicit Lean inequalities. The log only selects endpoints.
"""
from pathlib import Path
from fractions import Fraction as Q
import re
log=Path("YMFitInputs.log").read_text()
for n in [446,445,444,443]:
    block=log.split(f'{n}\n',1)[1].split('max ',1)[0]
    i,j,k=map(int,re.findall(r'fit [12] (\d+) ',block))
    vals=re.search(r'm e q sp pin bond (.+)',block).group(1).split()
    m,e,q,sp,pin,bond=[int(Q(x)*10**9) for x in vals]
    lines=['import YMFitTail','namespace YMFit','set_option maxHeartbeats 20000000','set_option maxRecDepth 16000','set_option synthInstance.maxSize 2000','',f'def b{n} : Rat := {n}/1000','']
    clauses=[]
    def interval(x,low):
        return f'{low}/1000000000 < {x} ∧ {x} < {low+1}/1000000000'
    b=f'b{n}'
    data=f'cells{n}'
    args=f'{b} {i} {j} {k} {data}'
    clauses.append(f'{data}.length = 300 ∧ admissible {b} 2 {i} ∧ admissible {b} 1 {j} ∧ admissible {b} 1 {k}')
    clauses.append(f'safe {b} {b}')
    clauses.append(interval(f'spatial {args}',sp))
    clauses.append(interval(f'pin {b} {data}',pin))
    clauses.append(interval(f'bond {b} {b}',bond))
    clauses.append(interval(f'left {args}',m))
    clauses.append(interval(f'right {b} {data}',e))
    clauses.append(interval(f'quotient {args}',q))
    clauses.append(f'0 < left {args} ∧ 0 < right {b} {data} ∧\n    0 < quotient {args} ∧ quotient {args} < 1 ∧\n    pin {b} {data} - spatial {args} < bond {b} {b} ∧\n    fit {b} 2 {i} true {data} < 2 ∧ fit {b} 1 {j} true {data} < 2 ∧ fit {b} 1 {k} false {data} < 2')
    if n==446:
        clauses.append(f'safe {b} (weighted {b})')
        clauses.append(interval(f'spatial {args} + 2*bond {b} (weighted {b})',2997536492)+f' ∧\n    spatial {args} + 2*bond {b} (weighted {b}) < 3')
    lines.extend([f'theorem terminal{n} :','    '+' ∧\n    '.join(clauses)+' := by',
                  '  dsimp only [admissible,safe]','  decide +kernel','',
                  f'#print axioms terminal{n}','end YMFit'])
    path=Path(f'YMFit{n}.lean')
    content='\n'.join(lines)+'\n'
    if not path.exists() or path.read_text()!=content:
        path.write_text(content)
