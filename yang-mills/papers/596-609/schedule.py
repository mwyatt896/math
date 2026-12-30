"""Finite checks for DCIV--DCVII. No Wilson dynamics simulated."""
from itertools import product, combinations_with_replacement
from math import sqrt, pi, sin, cos, prod, isclose
import mpmath as mp
mp.mp.dps=90

# Temporal and spatial digit composition including the zeros of sinc.
def factor(n,t):
    return sum(cos((2*j-n+1)*t) for j in range(n))/n
for y in [0,.09,.21,1.,pi/2,pi,-pi,1.5*pi]:
    for n,m in product((1,2,4,8),repeat=2):
        assert abs(factor(m*n,y)-factor(n,y)*factor(m,n*y))<1e-12
        assert abs(factor(n,y)*sin(y)-sin(n*y)/n)<1e-12
print('I1/I2 composition and cancellation at 128 arguments passed')

# y and a in units of pi. Vector enumeration includes an extra outer shell.
indices=list(product(range(-2,3),repeat=3))
def fiber(y,a):
    radii={j:sqrt(sum((s+2*l)**2 for s,l in zip(y,j))) for j in indices}
    active=[j for j in indices if radii[j]+radii[(0,0,0)]<2*a]
    rows=sorted((radii[j]+radii[l],j,l)
                for j,l in combinations_with_replacement(active,2)
                if radii[j]+radii[l]<2*a)
    return len(rows),max([0]+[i+1 for i,(_,j,l) in enumerate(rows) if j==l])
pts=[(.009,.022,.04),(.985,.012,.021)]
pts+=list(product(*[[(i+c)/9 for i in range(9)] for c in (.31,.47,.59)]))
for a in (1,1.05,1.1,1.25,sqrt(2)):
    v=list(zip(*(fiber(y,a) for y in pts)))
    f,c=map(max,v)
    assert f==(1 if a<=1 else 7)
    if 1<a<=1.25:assert c==3
    print('Sampled a/pi %.4f, fixed and moving maxima on %d points:'%(a,len(pts)),f,c)

# Seven rows over a small positive y. Evaluate the actual degree-six polynomial.
def packed(y,a):
    y=[mp.mpf(s)*mp.pi for s in y]
    radii={j:mp.sqrt(sum((s+2*l*mp.pi)**2 for s,l in zip(y,j))) for j in indices}
    origin=(0,0,0)
    active=[j for j in indices if radii[j]+radii[origin]<2*a*mp.pi]
    rows=[]
    for j,l in combinations_with_replacement(active,2):
        tot=radii[j]+radii[l]
        if tot>=2*a*mp.pi:continue
        z=mp.exp(-tot)
        d=0 if j!=l else tot/(1-z)*mp.fprod((s+2*m*mp.pi)/mp.sin(s) for s,m in zip(y,j))
        rows.append((z,d))
    return sorted(rows,reverse=True)
def interp(rows,lag):
    V=mp.matrix([[z**j for j in lag] for z,d in rows])
    rhs=mp.matrix([d for z,d in rows])
    c=mp.lu_solve(V,rhs)
    assert mp.norm(V*c-rhs)<mp.mpf('1e-50')
    return mp.norm(c,1)
nodes=packed(pts[0],1.1)
assert len(nodes)==7 and all(d==0 for z,d in nodes[1:])
cost=interp(nodes,range(7))
assert abs(mp.det(mp.matrix([[z**j for j in range(6)]+[d] for z,d in nodes])))>0
print('Seven-node check, coefficient norm at one spatial point',mp.nstr(cost,6))
nodes2=packed(pts[1],1.1)
assert len(nodes2)==3 and nodes2[0][1]>0 and nodes2[1][1]==0 and nodes2[2][1]<0
assert interp(nodes2,[4,5,6])>interp(nodes2,[0,1,2])
assert max((z/nodes[0][0])**5 for z,_ in nodes[1:])<mp.mpf('1e-12')
print('Delayed three-time interpolation at the double diagonal and late-time suppression passed')

# Verify the continuum cap scale and T9/T10 at finite choices.
# Radii below still in units of pi. Approach the open body-diagonal boundary.
axes=[j for j in indices if sum(i*i for i in j)==1]
checks=0
for a in (1.01,1.05,1.10,1.2,1.25):
    rs=(a*a-1)/(a-1/sqrt(3))
    delta=2*(1-a/sqrt(3))/(a-1/sqrt(3))
    assert isclose(rs+sqrt(rs**2+4-4*rs/sqrt(3)),2*a)
    for y in pts+[(rs*(1-1e-7)/sqrt(3),)*3]:
        r=sqrt(sum(i*i for i in y))
        rho=sorted(sqrt(sum((s+2*l)**2 for s,l in zip(y,j))) for j in axes)
        if r+rho[2]<2*a:
            assert rho[2]-r>=delta-1.e-12
            checks+=1
    assert abs(rho[2]-r-delta)<1.e-6
    print('a/pi %.2f, predicted late-window error exponent %.8f'%(a,delta*pi))
print('T10 lower inequalities on',checks,'active fibers')
for h in (.1,.025,.005):
    # Integrate (over one cap) weight proportional to |y|^2 with probability normalization.
    cap=mp.quad(lambda t: 5*(mp.pi**4-t**4)/(8*mp.pi**5),[mp.pi-h,mp.pi])
    assert .9<cap/(h*h*5/(4*mp.pi**2))<1.01
print('Weighted cap mass has the predicted quadratic scale')

# DCVIII, both diagonal nodes collide with the mixed one at the seam.
def seam(t,N):
    vals=[]
    for s in [1,-1]:
        y=s*mp.pi+t
        r=mp.sqrt(y*y+mp.mpf('.27')**2+mp.mpf('.18')**2)
        z=mp.exp(-2*r)
        L=(1-z)/(2*r)*mp.sinc(y)*mp.sinc(mp.mpf('.27'))*mp.sinc(mp.mpf('.18'))
        vals.append((z,1/L))
    zc=mp.sqrt(vals[0][0]*vals[1][0])
    nodes=[vals[0],(zc,0),vals[1]]
    coeff=mp.lu_solve(mp.matrix([[z**m for m in range(N,N+3)] for z,d in nodes]),
                      mp.matrix([d for z,d in nodes]))
    return max(abs(v) for v in coeff)*t*t
for N in (0,3,7):
    lo=seam(mp.mpf('1e-9'),N)
    hi=seam(mp.mpf('1e-13'),N)
    assert abs(lo/hi-1)<mp.mpf('1e-12') and hi>0
print("Three-node collision, t^2 times interpolation size converges in the sampled cases")
