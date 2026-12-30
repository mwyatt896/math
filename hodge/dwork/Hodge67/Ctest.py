def rank(rows,p):
 d={}
 for r in rows:
  while any(r):
   j=next(i for i,x in enumerate(r) if x)
   if j not in d:d[j]=r;break
   r=[(x*d[j][j]-y*r[j])%p for x,y in zip(r,d[j])]
 return len(d)
def mul(a,b):
 c=[0]*(len(a)+len(b)-1)
 for i,u in enumerate(a):
  for j,v in enumerate(b): c[i+j]+=u*v
 return c
