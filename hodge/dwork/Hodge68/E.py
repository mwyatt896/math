import csv,math,collections
def run(n,r,s,p):
 z=next(z for z in range(2,p) if pow(z,n,p)==1 and all(pow(z,i,p)!=1 for i in range(1,n)))
 d=len(r)
 def comp(es):
  c=[1]
  for e in es:
   a=pow(z,e,p)
   c=[(u-a*v)%p for u,v in zip([0]+c,c+[0])]
  return tuple((-j)%p for j in c[:-1])
 A,B=map(comp,[r,s])
 I=tuple(int(i==j) for i in range(d) for j in range(d))
 def times(c,m):
  last=m[-d:];src=(0,)*d+m[:-d]
  return tuple((src[i*d+j]+a*b)%p for i,a in enumerate(c) for j,b in enumerate(last))
 lev={I:0};q=[I];idx=n
 for m in q:
  if len(q)>500000:raise ValueError((n,r,s))
  for c in (A,B):
   w=times(c,m)
   if w not in lev:q.append(w);lev[w]=lev[m]+1
   else:idx=math.gcd(idx,lev[m]+1-lev[w])
 h=[m for m in q if not lev[m]%idx]
 assert len(h)*idx==len(q)
 v=tuple((a-b)%p for a,b in zip(A,B))
 orbit={tuple(sum(t*b for t,b in zip(m[j:j+d],v))%p for j in range(0,d*d,d)) for m in h}
 return len(q),len(h),len(orbit)
rows=[]
with open('Einputs.csv') as f:
 for l in list(csv.reader(f))[1:]:
  n=int(l[0]);r,s=(list(map(int,l[j].split())) for j in [5,6])
  assert (sum(s)-sum(r))%n==n//2
  order=run(n,r,s,{6:7,12:13,18:19}[n])
  rows.append([n,l[1],l[4],l[5],l[6],*order])
  print(n,r,s,*order,flush=True)
with open('Eorders.csv','w',newline='') as f:
 w=csv.writer(f);w.writerow(['degree','sorted e','rank','R','S','parent order','pullback order','reflection vector orbit']);w.writerows(rows)
for n in [6,12,18]:print(n,collections.Counter(tuple(x[-3:]) for x in rows if x[0]==n))
