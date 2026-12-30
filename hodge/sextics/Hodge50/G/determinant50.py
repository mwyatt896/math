"""Check the Bezout determinant, generate the Lean polynomial certificate."""
from pathlib import Path
import itertools as it,runpy,sys
here = Path(__file__).resolve().parent
old = runpy.run_path(str(here / 'square49.py'))
source = (here / 'Square49.lean').read_text()
assert __debug__
def inc(p,k,v):
    if not v:return
    p[k]=p.get(k,0)+v
    if not p[k]:del p[k]
def term(c,k=(0,0,0)):return {k:c}
def mul(p,q,factor=1):
    r={}
    for k,x in p.items():
        for l,y in q.items():inc(r,tuple(a+b for a,b in zip(k,l)),x*y*factor)
    return r
def add(p,q):
    for k,v in q.items(): inc(p,k,v)
def expr(p,names='abc'):
    return ' + '.join('('+str(c)+')'+''.join('*'+n+('^'+str(w) if w>1 else '')for n,w in zip(names,k)if w) for k,c in sorted(p.items())) or '0'
P=[term(-1),term(8),term(1,(0,0,1)),term(-1,(0,1,0)),term(-1,(1,0,0)),term(8),term(1)]
B=[[{} for j in range(6)]for i in range(6)]
for m in range(1,7):
    for n in range(m):
        k=mul(P[m],P[n+1],n+1)
        if m<6:add(k,mul(P[n],P[m+1],-m-1))
        for i in range(m-n):add(B[m-1-i][n+i],k)
assert all(B[i][j]==B[j][i]for i in range(6)for j in range(6))
M={():term(1)}
for v in range(1,7):
    for J in it.combinations(range(6),v):
        p={}
        for i,j in enumerate(J):add(p,mul(B[6-v][j],M[J[:i]+J[i+1:]],(-1)**i))
        M[J]=p
disc=M[tuple(range(6))]
assert disc=={k:-n for k,n in old['symdisc'](8).items() if n}
def power(n):
    if n==0:return {(0,0):2}
    if n==1:return {(1,0):1}
    r={(k+1,l):c for (k,l),c in power(n-1).items()}
    for (k,l),c in power(n-2).items():inc(r,(k,l+1),-c)
    return r
sym={}
for (i,j,k),c in disc.items():
    if i<k:continue
    if i==k:inc(sym,(0,j,i),c)
    else:
        for (p,q),v in power(i-k).items():inc(sym,(p,j,k+q),v*c)
print('maximum t-degree',max(t for s,b,t in sym))
assert max(t for s,b,t in sym)<=6
text="""import Lean
namespace H50Disc
open Lean.Grind
variable {K : Type} [CommRing K]
set_option maxHeartbeats 50000000
set_option maxRecDepth 65000

def f (a b c x : K) := x^6+8*x^5-a*x^4-b*x^3+c*x^2+8*x-1
def df (a b c x : K) := 6*x^5+40*x^4-4*a*x^3-3*b*x^2+2*c*x+8

theorem rotate (a b c i x : K) (hi : i^2 = -1) :
    -((i*x)^6+8*i*(i*x)^5+a*(i*x)^4+i*b*(i*x)^3+c*(i*x)^2+8*i*(i*x)+1)
    = f a b c x := by
  unfold f
  grind

"""
def matrix(i,j):return 'b'+str(min(i,j))+str(max(i,j))
cells=[matrix(i,j)for i in range(6)for j in range(i,6)]
for i in range(6):
    for j in range(i,6):text+='def '+matrix(i,j)+' ('+' '.join(k if k in expr(B[i][j]) else '_'+k for k in 'abc')+' : K) : K := '+expr(B[i][j])+'\n'
text+='\ndef kernel (a b c x y : K) :=\n  '+' +\n  '.join(f'{matrix(i,j)} a b c * x^{i} * y^{j}' for i in range(6)for j in range(6))+'\n'
text+="""
theorem bezout (a b c x y : K) :
    (x-y)*kernel a b c x y = f a b c x * df a b c y - f a b c y * df a b c x := by
  unfold kernel f df
  unfold """+' '.join(cells)+'\n  grind\n\n'
def index(J):return 'm'+''.join(map(str,J))
for J,p in M.items():
    if not J:continue
    pieces=[]
    for k,j in enumerate(J):
        a=matrix(6-len(J),j)+' a b c'
        if len(J)>1:a+=' * '+index(J[:k]+J[k+1:])+' a b c'
        pieces.append((' - 'if k%2 else (' + 'if k else ''))+a)
    text+='def '+index(J)+' (a b c : K) := '+''.join(pieces)+'\n'
text+='\ndef symmetric (s b t : K) :=\n  '+expr(sym,'sbt').replace(' + ',' +\n  ')+'\n'
text+='\ntheorem expand (a b c : K) : m012345 a b c = symmetric (a+c) b (a*c) := by\n'
for v in range(6,0,-1):text+='  unfold '+' '.join(index(J)for J in M if len(J)==v)+'\n'
text+='  unfold symmetric '+' '.join(cells)+'\n  grind\n'
text+="""
def homogeneous (s b t d : K) :=
  """+' +\n  '.join(expr({k:c},'sbt')+f'*d^{6-k[2]}'for k,c in sorted(sym.items()))+'\n'
text+="""
theorem homogenize (s b t d : K) :
    d^6 * symmetric s b t = homogeneous s b (d*t) d := by
  unfold homogeneous symmetric
  grind

def den (s b : K) := b+4*s+20
def num (s b : K) := (b-64)*s^2+(16*b-1420)*s+9*b^2-160*b-7900
"""
text+='\ndef root '+source.split('def root ')[1].split('def deltaNum')[0]
text+="""
theorem substitute (s b : K) : homogeneous s b (num s b) (den s b) = (root s b)^2 := by
  unfold homogeneous num den root
  grind

theorem square_on_cubic (a b c : K)
    (hc : den (a+c) b * (a*c) = num (a+c) b) :
    den (a+c) b ^ 6 * m012345 a b c = root (a+c) b ^ 2 := by
  rw [expand, homogenize, hc, substitute]

theorem oriented (a b c i invD : K)
    (hc : den (a+c) b * (a*c) = num (a+c) b)
    (hi : i^2 = -1) (hn : invD * den (a+c) b = 1) :
    -(m012345 a b c) = (i * invD^3 * root (a+c) b)^2 := by
  have h := square_on_cubic a b c hc
  calc
    _ = -(invD * den (a+c) b)^6 * m012345 a b c := by rw [hn]; grind
    _ = -(invD^6) * (den (a+c) b ^ 6 * m012345 a b c) := by grind
    _ = _ := by rw [h]; grind

"""
N,D=old['N'],old['D']
s,b=old['s'],old['b']
L=4000+1600*s+16*s**2
R=old['sqrt_poly'](-old['numerator'](8,N,D))
def sub(P):return sum(v*s**i*(b-4*s-20)**j for (i,j),v in P.items())
K=sub(R-8*D*N**2-L*D**2*N)
assert min(j for i,j in K)>=3
U=sum(v*s**i*D**(j-3) for (i,j),v in K.items())
def lifted(P,l):return {(i,j,l):int(v) for (i,j),v in P.items()}
W=lifted(U,0)|lifted(L,1)|term(8,(0,0,2))
S=lifted(N,0)|lifted(-D,1)
Q={}
Y=dict(sym)
add(Y,mul(W,W,-1))
while Y:
    k=max(Y)
    v=Y[k]
    m=tuple(i-j for i,j in zip(k,max(S)))
    assert min(m)>=0 and S[max(S)]==1
    inc(Q,m,v)
    add(Y,mul(S,term(-v,m)))
print('Global polynomial root',expr(W,'sbt'))
print('Cofactor',expr(Q,'sbt'))
text+='\ndef globalRoot (s b t : K) : K :=\n  '+expr(W,'sbt')+'\n'
text+='\ndef factor (s b t : K) : K :=\n  '+expr(Q,'sbt')+'\n'
text+="""
theorem global_factor (s b t : K) :
    symmetric s b t = globalRoot s b t ^ 2 + (num s b - den s b * t) * factor s b t := by
  unfold symmetric globalRoot num den factor
  grind

theorem no_denominator (a b c i : K)
    (hc : den (a+c) b * (a*c) = num (a+c) b)
    (hi : i^2 = -1) :
    -(m012345 a b c) = (i * globalRoot (a+c) b (a*c))^2 := by
  rw [expand,global_factor,hc]
  grind

theorem agree (s b t : K) (hc : den s b * t = num s b) :
    den s b ^ 3 * globalRoot s b t = root s b := by
  have h : den s b ^ 3 * globalRoot s b t =
      8*den s b*(den s b * t)^2 + (4000+1600*s+16*s^2)*den s b ^2*(den s b * t)
      + den s b ^3 * globalRoot s b 0 := by
    unfold globalRoot
    grind
  rw [h, hc]
  unfold den num root globalRoot
  grind
"""

text+="""end H50Disc
"""
for s in ['rotate','bezout','expand','homogenize','substitute','square_on_cubic','oriented','global_factor','no_denominator','agree']:text+='#print axioms H50Disc.'+s+'\n'
path=Path(__file__).with_name('Determinant50.lean')
if '--generate' in sys.argv:path.write_text(text)
assert path.read_text()==text
print('Bezout determinant agrees with H49 signed Sylvester determinant. Expanded terms:',len(disc),'symmetric terms:',len(sym))
