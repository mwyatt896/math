"""H461–H467 collision proof. First part from H458 Odd451.py. SymPy, assertions enabled."""
import sympy as S
assert __debug__
x,a,b,z,w,h,t=S.symbols('x a b z w h t')
F=S.factor
A=x*(1-x)
g=(1/x+1/(x-a)+1/(x-b))/2

def R(Q):
    return S.cancel(A*Q.diff(x,2)+(A.diff(x)-2*g*A)*Q.diff(x)
              +(A*(g**2-g.diff(x))-A.diff(x)*g-S.Rational(2,9))*Q)
# Basis columns correspond to 1, Ba, Ba^2, Bb, Bb^2.
Ba=1/(x-a)
Bb=1/(x-b)
Y=S.Matrix([1,Ba,Ba**2,Bb,Bb**2])
W=R(x*Ba)
# Extract W's affine and Laurent coefficients by a polynomial equality.
all_terms=list(Y)+[Ba**3]
unknowns=S.symbols('c0:6')
diff=S.cancel(W-sum(c*v for c,v in zip(unknowns,all_terms)))
sol,=S.linsolve(S.Poly(diff.as_numer_denom()[0],x).all_coeffs(), unknowns)
assert F(sol[-1])==F(-15*a**2*(a-1)/4)
Da=S.Matrix([F(-c/sol[-1]) for c in sol[:-1]])
assert S.cancel(W-sol[-1]*(Ba**3-Y.dot(Da)))==0
Db=Da.xreplace({a:b,b:a})[[0,3,4,1,2],:]
assert S.cancel(R(x*Bb)+15*b**2*(b-1)*(Bb**3-Y.dot(Db))/4)==0
B=S.eye(5)
U=(B[:,1]-B[:,3])/(a-b)
Ua=(B[:,2]-U)/(a-b)
Ub=(U-B[:,4])/(a-b)
K=S.Matrix.hstack(B[:,1]/2,3*B[:,2]/2,5*Da/2,U/2,Ub/2)
L=S.Matrix.hstack(B[:,3]/2,U/2,Ua/2,3*B[:,4]/2,5*Db/2)
assert (K.diff(b)-L.diff(a)+L*K-K*L).applyfunc(S.cancel)==S.zeros(5)
print("Laurent reductions and connection flatness verified")
# If b=b(a), z=b', w=b'', h=b'''.
def derivative(V):
    return (K+z*L)*V+V.diff(a)+V.diff(b)*z+V.diff(z)*w+V.diff(w)*h
v0=B[:,0]
v1=derivative(v0)
v2=derivative(v1)
v3=derivative(v2)
assert v1[1]==S.Rational(1,2) and v2[2]==S.Rational(3,4)
k=F(v3[4]-v3[2]*z**2)
assert F(k.diff(w))==9*z/4
ell=S.symbols('ell')
m=F(v3[3]-z*v3[1]-v3[2]/v2[2]*(v2[3]-z*v2[1]))
print('k,m',len(str(k)),len(str(m)),flush=True)
def projection(v):return v[3]-z*v[1]-v[2]/v2[2]*(v2[3]-z*v2[1]),v[4]-z**2*v[2]
C=K+z*L
a3,b3=projection(C[:,3])
a4,b4=projection(C[:,4])
diff=lambda expr: expr.diff(a)+z*expr.diff(b)+w*expr.diff(z)+h*expr.diff(w)+ell*expr.diff(h)
det=F(m**2*b3+m*k*(b4-a3)-k**2*a4+m*diff(k)-k*diff(m))
print('size',len(str(det)),det.as_numer_denom()[1],flush=True)
num,den=det.as_numer_denom()
assert F(den-3456*a**4*b**4*(a-1)**2*(a-b)**4*(b-1)**2)==0
from Transfer501 import Da as direct
assert all(F(p-q)==0 for p,q in zip(Da,direct(a,b)))
print("Connection columns agree with the Taylor computation")
e,X,W,H,L,p,v=S.symbols('e X W H L p v')
r=S.Poly(S.expand(num.subs({b:a+e,z:1+e*X,w:e*W,h:e*H,ell:e*L})),e,X,W,H,L)
# Leading coefficients of the numerator divided by e^6.
def face(base,target):
 leading=0
 for (i,x1,x2,x3,x4),coef in r.terms():
    assert i>=6
    q=S.Poly(coef,a)
    if base=='ordinary': deg=0; C=coef
    elif base=='infty': (deg,),C=q.terms()[0]
    else: (deg,),C=q.shift(base).terms()[-1]
    weight=deg+i-6-x1-2*x2-3*x3-4*x4
    if base=='infty': assert weight<=target
    else: assert weight>=target
    if weight==target and i==6:
        leading+=C*X**x1*W**x2*H**x3*L**x4
 sub={key:S.ff(p,j) for j,key in enumerate([X,W,H,L],1)}
 value=F(leading.subs(sub))
 lin=F(sum(leading.diff(key).subs(sub)*(S.ff(p+v,j)-sub[key])
     for j,key in enumerate([X,W,H,L],1))) if base in (0,1) else 0
 print("Face",base,value,"variation",lin)
 return value,lin
assert face('infty',6)[0]==4*(p-1)**2
assert face('ordinary',-6)[0]==-2592*a**8*(a-1)**4*p**2
P,V,B=S.symbols('P V B')
def jet_table(point):
    table={}
    for (i,j,k,l,m,n),cf in S.Poly(num.subs(b,b+point),a,b,z,w,h,ell).terms():
        key=(i-k-2*l-3*m-4*n,j+k+l+m+n)
        table[key]=table.get(key,0)+cf*z**k*w**l*h**m*ell**n
    return table
jets=(z,w,h,ell)
sub={key:S.ff(P,j) for j,key in enumerate(jets,1)}
def face(t,eps,expected):
    mins={k for k in t if not any((k[0]-l[0])*eps>=0 and k[1]>=l[1] and k!=l for l in t)}
    assert mins==set(expected)
    for k,formula in expected.items():assert F(t[k].subs(sub)-formula)==0
u=jet_table(B)
face(u,1,{(-3,3):5184*B**8*P**7*(B-1)**2,(-2,1):-648*B**9*P**3*(B-1)**3*(P-1),(0,0):-243*B**8*(B-1)**4})
face(u,-1,{(3,3):32*B**4*P**3*(B-1)**2*(3*P+1)**2*(3*P+2)*(6*P+1),
 (2,1):-72*B**6*P*(B-1)**3*(P+1)*(3*P+1)*(3*P+2),(0,0):-243*B**8*(B-1)**4})
u=jet_table(1)
face(u,1,{(-3,5):324*P**7,(-2,4):-81*P**3*(P-2)})
face(u,-1,{(3,5):4*P**3*(3*P+1)*(3*P+2)**2*(3*P+4),(2,4):-9*P*(P+2)*(3*P+2)*(3*P+4)})
print('Lone endpoint, ordinary and nodal companion jets checked')

X=S.symbols("X")
f=(X-1)**2*(X+1)**3*(3-X)**3
g=f.subs(X,-X)
assert f.expand().series(X,0,4).removeO()==27-72*X**2+8*X**3
r=lambda x:x.diff(X)/(2*X)
d=r(g)/(3*g)
assert d.subs(X,3)==S.Rational(5,36)
assert ((r(d)+d*d)/2).subs(X,3)==S.Rational(7,5184)
print("Local conditions at 0 and 3 checked")
