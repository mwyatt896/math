"""Independent binary prefix-sum enumeration, averaging checks, Fano normalization."""
import ast,csv,math
from collections import Counter
from itertools import combinations
from fractions import Fraction

def census(n):
    good=set()
    units=[j for j in range(1,n) if math.gcd(n,j)==1]
    for more in combinations(range(2,n),n//2-1):
        c=[0]*(n+1)
        for j in (1,)+more: c[j]=-1
        p=tuple(i for i in range(n) for k in range(1+c[i+1]-c[i]))
        assert len(p)==n and sum(p)==n*n//2 and min(p)>=1
        if all(sum((a*j-h)%n for a in p)==n*n//2
               for j in units for h in set(range(n))-{(a*j)%n for a in p}):
            good.add(p)
    return good

def check(n,p,b,route,w):
    lengths=[n//m for m,a in b]
    assert all(0<a<m and n%m==0 for m,a in b)
    xs=[list(range(a,n,m)) for m,a in b]
    assert tuple(sorted(sum(xs,[])))==p
    # Action of diagonal generators and permutations on the chosen residue.
    denom=1
    for (m,a),B in zip(b,xs):
        assert len(set(B))==len(B) and all((i-B[0])%m==0 for i in B)
        denom*=math.factorial(len(B))
    k=len(b)
    assert sum(lengths)==n
    mids=sum(i%2==0 for i in lengths)
    assert mids%2==k%2
    pairs=sum((i-1)//2 for i in lengths)+mids//2
    weights=lengths+([n//2] if k%2 else [])
    if k<=4:assert route=='small'
    if k==5:assert route=='positive'
    if k>=6:
        ns=[a for m,a in b if m==n]
        assert n==18 and len(set(ns))==len(ns)
        if k==6:
            assert route=='swap' and len(ns)>=2
            weights.remove(1); weights.append(2); denom*=2
        else:
            assert k==7 and route=='square swap' and sorted(weights)==[1,1,1,1,2,3,9,9]
            assert all(m%2==0 and a%2==0 for m,a in b if m in (6,18))
            weights=[6,2,2,4,2,4]; pairs+=1; denom*=4
    assert sorted(weights)==sorted(w) and len(w)+2*pairs==n
    if len(w)<6:return None,denom
    assert len(w)==6 and sum(w)>n
    # Divide all weights and degree by a common factor, then remove a single
    # non-well-formed stratum by taking the second Veronese.
    d=math.gcd(*w); W=sorted(u//d for u in w); N=n//d
    if W==[1,2,2,2,6,6]:
        assert N==18;W=[1,1,1,1,3,3];N=9
    assert all(math.gcd(*s)==1 for s in combinations(W,5))
    for ids in combinations(range(6),4):
        if math.gcd(*(W[i] for i in ids))>1:
            # 5-block cores have pure powers at every axis.
            # 6-block roots use the four unswapped axes in this stratum.
            assert k==5 or (k==6 and W==[1,2,3,3,9,9] and ids==(2,3,4,5))
            assert all(N%W[i]==0 for i in ids)
    assert N<sum(W)
    return (N,tuple(W)),denom
rows=list(csv.reader(open('../Hodge67/Blocks.csv')))[1:]
out=[]
assert len(rows)==85
for n in (12,18):
    good=census(n); shapes=Counter(); core=Counter();total=0
    for degree,e,blocks,route,weights,dim in rows:
        if int(degree)!=n:continue
        p=tuple(int(i)+1 for i in e.split())
        good.remove(p)
        b=ast.literal_eval(blocks)
        fano,den=check(n,p,b,route,ast.literal_eval(weights))
        assert int(dim)==math.factorial(n)//math.prod(math.factorial(v) for v in Counter(p).values())
        total+=int(dim); shapes[len(b)]+=1
        if fano:core[fano]+=1
        out.append((n,e,len(b),str(Fraction(1,den)),fano or 'low dimension'))
    assert not good
    print(n,'profiles by blocks',sorted(shapes.items()),'total rank',total)
    print('normalized Fano cores (degree,weights):',sorted(core.items()))
with open('A.csv','w',newline='') as f:
    z=csv.writer(f);z.writerow(['n','sorted capped tuple','blocks','self coefficient','normalized core']);z.writerows(out)
