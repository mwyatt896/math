"""Necessary condition for simultaneous first-order deformation of two elliptic maps."""
import sympy as S
assert __debug__
r,a,k,l,m,p,c,U=S.symbols('r a k l m p c U')
R=k*r**2+l*r+m
def obstruction(g,F,q,x,vals):
    # f varies with the parameters, while the elliptic target and U=x stay fixed.
    params=list(vals)
    F=F.subs(U,x)
    f=S.expand(F.subs(vals))
    assert S.degree(f,r)==2*g+2 and S.gcd(f,f.diff(r),r)==1
    def col(e):
        b=S.Poly(e,r)
        assert b.degree()<=3*g+1
        return S.Matrix([b.nth(i) for i in range(3*g+2)])
    A=S.Matrix.hstack(*[col(2*f*r**j) for j in range(g)],
         *[col(f.diff(r)*r**j-2*f*S.diff(r**j,r)) for j in range(g+2)])
    B=S.Matrix.hstack(*[col(q*F.diff(j).subs(vals)) for j in params])
    assert A.rank()==2*g+2
    N=S.Matrix.hstack(*A.T.nullspace()).T
    assert N.rows==g and N*A==S.zeros(g,2*g+2)
    return N*B
for j in [0,1]:
    vals={k:-2,l:-32,m:88,p:1,c:10}
    if j==0: vals[a]=2
    d=a if j==0 else S.Integer(2)
    u=U**2-(r-d)**2*R*U+p*(r-c)**3*(r-d)**5
    v=(r*((r-d)**5*U**2+r**3*(r-d)**2*R*U/p+r**6*(r-c)**3/p)
       if j==0 else U**2-R*U/p+(r-d)*(r-c)**3/p)
    rv=r**2*(r-5) if j==0 else S.Integer(1)
    Pu=[];Pv=[]
    for x in [[2],[2,3]][j]:
        Pu.append(obstruction(3,u,r-2,x,vals))
        Pv.append(obstruction(4 if j==0 else 1,v,rv,x,vals))
        M=S.Matrix.vstack(*(Pu+Pv))
        print(j,x,S.Matrix.vstack(*Pu).rank(),S.Matrix.vstack(*Pv).rank(),M.rank())
    assert M.rank()==len(vals)
    rows=list(M.T.rref()[1])
    D=M[rows,:].det()
    assert D!=0
    print('pivots',rows,'nonzero determinant',S.factor(D))
    print('one-sided kernel after these samples',S.Matrix.vstack(*Pu).nullspace())
