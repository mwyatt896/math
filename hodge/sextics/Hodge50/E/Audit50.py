"""Independent H50 E checks. Python 3.11+ with asserts. No dependencies."""
from fractions import Fraction as Q
from itertools import combinations
from math import prod

def roots_design():
    letters = range(6)
    tri = list(combinations(letters,3))
    # Five triangles through infinity using cycle-edges, and complements of
    # diagonals in the finite pentagon.
    design = []
    for i in range(5):
        design.append({5,i,(i+1)%5})
        design.append(set(range(5))-{i,(i+2)%5})
    assert len(set(map(frozenset,design)))==10
    for n in range(3):
        for S in combinations(letters,n):
            assert 2*sum(set(S)<=j for j in design)==sum(set(S)<=set(j) for j in tri)
    for i,j,k,l in ((0,1,k,l) for k,l in combinations(range(2,6),2)):
        def wedge(a,b):
            return [(s in a)*(t in b)-(s in b)*(t in a) for s,t in combinations(letters,2)]
        assert [x-y for x,y in zip(wedge({i,j,k},{i,j,k,l}),wedge({i,j},{i,j,l}))]==wedge({k},{l})
    # Trace arithmetic with w^2=1-w. Evaluate at the two conjugates symbolically.
    def mul(a,b):
        (x,y),(r,s)=a,b
        return x*r+y*s,x*s+y*r-y*s
    def power(u,n):
        v=(1,0)
        for _ in range(n): v=mul(v,u)
        return v
    def conjug(u): return (u[0]-u[1],-u[1])
    for w in [(0,1),(-1,-1)]:
        slope=power(w,4)
        rootgap=(8+6*w[0],6*w[1])
        c=(2+w[0],w[1])
        assert mul(power(w,5),(-8-5*w[0],-5*w[1]))==(-1,0)
        assert mul(slope,conjug(slope))==(1,0)
        assert mul(mul((1+2*w[0],2*w[1]),power(rootgap,3)),
                   mul(power(slope,2),c))==(200,0)
        for n,target in enumerate([0,0,Q(27,5)]):
            a=mul(power(slope,n),c)
            assert (a[0]+conjug(a)[0])*Q(9,25)-Q(27,25)==target
    nodes=32*6**4
    norm=Q(27,5)**2*7776*(1+Q(4096,729))
    assert nodes==41472 and norm==1500768 and norm/144==10422
    print("nodes",nodes,"square",norm,"/36",norm/36,"/144",norm/144,"design",len(design))

# Independent elimination for g=sum(z_i^2) only.  Arguments evaluated as
# scalars. Interpolate pair equations in Y then compute univariate resultants
# over Q via the Euclidean algorithm. Interpolate result in X. All polys
# ascending order. Modular reduction used only for final squarefreeness.
def trim(a):
    while a and not a[-1]: a.pop()
    return a
def divide(a,b,p=0):
    a=a[:]
    t=[0]*max(0,len(a)-len(b)+1)
    while len(a)>=len(b):
        d=len(a)-len(b)
        value=(a[-1]*pow(b[-1],-1,p))%p if p else Q(a[-1],b[-1])
        t[d]=value
        for k,z in enumerate(b):
            a[k+d]-=z*value
            if p:a[k+d]%=p
        trim(a)
    return t,a
def mult(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,s in enumerate(a):
        for j,t in enumerate(b): c[i+j]+=s*t
    return trim(c)
def interp(V,start=0):
    out=[0]*len(V); z=[1]
    while V:
        for i,c in enumerate(z): out[i]+=c*V[0]
        V=[Q(b-a,len(z)) for a,b in zip(V,V[1:])]
        z=mult(z,[-start,1])
        start+=1
    return trim(out)
def res(f,g):
    if not f or not g: return 0
    m,n=len(f)-1,len(g)-1
    if n==0:return g[0]**m
    if m<n:return (-1)**(m*n)*res(g,f)
    _,r=divide(f,g)
    return (-1)**(m*n)*g[-1]**(m+1-len(r))*res(g,r)

def model(i,x):
    if i in ['51','42']:
        k,l=map(int,i); f=k*x+l
        return f*f*(k+l*x*x),x*x,f**6,x**k
    if i=='33':return 27*x*(x+2),1,729*(x+2)**3,1
    if i=='411':return (4-x)**2*(5*x-2),x,(4-x)**6,x
    if i=='321':
        f=3*x*x+2*x+1
        return f*f*(3*x*x+4*x+5),x*x*(x+1)**2,f**6,x**5*(x+1)**4
    if i=='222':return x,1,x*x,4
    raise ValueError
bad={'51':[[2,1],[1,-1]],'42':[[2,1],[1,2],[1,-1]],
     '33':[[5,2],[-2,1]],'411':[[1,2],[4,5],[-4,1]],
     '321':[[1,2],[2,1],[-1,1],[-5,-7,15,9]],'222':[[-108,1]]}
degree={'51':(4,6),'42':(4,6),'33':(2,3),'411':(3,6),'321':(6,12),'222':(1,2)}

def pair(i,j):
    if i==j=='222':return [1]
    step=int(i==j)
    m,n=degree[j]; r,s=degree[i]
    bound=(m-step)*(s-step)+(n-step)*(r-step)
    M=[model(j,y) for y in range(max(m,n)+1)]
    samples=[]
    for x in range(101,101+bound+2):
        u,v,w,t=model(i,x)
        a=interp([v*p-u*q for p,q,_,_ in M])
        b=interp([t*p-w*q for _,_,p,q in M])
        assert len(a)==m+1 and len(b)==n+1
        if step:
            a,ra=divide(a,[-x,1]); b,rb=divide(b,[-x,1])
            assert not ra and not rb
        samples.append(res(a,b))
    f=interp(samples,101)
    assert f and len(f)<=bound+1
    return f

def collisions():
    for i,expect in zip(bad,[77,62,31,50,92,14]):
        polys=list(zip(*(model(i,j) for j in range(13))))
        exclusions=bad[i]+[interp(list(polys[k])) for k in [1,2,3]]
        exclusions+=[interp([a-46656*b for a,b in zip(*polys[2:])])]
        combined=[1]
        for j in bad:
            f=pair(i,j)
            for b in exclusions:
                if len(b)<=1: continue
                while True:
                    d,r=divide(f,b)
                    if r:break
                    f=d
            combined=mult(combined,f)
        # further remove roots of the denominators or T=0 using linear factors
        for b in [[0,1],[1,1],[1,5],[1,2],[2,1],[-4,1],[1,2,3]]:
            if not all(divide(f,b)[1] for f in exclusions):
                while True:
                    d,r=divide(combined,b)
                    if r:break
                    combined=d
        p=1000000007
        coeff=[(Q(y).numerator * pow(Q(y).denominator,-1,p))%p for y in combined]
        assert coeff[-1]
        a=coeff; b=[i*y%p for i,y in enumerate(a)][1:]
        while b: a,b=b,divide(a,b,p)[1]
        print(i,len(combined)-1,len(a)-1)
        assert len(a)==1 and len(combined)==expect+1

if __name__=='__main__':
    roots_design()
    collisions()
