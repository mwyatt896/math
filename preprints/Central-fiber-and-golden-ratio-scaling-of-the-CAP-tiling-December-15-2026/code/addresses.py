"""Exact origin-fiber certificates. Coefficients use 1, e, z, ez with e²=3e−1.
In internal coordinates e=(3−√5)/2 and z=exp(−iπ/3).
"""
from collections import defaultdict
from functools import lru_cache
from itertools import product
from pathlib import Path
import csv

ROOT=Path(__file__).resolve().parent
ZERO=(0,0,0,0)
FC=(0,-1,-3,5)
T0=(-1,3,-1,0)
def diff(x,y): return tuple(a-b for a,b in zip(x,y))
def plus(x,y): return tuple(a+b for a,b in zip(x,y))
def scale(k,x): return tuple(k*a for a in x)
def rotate(x,r):
    a,b,c,d=x
    for _ in range(r%6): a,b,c,d=-c,-d,a+c,b+d
    return a,b,c,d
def divide_eta(x):
    a,b,c,d=x
    return 3*a+b,-a,3*c+d,-c
def phi(x):
    a,b,c,d=x
    return -a-b,a+2*b,-c-d,c+2*d
def times2(x,y):
    a,b=x;c,d=y
    return a*c-b*d,a*d+b*c+3*b*d
def times(x,y):
    a,b=x[:2],x[2:];c,d=y[:2],y[2:]
    ac,bd,ad,bc=times2(a,c),times2(b,d),times2(a,d),times2(b,c)
    return diff(ac,bd)+plus(plus(ad,bc),bd)
def norm2(x):
    a,b=x[:2],x[2:]
    return plus(plus(times2(a,a),times2(a,b)),times2(b,b))
def sgn(n): return (n>0)-(n<0)
def sign(x,physical=False):
    a,b=x; u=2*a+3*b;v=b if physical else -b
    if u*v>=0:return sgn(u or v)
    return sgn(u)*sgn(u*u-5*v*v)
def inside(x,bound,den=1,physical=False):
    return sign(diff(scale(den*den,norm2(x)),bound),physical)<=0

def rows(name):
    with (ROOT/name).open() as f: return list(csv.DictReader(f))
EDGE=defaultdict(list)
native=set()
for r in rows('native-digits.csv'):
    p,i,c,j,s=r['parent'],int(r['parent_turn']),r['child'],int(r['child_turn']),int(r['slot'])
    x=tuple(int(r[k]) for k in 'ABCD')
    EDGE[c+str(j)].append((p+str(i),x,s))
    native.add((p,i,c,j,x))

def check_source():
    pub={(r['parent'],int(r['turn']),r['child'],int(r['child_turn']),tuple(int(r[k]) for k in 'ABCD')) for r in rows('printed-digits.csv')}
    print_basis={(p,(i-(p=='H'))%6,c,(j-(c=='H'))%6,x) for p,i,c,j,x in native}
    missing=print_basis-pub; extra=pub-print_basis
    assert len(native)==len(pub)==132 and len(pub&print_basis)==130
    assert missing=={(p,4,'F',3,(2,-3,-1,3)) for p in 'PF'}
    assert extra=={(p,4,'F',3,(2,-3,-5,3)) for p in 'PF'}
    for p,i,c,j,x in native: assert (p,(i+1)%6,c,(j+1)%6,rotate(x,1)) in native
    # Multiplication by t0 has these four lattice columns. Test integral division on every digit.
    from fractions import Fraction
    cols=[times(T0,tuple(int(k==j) for k in range(4))) for j in range(4)]
    for _,_,_,_,digit in native:
        mat=[[Fraction(cols[j][i]) for j in range(4)]+[Fraction(digit[i])] for i in range(4)]
        for j in range(4):
            k=next(i for i in range(j,4) if mat[i][j]);mat[j],mat[k]=mat[k],mat[j]
            pivot=mat[j][j];mat[j]=[a/pivot for a in mat[j]]
            for i in range(4):
                if i!=j:
                    coeff=mat[i][j];mat[i]=[a-coeff*b for a,b in zip(mat[i],mat[j])]
        assert all(row[-1].denominator==1 for row in mat)
    # Disc radius 5/2: digits bounded by (5/2)(1−e).
    # Physical parents of sites in radius 12 stay there strictly.
    for _,_,_,_,x in native:
        assert inside(x,scale(25,times2((1,-1),(1,-1))),2)
        assert sign(diff(norm2(x),scale(144,times2((-1,1),(-1,1)))),True)<0
    assert all((p,(i-(p=='H'))%6,c,(j-(c=='H'))%6,x) in pub for p,i,c,j,x in native if i==0)
    print('Source: 22/22 reference placements match, 130/132 printed rotated entries match.')
def live_graph(graph):
    live=set(graph)
    while True:
        nxt={v for v in live if any(w in live for w in graph[v])}
        if nxt==live:return {v:[w for w in graph[v] if w in live] for v in live}
        live=nxt

def check_core():
    # In normalized coordinates |x/t0|<2 and |x*/t0*|<3.
    assert sign(diff(norm2(T0),(36,0)),True)>0
    assert sign(diff(scale(36,norm2(T0)),(25,0)))>0
    # For u+v z in these two discs, |u|,|v| ≤ 2R/√3.
    # Thus if u=a+b e, |b|< (4+6)/√15 <3, |a|<6/√3+2e<5, likewise c,d.
    sites=set()
    for a,b,c,d in product(range(-5,6),range(-3,4),range(-5,6),range(-3,4)):
        x=times(T0,(a,b,c,d))
        if inside(x,(144,0),physical=True) and inside(x,(25,0),2):sites.add(x)
    graph={(k,w):[(p,v) for p,b,s in EDGE[k] for v in [divide_eta(diff(w,b))] if v in sites] for w in sites for k in EDGE}
    live=live_graph(graph)
    assert len(sites)==67 and len(live)==96
    loops={v for v in live if v in live[v]}
    # Once self-loops are removed the graph is acyclic.
    assert not live_graph({v:[w for w in edges if w!=v] for v,edges in live.items()})
    expected={(p+str(r),rotate(w,r)) for p,w in [('H',ZERO),('H',(-2,1,1,1)),('F',FC)] for r in range(6)}
    assert loops==expected
    for r in range(6):
        for k,allowed in [('H',[('H'+str(r),ZERO)]),('P',[('H'+str((r+4)%6),rotate((1,1,1,-2),r))]),('F',[]),('T',[])]:
            assert live.get((k+str(r),ZERO),[])==allowed
            if allowed: assert live[allowed[0]]==allowed
        marker=('F'+str(r),rotate(FC,r));assert live[marker]==[marker]
    print(f'Physical core: {len(sites)} sites, {len(live)} live colored sites, 18 singleton cycles. Origin: H or P in six turns.')
def normalized(i,j,x):
    r=int(i[1])
    return i[0],j[0]+str((int(j[1])-r)%6),rotate(x,-r)

def exclusion(layer):
    two=layer=='zoom'
    def next_states(i,j,x):
        for p,a,s in EDGE[i+'0']:
            v=plus(x,phi(a) if two else a)
            for q,b,h in EDGE[j]:
                w=divide_eta(diff(v,b))
                # Separation at most (5/2)(1+|k|), with k=e−1 or 1.
                bound=scale(25,times2((2,-1),(2,-1))) if two else (100,0)
                if inside(w,bound,2):yield normalized(p,q,w)
    roots=set()
    masks={('H','F0'),('P','F2')}; zoom={('H','H3'),('H','P1'),('P','H5'),('P','P3')}
    for i in 'HP':
        for j,r in product('HP' if two else 'F',range(6)):
            if (i,j+str(r)) in (zoom if two else masks):continue
            # Both root germs have unique first ancestry and eventually self-loop.
            x=ZERO if two else rotate(FC,r)
            def first(k):
                color,turn=k[0],int(k[1])
                p,s={'H':('H',1),'P':('H',6),'F':('F',4)}[color]
                return next((q,b) for q,b,t in EDGE[k] if q[0]==p and t==s)
            p,a=first(i+'0');q,b=first(j+str(r))
            roots.add(normalized(p,q,divide_eta(diff(plus(x,phi(a) if two else a),b))))
    graph={};todo=list(roots)
    while todo:
        n=todo.pop()
        if n in graph:continue
        graph[n]=list(next_states(*n));todo.extend(x for x in graph[n] if x not in graph)
    counts=dict.fromkeys(graph,1)
    for _ in range(8):counts={n:sum(counts[m] for m in edges) for n,edges in graph.items()}
    bound=max(counts.values())
    assert bound*100**8 < 685**8  # 6.85 < e^(−2)
    assert (len(graph),bound)==((3769,2742131) if two else (4576,3353379))
    print(f'{layer}: {len(graph)} carry states, max length-8 count {bound}, below 6.85^8.')
def check_vertex():
    # Minimize the axial coordinate v in u+v*z (maximize Cartesian height).
    from functools import cmp_to_key
    order=cmp_to_key(lambda x,y:sign(diff(x,y)))
    origin=FC[2:]
    lower=dict.fromkeys(EDGE,(-3,0))  # |v| ≤ 5/sqrt(3) by the disc bound
    for n in range(1,19):
        values={k:[(plus(b[2:],times2((0,1),lower[q])),q,s)
                   for q,b,s in e] for k,e in EDGE.items()}
        other=[v for v,q,s in values['F0'] if (q,s)!=('F0',4)]
        if all(sign(diff(v,origin))>0 for v in other):
            print('F0 self-loop uniquely exposes its vertex, truncation depth',n);return
        lower={k:min((v for v,q,s in e),key=order) for k,e in values.items()}
    raise AssertionError('No strict separation of the other branches')
def positive_witnesses():
    den=5003
    @lru_cache(maxsize=60000)
    def feasible(k,v,n):
        if not inside(v,(25*den*den,0),2):return False
        if n==0:return True
        return any(feasible(p,divide_eta(diff(v,scale(den,b))),n-1) for p,b,s in EDGE[k])
    for a,b,i,j in [(11,180,'H5','H2'),(-589,677,'H0','P1'),(-483,-616,'P0','H5'),(-317,-179,'P0','P3')]:
        v=(a,0,b,0)
        for x,k in ((v,i),(phi(v),j)):
            assert inside(x,(den*den,0))
            depth=12
            assert [c for c in sorted(EDGE) if feasible(c,x,depth)]==[k]
            options=[(p[0],s) for p,b,s in EDGE[k] if feasible(p,divide_eta(diff(x,scale(den,b))),depth)]
            assert options==[('H',1 if k[0]=='H' else 6)]
        print('Positive regular germ witness:',a,b,'/',den,i,j)
if __name__=='__main__':
    check_source();check_vertex();check_core();exclusion('marker');exclusion('zoom');positive_witnesses()
