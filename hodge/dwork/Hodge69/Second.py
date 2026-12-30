s=open('A.py').read()
exec(s[:s.index('profiles=')]+s[s.index('class P'):s.index('cert={}')])
def test(rows,caps,targets):
 D=Counter()
 for T in product(*(r.items() for r in rows)):
  M,c=zip(*T)
  e=tuple(j+1-sum(v) for j,v in zip(caps,zip(*M)))
  if e in targets:D[e]+=prod(c)*det(M)
 out=[D[t]%p for t in targets]
 print(p,out);assert all(out)
u,d,x,y,z,t=init(6,61)
s=x**3+y**3;h=z**3+t**3;w=4*d*z*t
test([s,s**2-3*(x*y)**3,h+d**3,h**2-h*d**3+d**6-3*(z*t)**3,u+w,u**2-u*w+w**2],(1,7,7,7,7,7),[(a,b,2,5,c,e) for a,b,c,e in [(1,0,3,6),(0,1,4,7),(1,3,0,6),(0,4,1,7),(1,6,0,3),(0,7,1,4)]])
c,d,x,z=init(4,109)
u=2*c**2+c*x**3+73*x**6;v=10*c**3+43*c**2*x**3+76*c*x**6+49*x**9
assert u**3+v**2+c**6+x**18=={}
test([d**3-u,d**6+d**3*u+u**2,z-v,z+v],(4,7,16,0),[(a,b,e,0) for a,b,e in [(0,5,11),(1,2,14),(1,5,8),(3,5,2),(3,2,8),(4,2,5)]])
c,d,a,x=init(4,109)
test([c**2+d**2,c**4-c**2*d**2+d**4,a+x**2,sum(((-1)**i*a**(8-i)*x**(2*i) for i in range(9)),P())],(4,4,7,16),[(1,3,i,15-2*i) for i in range(8)])
