"""Verify two closed forms and the untwisted rank obstruction from scratch.
Inputs p,c,q,g are the coefficients printed from Trace491.py before def wedge,
entered literally for independence from its later reductions. No external files.
"""
import sympy as S
import numpy as np
from sympy.polys.fields import field
from sympy.polys.rings import ring
K,s=field("s",S.QQ)
R,u=ring("u",K)
Z=s**3*(10-s)**3
T=-2*(s-2)**2*(s**2+16*s-44)
P=(s-10)**3*(s-2)**5
p =[
    [ (s**9 - 48*s**8 + 957*s**7 - 10290*s**6 + 65049*s**5 - 250020*s**4 + 592358*s**3 - 856692*s**2 + 698232*s - 237360)/(54*(s - 10)**2*(s - 5)*(s - 2)*(s - 1)),
     (4*s**7 - 857*s**5 + 7530*s**4 - 27611*s**3 + 50868*s**2 - 46398*s + 16140)/(54*(s - 10)**2*(s - 5)*(s - 2)**3*(s - 1)),
     (s**3 - 12*s**2 + 34*s - 20)/(18*(s - 10)**2*(s - 5)*(s - 2)**3*(s - 1)) ],
    [ (2*s**5 + 8*s**4 - 375*s**3 + 2490*s**2 - 5364*s + 3320)/((s - 10)**2*(s - 5)*(s - 2)*(s - 1)),
     (2*s**3 - 24*s**2 + 89*s - 70)/((s - 10)**2*(s - 5)*(s - 2)**3*(s - 1)) ],
]
c =[
    [ K.zero,
     2*(2*s**8 - 2*s**7 - 733*s**6 + 10105*s**5 - 59230*s**4 + 179980*s**3 - 286104*s**2 + 215040*s - 57600)/((s - 10)**3*(s - 5)**2*(s - 2)**2*(s - 1)**2),
     -2*(2*s**10 - 10*s**9 - 717*s**8 + 13029*s**7 - 102636*s**6 + 458670*s**5 - 1255769*s**4 + 2136589*s**3 - 2184162*s**2 + 1200720*s - 262800)/(27*(s - 10)**3*(s - 5)**2*(s - 2)**4*(s - 1)**2),
     -2*(2*s**6 - 50*s**5 + 475*s**4 - 2119*s**3 + 4518*s**2 - 4080*s + 1200)/(27*(s - 10)**3*(s - 5)**2*(s - 2)**4*(s - 1)**2) ],
    [ K.zero,
     -8*(s**4 + 11*s**3 - 266*s**2 + 1476*s - 2248)/((s - 10)**3*(s - 2)**2),
     -8*(s**2 - 13*s + 46)/((s - 10)**3*(s - 2)**4) ],
]
q =[
    [ (155*s**7 + 1740*s**6 - 17100*s**5 + 95776*s**4 - 558000*s**3 + 1367232*s**2 - 1495872*s + 608256)/(54*(s - 10)**2*(s - 2)**2*(s - 1)*(s**2 - 3*s + 18)),
     -(3*s**8 + 120*s**7 + 419*s**6 + 278*s**5 - 4336*s**4 - 15504*s**3 + 55344*s**2 - 60192*s + 24192)/(54*s**3*(s - 10)**2*(s - 1)*(s**2 - 3*s + 18)),
     (s - 2)**3*(s**3 + 8*s**2 + 36*s - 48)/(18*s**3*(s - 10)**2*(s - 1)*(s**2 - 3*s + 18)) ],
    [ -(15*s**5 + 120*s**4 - 1448*s**3 + 7072*s**2 - 14288*s + 8448)/((s - 10)**2*(s - 1)*(s**2 - 3*s + 18)),
     (s - 2)**3*(11*s**3 - 56*s**2 + 216*s - 168)/(s**3*(s - 10)**2*(s - 1)*(s**2 - 3*s + 18)) ],
]
g =[
    [ K.zero,
     -(3*s**10 + 147*s**9 - 665*s**8 + 15*s**7 - 15120*s**6 + 333332*s**5 - 1751376*s**4 + 5105808*s**3 - 9207936*s**2 + 8588736*s - 3041280)/(s*(s - 10)**3*(s - 2)*(s - 1)**2*(s**2 - 3*s + 18)**2),
     (3*s**13 + 147*s**12 - 584*s**11 - 390*s**10 - 16065*s**9 + 318131*s**8 - 1323750*s**7 + 1909332*s**6 + 4285800*s**5 - 29046672*s**4 + 66483936*s**3 - 79631424*s**2 + 50108544*s - 13063680)/(27*s**4*(s - 10)**3*(s - 2)*(s - 1)**2*(s**2 - 3*s + 18)**2),
     -(s - 2)**2*(3*s**8 + 3*s**7 - 53*s**6 - 893*s**5 + 11140*s**4 - 41256*s**3 + 111408*s**2 - 141264*s + 60480)/(27*s**4*(s - 10)**3*(s - 1)**2*(s**2 - 3*s + 18)**2) ],
    [ K.zero,
     32*(s**4 + 17*s**3 - 152*s**2 + 636*s - 880)/(s*(s - 10)**3*(s - 2)),
     -8*(s - 2)**2*(3*s**2 - 21*s + 70)/(s**4*(s - 10)**3) ],
]

M=S.Matrix([[0,-S.Rational(2,9)],[0,1]])
N=S.Matrix([[0,0],[-1,0]])
def poly(row):
    return sum((u**i*a for i,a in enumerate(row)),R.zero)

def closed(U,V,h,p,c):
    # Check d_nabla((p du+c ds)/sqrt(H))=0 using polynomials over Q(s).
    H=u*(u**2-u*U+V)*h
    Hs=u*(u**2-u*U+V)*h.diff(s)+u*(V.diff(s)-u*U.diff(s))*h
    data=list(map(poly,c))
    for i in range(2):
        part=poly([a.diff(s) for a in p[i]])-data[i].diff(u)
        err=(part*H*2-poly(p[i])*Hs+data[i]*H.diff(u))*u*(u-27)
        for j in range(2):
            err-=data[j]*H*2*((u-27)*K((M-N)[i,j])+u*K(N[i,j]))
        assert not err
closed(T,P,K.one,p,c)
h=-s*(s-2)
closed(Z*T/P,Z**2/P,h,q,g)
print("Both radical-valued forms are closed")
gamma=s**5*(s-10)**3/(s-2)**2
assert gamma**2==h*Z**3/P
F=u**2-u*T+P
# Expansion of (alpha wedge beta) * u^2, coefficient of du wedge ds.
def inverse(row,n):
    return sum((u**(n-i)*(a*Z**i) for i,a in enumerate(row)),R.zero)
wedges=[]
for i in range(2):
    for j in range(2):
        num=(poly(p[i])*inverse(q[j],2)*Z.diff(s)
             + poly(p[i])*inverse(g[j],3)
             + poly(c[i]).exquo(u)*inverse(q[j],2)*Z)
        w,rest=num.div(F*gamma)
        assert not rest and w.degree()<=2
        wedges.append(w)
print("Radical product and four Laurent divisions verified")

# Generic fiber ordinary H^1, in all eight surviving residue coordinates.
a=K(27)
z=Z/27
I=S.eye(2)
t=S.kronecker_product
A=t(M-N,I)-t(I,M)
B=t(N,I)
C=t(I,N)
E=t(I,M-N)
J0=E.row_join(B).col_join(S.zeros(4).row_join(E+A+C))
J1=C.row_join(-B).col_join((-C).row_join(B))
ev=lambda H:set(H.eigenvals())
assert ev(J0)=={S.Rational(1,3),S.Rational(2,3)}
assert ev(J1)=={0} and ev(-J0-J1)=={0,-1}
for H in [A,A+B+C]:
    assert ev(H)=={S.Rational(j,3) for j in [-2,-1,1,2]}
def mv(H,v):
    return [sum((x*K(r) for x,r in zip(v,row)),v[0]*0) for row in H.tolist()]
def vec(f,*cols):
    return [f(*row) for row in zip(*cols)]
# Identity for variation of a single logarithmic form,
# multiplied by u*(u-a)*(u-z)^2*z*(z-a).
for j in range(8):
    e=[K(int(i==j)) for i in range(8)]
    b0,d0=e[:4],e[4:]
    F0=[(u-z)*bi+(u-a)*di for bi,di in zip(b0,d0)]
    tmp=[u*(u-z)*(z-a)*x for x in mv(E,F0)]
    tmp=vec(lambda w,x:w-u*z*(z-a)*x,tmp,mv(C,F0))
    tmp=vec(lambda w,x:w+u*(u-a)*z*(z-a)*x,tmp,d0)
    # Add fiber derivative of d0/(u-z)+d0/z.
    tmp=vec(lambda w,x:w-u*(u-a)*z*(z-a)*x,tmp,d0)
    for G,n in [(A,(u-a)*(u-z)),(B,u*(u-z)),(C,u*(u-a))]:
        tmp=vec(lambda w,x:w+n*u*(z-a)*x,tmp,mv(G,d0))
    v=vec(lambda x,y:x*(z-a)+y*z,mv(J0,e),mv(J1,e))
    assert tmp==[u*(u-z)*((u-z)*bi+(u-a)*di) for bi,di in zip(v[:4],v[4:])]
print('All eight Gauss-Manin columns checked before taking cohomology')
l=mv((S.eye(4)+A+B+C).inv(),[w.get((2,),K.zero) for w in wedges])
n=mv((A-S.eye(4)).inv(),[w.get((0,),K.zero) for w in wedges])
j=mv(A.inv(),vec(lambda x,y,c:x+y/a+c/z,[w.get((1,),K.zero) for w in wedges],mv(B,n),mv(C,n)))
# H=u*(lu+j+n/u), polynomial of degree <=2.
H=[u**2*x+u*y+v for x,y,v in zip(l,j,n)]
res=[]
for J,k in ((B,a),(C,z)):
    res.extend(mv(-J,[k*x+y+v/k for x,y,v in zip(l,j,n)]))
for i in range(4):
    # Clear u^2(u-a)(u-z) and verify global equality as polynomials.
    h0=(u*H[i].diff(u)-H[i]+mv(A,H)[i])*(u-a)*(u-z)
    h0+=u*(u-z)*(mv(B,H)[i]+u*res[i])
    h0+=u*(u-a)*(mv(C,H)[i]+u*res[i+4])
    assert h0==wedges[i]*(u-a)*(u-z)
print("Entire wedge reduction verified as a polynomial identity")
slots=[2,3,5,7]
assert all(not res[i] for i in range(8) if i not in slots)
assert all(not J[i,k] for J in (J0,J1) for i in range(8) if i not in slots for k in slots)

D=s**2*(s-10)**4*(s-5)*(s-2)**3*(s-1)**2*(s**2-3*s+18)
L=s*(s-10)*(s-5)*(s-2)*(s**2-3*s+18)*(Z-729)
def degree(x):
    return x.numer.degree() if x else -1
assert degree(D)==14 and degree(L)==12
rhs=[L*D*x for x in res]
assert all(x.denom.degree()==0 for x in rhs)
assert max(map(degree,rhs))==27
print('RHS degrees after clearing L*D:',list(map(degree,rhs)))

# Exact finite-field nonzero minor check over the base. Work with the
# rational ODE itself, using Y_i(s)=s^i/D(s) before clearing denominators.
mod=1000003
assert S.isprime(mod)
def num_mod(v):
    n,d=S.Rational(v).as_numer_denom()
    return (int(n)*pow(int(d),-1,mod))%mod
def eval_mod(f,r):
    def poly_value(h):
        return sum(num_mod(v)*pow(r,power,mod) for (power,),v in h.items())%mod
    return poly_value(f.numer)*pow(poly_value(f.denom),-1,mod)%mod
def rank(data):
    H=np.array(data,dtype=np.int64)%mod
    n=0
    for col in range(H.shape[1]):
        ix=np.flatnonzero(H[n:,col])
        if not ix.size: continue
        H[[n,n+ix[0]]]=H[[n+ix[0],n]]
        H[n,:]=H[n,:]*pow(int(H[n,col]),-1,mod)%mod
        H[n+1:]=(H[n+1:]-H[n+1:,col,None]*H[n,:])%mod
        n+=1
    return n
for rows in [slots,list(range(8))]:
    dim=len(rows)
    test=[]
    for r in range(11,39):
        assert eval_mod(D*L,r)
        c0=eval_mod(Z.diff(s)/Z,r)
        c1=eval_mod(Z.diff(s)/(Z-729),r)
        m=eval_mod(D.diff(s)/D,r)
        ds=pow(eval_mod(D,r),-1,mod)
        for i in rows:
            line=[]
            for k in range(17):
                y=pow(r,k,mod)*ds%mod
                yd=y*(k*pow(r,-1,mod)-m)%mod
                for j in rows:
                    line.append(((yd if i==j else 0)+y*(c0*num_mod(J0[i,j])+c1*num_mod(J1[i,j])))%mod)
            test.append(line+[eval_mod(res[i],r)])
    pivots=rank(test)
    print('Ordinary rank',dim,'rows',len(test),'augmented columns',len(test[0]),'rank',pivots)
    assert pivots==17*dim+1

# Additional audit on the entire eight-dimensional system. The first three
# compact residues are here obtained from the flat c-connection at fixed u,s.
v0=mv(-B.col_join(C)*A.inv(), [K(1),K.zero,K.zero,K.zero])
assert all(x==0 for x in mv(J1,v0))
h0=[a/(s*(10-s)) for a in v0]
def next_form(v,k):
    return [(-k*x+3*a+3*Z*b/(Z-729))/(10-s)
            for x,a,b in zip(v,mv(J0,v),mv(J1,v))]
h1=next_form(h0,1)
h2=next_form(h1,2)
for h in [h0,h1,h2]:
    assert all((x*D*L).denom.degree()==0 and degree(x*D*L)<=27 for x in h)
samples=[[eval_mod(h[i],r) for h in (h0,h1,h2)] for r in range(11,39) for i in range(8)]
assert rank([a[:-1]+b for a,b in zip(test,samples)])==139
assert rank([a+b for a,b in zip(test,samples)])==139
assert rank([a[:-1]+[(6561*a[-1]-8*(b[0]+84*b[1]+532*b[2]))%mod]
             for a,b in zip(test,samples)])==136
print('All 8 coordinates: 136 primitive columns, with three residues 139, with residues and trace 139 (mod prime).')
