"""Independent reconstruction from the two pencils and the elliptic cubic.

Use Python 3 and SymPy, with assertions enabled. No inputs or network calls.
"""
import sympy as sp
from sympy.polys.fields import field
from sympy.polys.rings import ring

assert __debug__
K, s = field('s', sp.QQ)
P, U = ring('U', K)
Z = (s*(10-s))**3
T = -2*(s-2)**2*(s**2+16*s-44)
D = (s-10)**3*(s-2)**5         # P in the draft
F = U**2-T*U+D
gamma = s**5*(s-10)**3/(s-2)**2
def ds(f):
    return K(f).diff(s)

def ds_poly(p):
    return sum((ds(x)*U**i for (i,), x in p.items()), P.zero)

def cubic():
    x, l = sp.symbols("x l")
    w = l+x/27
    B = 4*l**3+w**2
    # coefficients of e, e_x, d(1/y), d(l/y), in units dl/y^3
    columns = [B, -w/27, -B.diff(l)/2, B-l*B.diff(l)/2]
    det = sp.Matrix(4,4,lambda i,j: columns[j].expand().coeff(l,i)).det()
    assert sp.factor(det)==4*x**2/6561
    # x(1-x)e_xx + (1-2x)e_x - 2e/9 = d(Q/y^3)
    q = -x*(2*x-9)*l/6561+(4*x+9)*l**2/243+16*l**3/27+16*l**4/9
    n = x*(1-x)*(3*w**2-B)/729-(1-2*x)*w*B/27-2*B**2/9
    assert sp.expand(n-q.diff(l)*B+3*q*B.diff(l)/2)==0
    # column convention with h=(1-x)e_x
    k = sp.Matrix([[0,sp.Rational(2,9)/x],[1/(1-x),-1/x]])
    print("Cubic determinant",sp.factor(det),"and Picard-Fuchs primitive verified")
    k = (k.subs(x,27/l)*(-27/l**2)).applyfunc(sp.apart)
    M = sp.Matrix([[0,-sp.Rational(2,9)],[0,1]])
    N = sp.Matrix([[0,0],[-1,0]])
    assert (k-(M-N)/l-N/(l-27)).applyfunc(sp.cancel).is_zero_matrix
    return k,l

def pairing(t,d):
    """Recover the orthogonality row from the local primitive at infinity."""
    a,b = sp.symbols("t d")
    I = sp.eye(2)
    M = sp.Matrix([[0,-sp.Rational(2,9)],[0,1]])
    N = sp.Matrix([[0,0],[-1,0]])
    # Coefficients of the twisted connection at U^(-1), U^(-2), U^(-3)
    K1 = M-3*I/2
    K2 = 27*N-a*I/2
    K3 = 27**2*N-(a**2-2*b)*I/2
    rhs = sp.Matrix([1,0])
    h = {1:(I+K1).inv()*rhs}
    h[0] = -K1.inv()*K2*h[1]
    h[-1] = -(K1-I).inv()*(K2*h[0]+K3*h[1])
    # coefficient of U^-1 in U^j times the vector h/F
    expansion = {0:1,1:a,2:a**2-b}
    def coeff(j,i):
        return sum(y[i]*expansion.get(k+j-1,0) for k,y in h.items())
    raw = [coeff(j,1) for j in range(3)]+[-coeff(j,0) for j in range(2)]
    r = [K.from_expr(x.expand().subs({a:t.as_expr(), b:d.as_expr()})) for x in raw]
    assert r==[K(0),K(108),60*t+1260,K(2),4*t/3+16]
    return r

def two_polys(v):
    return v[0]+v[1]*U+v[2]*U**2, v[3]+v[4]*U

def solve_pair(A, B, b):
    av,bv,cv = ([K(g.get((i,),0)) for i in (0,1)] for g in (A,B,b))
    w = av[0]*bv[1]-av[1]*bv[0]
    assert w
    return (cv[0]*bv[1]-cv[1]*bv[0])/w,(av[0]*cv[1]-av[1]*cv[0])/w

def divide(p,q):
    b,r = divmod(p,q)
    assert not r
    return b

def apply_K(c):
    # here c is divisible by the appropriate denominators
    return -2*divide(c[1],U)/9, divide(c[1]+c[0],U)-divide(c[0],U-27)

def lift(v,t,d,h):
    f = U**2-t*U+d
    df = f.diff(U)
    fs = ds_poly(f)
    p = two_polys(v)
    c = []
    for y,m in zip(p,(U*(U-27),U)):
        A,B = [(df*m*g)%f for g in (1,U)]
        alpha,beta = solve_pair(A,B,(y*fs)%f)
        c.append(m*(alpha+beta*U))
    rhs = [b.diff(U)-divide(b,U)/2+k+y*(ds(h)/(2*h))+divide(fs*y-df*b,f)/2
           for y,b,k in zip(p,c,apply_K(c))]
    coeffs = [K(y.get((j,),0)) for y,n in zip(rhs,(3,2)) for j in range(n)]
    assert tuple(rhs)==two_polys(coeffs)
    return coeffs,tuple(c)

def normalize(logd, scale):
    # Recover a rational solution of m'/m=logd by integral residues.
    den = sp.Poly(logd.denom.as_expr())
    _, fac = den.factor_list()
    m = K(scale)
    for g,mult in fac:
        assert mult == 1
        gm = g.monic()
        factor = K.from_expr(gm.as_expr())
        numer = sp.Poly(logd.numer.as_expr(),*den.gens).rem(gm)
        denom = den.exquo(g).mul(g.diff()).rem(gm)
        n = numer.LC()/denom.LC()
        assert n.is_Integer and numer==denom.mul_ground(n)
        m *= factor**int(n)
    assert ds(m) == m*logd
    return m

def pencil(t,d,h,scale):
    cols = [lift([K(int(i==j)) for i in range(5)],t,d,h)[0] for j in range(5)]
    def act(row):
        return [ds(x)+sum(a*b for a,b in zip(row,col)) for x,col in zip(row,cols)]
    r = pairing(t,d)
    # Generate differentiated constraints with intermediate row operations.
    rows = {}
    while any(r):
        j = next(i for i,x in enumerate(r) if x)
        assert j not in rows
        rows[j] = [x/r[j] for x in r]
        r = act(rows[j])
        for j,basis in rows.items():
            if r[j]:
                r = [x-r[j]*y for x,y in zip(r,basis)]
    print("Differential constraint pivots",list(rows),flush=True)
    assert set(rows)==set(range(4))
    v = [K.zero]*4+[K.one]
    for j,basis in reversed(list(rows.items())):
        v[j] = -sum(x*y for x,y in zip(basis,v))
    logd = sum(c[4]*x for c,x in zip(cols,v))
    m = normalize(logd,scale)
    print("Last component",sp.factor(m.as_expr()),flush=True)
    v = [x*m for x in v]
    dv,c = lift(v,t,d,h)
    assert all(ds(x)==y for x,y in zip(v,dv))
    p = two_polys(v)
    # second closedness check, cross-multiplied without reducing mod f
    f = U**2-t*U+d
    for y,b,k in zip(p,c,apply_K(c)):
        residual = ((2*h*ds_poly(y)-ds(h)*y)*U*f-h*U*y*ds_poly(f)
                    -2*h*U*f*(b.diff(U)+k)+h*(U*f).diff(U)*b)
        assert not residual
    return p,c


def reciprocal(f,n,Z):
    assert all(i<=n for (i,) in f)
    return sum((x*Z**i*U**(n-i) for (i,),x in f.items()),P.zero)

def wedge(p,c,q,g,Z=Z,gamma=gamma,h=-s*(s-2)):
    f2 = U**2-(Z*T/D)*U+Z**2/D
    assert reciprocal(f2,2,Z)==(Z**2/D)*F
    assert gamma**2==h*Z**3/D
    # coefficient of u^2 times the numerator, by the Jacobian of v=Z/u
    data = []
    for y,b in zip(p,c):
        for r,k in zip(q,g):
            num = ds(Z)*y*reciprocal(r,2,Z)+y*reciprocal(k,3,Z)+Z*divide(b,U)*reciprocal(r,2,Z)
            result = divide(num,F)
            assert result.degree()<=2
            data.append([K(result.get((j,),0))/gamma for j in range(3)])
    print('Wedge Laurent powers', [j-2 for j in range(3) if any(v[j] for v in data)])
    return [v[j] for j in range(3) for v in data]

def triples():
    S,p,q=sp.symbols("S p q")
    t = 1-p-q
    jac = sp.Matrix([S*p,S*q,S*t]).jacobian([S,p,q])
    U1 = 1/(p*q*t)
    ell = -1/(U1*p)
    y = (2*q+p-1)/(U1*p)
    assert sp.cancel(y**2-4*ell**3-(ell+1/U1)**2)==0
    e = 1/(p*(2*q+p-1))
    assert sp.cancel((ell.diff(p)-ell.diff(q)*U1.diff(p)/U1.diff(q))/y-e)==0
    assert sp.cancel(jac.det()/(S**3*p*q*t)-U1.diff(q)*e/(S*U1))==0
    # independent logarithmic coordinates x0,...,x4 and w0,...,w4
    assert (6*sp.eye(5)-sp.ones(5)).det()==6**4
    s1,b,mu,nu=sp.symbols("s b mu nu") # log u, log v
    jac = sp.Matrix([3*sp.log(s1*b)-mu-nu,s1+b,s1,mu]).jacobian([s1,b,mu,nu])
    assert abs(jac.det())==1
    print('Triple, isogeny, product and sum Jacobians verified')

def ordinary(k,u,Z=Z,first=s,last=10-s):
    """A single undetermined-coefficient solve over Q(z) for 23 inputs."""
    z = sp.Symbol('z')
    v = 27*z/u
    I = sp.eye(4)
    ku = sp.kronecker_product(k,sp.eye(2))
    kv = sp.kronecker_product(sp.eye(2),k.subs(u,v))
    du = (ku+v.diff(u)*kv).applyfunc(sp.cancel)
    dz = (v.diff(z)*kv).applyfunc(sp.cancel)
    def residue(m,var,root):
        return m.applyfunc(lambda x: sp.cancel((var-root)*x).subs(var,root))
    A,B,C = [residue(du,u,x) for x in (0,27,z)]
    E = residue(dz,z,0)
    assert (du-A/u-B/(u-27)-C/(u-z)).applyfunc(sp.cancel).is_zero_matrix
    assert (dz-E/z+C/(u-z)).applyfunc(sp.cancel).is_zero_matrix
    assert B**2==C**2==sp.zeros(4)
    for mat in (A,A+B+C):
        print('Relative spectrum',mat.eigenvals())
        assert all(not x.is_Integer for x in mat.eigenvals())

    Y = sp.Matrix.hstack(*(I*g for g in [u,1,1/u,1/(u-z)]))
    r = sp.Matrix.hstack(I/(u-27),I/(u-z))
    lhs = sp.Matrix.hstack(Y.diff(u)+du*Y,r)
    W = sp.Matrix.hstack(I/u**2,I/u,I)
    # e_j before relative reduction, with the scalar s*(c-s)^(j+1) removed
    raw = [I[:,0]/u]
    for j in (1,2):
        prev = raw[-1]
        raw.append((3*z*(prev.diff(z)+dz*prev)-j*prev).applyfunc(sp.cancel))
    rhs = sp.Matrix.hstack(W,r.diff(z)+dz*r,*raw)
    common = u**2*(u-27)*(u-z)**2*z
    def coefs(g):
        def vector(x):
            p = sp.Poly(sp.cancel(common*x),u)
            assert p.degree()<=5
            return [p.nth(i) for i in range(6)]
        return sp.Matrix.hstack(*(sp.Matrix([t for x in col for t in vector(x)])
                                  for col in g.T.tolist()))
    # Flatten polynomial coefficients for each column.
    A1,B1 = coefs(lhs),coefs(rhs)
    assert A1.shape==(24,24) and B1.shape==(24,23)
    dm = sp.polys.matrices.DomainMatrix.from_Matrix
    left,right = dm(A1).unify(dm(B1))
    sol,det = left.solve_den(right)
    assert det and left*sol == right*det
    rr = (sol.to_Matrix()[16:,:]/left.domain.to_sympy(det)).applyfunc(sp.cancel)
    J = rr[:,12:20]
    J0,J1 = residue(J,z,0),residue(J,z,27)
    assert (J-J0/z-J1/(z-27)).applyfunc(sp.cancel).is_zero_matrix
    assert J0==sp.Matrix.vstack(E.row_join(B),sp.zeros(4).row_join(E+A+C))
    assert J1==sp.Matrix.vstack(C.row_join(-B),(-C).row_join(B))
    b0 = rr[:,20]
    assert J1*b0==sp.zeros(8,1)
    for j in (1,2):
        expected = (3*z*J-j*sp.eye(8))*rr[:,19+j]
        assert (expected-rr[:,20+j]).applyfunc(sp.cancel).is_zero_matrix
    print('Coefficient solve',A1.shape,B1.shape,'unscaled H_0',list(b0),flush=True)
    def spec(x):
        return K.from_expr(x.subs(z,Z.as_expr()/27))
    Wmap = [[spec(x) for x in row] for row in rr[:,:12].tolist()]
    H = [[spec(x)/(first*last**(j+1)) for x in rr[:,20+j]] for j in range(3)]
    return J0,J1,Wmap,H

def bounds(J0,J1,targets,Z=Z):
    # Compute minimal common polynomial and separate off its squarefree radical.
    zero = Z.numer.quo(Z.numer.gcd(Z.numer.diff(0))).monic()
    assert Z.numer.monic()==zero**3 and zero.degree()==2
    common = (Z*(Z-729)).numer
    common = common.quo(common.gcd(common.diff(0)))
    for vec in targets:
        for x in vec:
            common = common.lcm(x.denom)
    common = common.monic()
    D0 = common.gcd(common.diff(0)).monic()
    L = common.quo(D0)
    print('Finite spectra', (3*J0).eigenvals(), J1.eigenvals())
    print('Eigenvalues at infinity',(-6*(J0+J1)).eigenvals())
    assert (Z-729).numer.gcd(ds(Z).numer).degree()==0
    for x in (3*J0).eigenvals():
        if x.is_Integer and x>0:
            D0 = D0.lcm(zero**int(x)).monic()
    print('L =',sp.factor(L.as_expr()),'D0 =',sp.factor(D0.as_expr()))
    assert all(not (x.is_Integer and x>0) for x in J1.eigenvals())
    maxpole = max(x.numer.degree()-x.denom.degree() for vec in targets for x in vec if x)
    growth = max([maxpole+1]+[int(x) for x in (-6*(J0+J1)).eigenvals() if x.is_Integer])
    print('Growth bounds, target and primitive',maxpole,growth)
    return K(D0), K(L), D0.degree()+growth

def coefficients(g,length):
    assert g.denom.degree()==0 and g.numer.degree()<length
    return [sp.QQ.to_sympy(g.numer.get((i,),sp.QQ.zero)/g.denom[(0,)])
            for i in range(length)]

def system(J0,J1,targets,D0,L,n,Z=Z):
    size = L.numer.degree()+n
    op = [[K(J0[i,j])*ds(Z)/Z+K(J1[i,j])*ds(Z)/(Z-729)
           for j in range(8)] for i in range(8)]
    drift = [[L*(x-(ds(D0)/D0 if i==j else 0)) for j,x in enumerate(row)]
             for i,row in enumerate(op)]
    cols = []
    for j in range(8):
        for k1 in range(n+1):
            b = s**k1
            cols.append([t for i in range(8) for t in coefficients(
                b*drift[i][j]+(L*ds(b) if i==j else 0),size)])
    for vec in targets:
        cols.append([t for x in vec for t in coefficients(L*D0*x,size)])
    return sp.Matrix(cols).T, op

def exact(matrix,op,H,R,D0,n):
    # Against all eight components, simultaneously solve for the primitive
    # and the three ambient coefficients.
    dm = sp.polys.matrices.DomainMatrix.from_Matrix
    lhs,rhs = dm(matrix[:,:-1]).unify(dm(matrix[:,-1:]))
    print('Exact solve over',lhs.domain,'dimensions',lhs.shape,flush=True)
    sol,den = lhs.solve_den(rhs)
    assert den and lhs*sol==rhs*den
    vec = list(sol.to_Matrix()/lhs.domain.to_sympy(den))
    parts = vec[-3:]
    print('Ambient coefficients',parts,'ratios',[x/parts[0] for x in parts])
    Y = [sum(K(vec[i*(n+1)+j])*s**j for j in range(n+1))/D0 for i in range(8)]
    for i in range(8):
        assert ds(Y[i])+sum(x*y for x,y in zip(op[i],Y))==R[i]-sum(K(h)*w[i] for h,w in zip(parts,H))
        if Y[i]:
            print('Y',i,sp.factor(Y[i].as_expr()))
    return parts

def mod(x,p):
    a,b = map(int,x.as_numer_denom())
    return a*pow(b,-1,p)%p

def certify(m,p,parts=None):
    # Pick independent rows by elimination on the transpose of the desired
    # minor. Keep the echelon basis for 3 sparse solves against the inputs.
    assert sp.isprime(p)
    rows = [[mod(x,p) for x in row] for row in m.tolist()]
    n = m.cols-int(parts is not None)
    eq = [list(col) for col in zip(*rows)][:n]
    if parts is not None:
        for i,row in enumerate(eq):
            row.extend([int(i==j) for j in range(n-3,n)])
    piv = []
    det = 1
    for j in range(m.rows):
        i = len(piv)
        if i==n:
            break
        k = next((k for k in range(i,n) if eq[k][j]),None)
        if k is None:
            continue
        eq[k],eq[i] = eq[i],eq[k]
        det = det*eq[i][j]*(-1 if i!=k else 1)%p
        inv = pow(eq[i][j],-1,p)
        base = [x*inv%p for x in eq[i][j:]]
        eq[i][j:] = base
        piv.append(j)
        for row in eq[i+1:]:
            t = row[j]
            if t:
                row[j:] = [(x-t*y)%p for x,y in zip(row[j:],base)]
    print('mod',p,'rank',len(piv),'of',n,'minor determinant',det,flush=True)
    if len(piv)!=n:
        return False
    assert det
    if parts is not None:
        for i in reversed(range(n)):
            for prior in eq[:i]:
                a = prior[piv[i]]
                if a:
                    for j in range(-3,0):
                        prior[j] = (prior[j]-a*eq[i][j])%p
        for k in range(3):
            dual = [0]*m.rows
            for i,j in enumerate(piv):
                dual[j] = eq[i][-3+k]
            pair = [sum(x*y for x,y in zip(col,dual))%p for col in zip(*rows)]
            assert pair==[int(i==n-3+k) for i in range(n)]+[mod(parts[k],p)]
            print('Dual',k,'on H0,H1,H2,R', pair[-4:])
            if p<=36:
                print(''.join('0123456789abcdefghijklmnopqrstuvwxyz'[x] for x in dual))
        print('Indices of rows for minor',piv)
    return True

def main():
    k,u = cubic()
    triples()
    p,c = pencil(T,D,K.one,2)
    q,g = pencil(Z*T/D,Z**2/D,-s*(s-2),11)
    w = wedge(p,c,q,g)
    J0,J1,Wmap,H = ordinary(k,u)
    R = [sum(x*y for x,y in zip(row,w)) for row in Wmap]
    print('Support R',[j for j,x in enumerate(R) if x])
    targets=[*H,R]
    D0,L,n=bounds(J0,J1,targets)
    mat,op=system(J0,J1,targets,D0,L,n)
    parts=exact(mat,op,H,R,D0,n)
    assert parts == [sp.Rational(8,6561)*x for x in (1,84,532)]
    assert certify(mat,31,parts)
    print("All primitive columns and R")
    assert certify(mat[:,:-4].row_join(mat[:,-1:]),101)
    D1 = D0*(s-11)*(Z-729)
    extended,_ = system(J0,J1,H,D1,L*(s-11),D1.numer.degree()+4)
    print("Enlarged space",extended.shape)
    assert certify(extended,101)
    bad = [*H,[x*Z/D for x in R]]
    badmat,_=system(J0,J1,bad,*bounds(J0,J1,bad))
    print("Discarded normalization",badmat.shape)
    assert certify(badmat,101)

if __name__=='__main__':
    main()
