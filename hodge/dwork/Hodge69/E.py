import csv,math
rows=[r for r in csv.DictReader(open('../Hodge67/Blocks.csv')) if r['degree']=='18']
assert len(rows)==45
R=[tuple(int(x)+1 for x in r['sorted exponents'].split()) for r in rows]
assert len(set(R))==45
def orbit(v):
    return sorted({R.index(tuple(sorted(a*(x-h)%18 for x in v))) for h in range(18) if h not in v for a in range(18) if math.gcd(a,18)==1})
def period(v):
    return min(i for i in range(1,19) if tuple(sorted((x+i)%18 for x in v))==v)
def seed(v):
    if period(v)<18: return 'periodic'
    if set(range(18))-set(v)=={0}:return 'Newton'
    if set(range(18))-set(v)=={0,9} and sum(i for i in set(v) if v.count(i)==2)==18:return 'Newton'
    return 'other'
O={tuple(orbit(v)) for v in R}
assert len(O)==12 and sorted(i for o in O for i in o)==list(range(45))
with open('E.csv','w') as f:
 w=csv.writer(f)
 w.writerow(['zero-based H67 degree-18 indices','period','rank','seed class','weights'])
 for o in sorted(O):
    assert len(set(seed(R[i]) for i in o))==1
    row=[' '.join(map(str,o)),period(R[o[0]]),sum(int(rows[i]['dimension']) for i in o),seed(R[o[0]]),' '.join(sorted(set(rows[i]['final weights'] for i in o)))]
    w.writerow(row)
    print(row)
T=[]
from itertools import product
for b,c,x in product(range(2),range(8),range(17)):
 if (6*b+2*c+x)%18 or (2*b+c)%3==0:continue
 e=tuple(sorted(a+1+j*(18//w) for w,a in zip((9,6,2,1),(0,b,c,x)) for j in range(w)))
 T.append(R.index(e))
assert sorted(T)==orbit(R[1]) and len(T)==10
print('9621 moving sector',T)
assert 3**5*9**5>2**10*94*120 and 94**2>12*3**6
