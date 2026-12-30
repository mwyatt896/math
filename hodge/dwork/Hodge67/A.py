# Independent residual lists, labelled by sorted Jacobian exponents.
import csv, math, collections
def shapes(n):
 def go(i,missing,doubled):
  if i==n:
   if (sum(doubled)-sum(missing))%n != n//2:return
   for j in range(1,n):
    if math.gcd(n,j)!=1:continue
    order=sorted([(j*x%n,0) for x in missing]+[(j*x%n,1) for x in doubled])
    if any(k%2!=v for k,(x,v) in enumerate(order)):return
   yield tuple(i-1 for i in range(n) for _ in range(1+int(i in doubled)-int(i in missing))),missing,doubled
   return
  for k in range(i+2,n+1):
   if k==n-1:continue
   for m in range(i+1,k):yield from go(k,missing+[i],doubled+[m])
 yield from go(0,[],[])
def fmt(p):return ' '.join(map(str,p))
bases=['012234','001344','011334','011244','002334','002244','0112','0022']
with open('A.csv','w',newline='') as f:
 w=csv.writer(f);w.writerow(['degree','sorted e','H66 input','dimension','residual rank','R doubled','S missing','eta mod n','inverse pairs','half pairs'])
 for n in (6,12,18):
  known={tuple(sorted(int(x)+k*len(b) for k in range(n//len(b)) for x in b)) for b in bases if n%len(b)==0}
  rows=sorted(shapes(n))
  count=collections.Counter()
  for e,s,r in rows:
   assert sum(e)==n*(n-2)//2
   eta=[(a-b)%n for a,b in zip(r,s)]
   assert sum(eta)%n==n//2 and all(eta)
   charge=collections.Counter([n//2]*n+eta+[n-a for a in eta])
   assert all(charge[j]==charge[n-j] for j in range(1,n)) and charge[n//2]%2==0
   dim=math.factorial(n)//math.prod(math.factorial(d) for d in collections.Counter(e).values())
   count[e in known,len(s),'patterns']+=1
   count[e in known,len(s),'dimension']+=dim
   w.writerow([n,fmt(e),int(e in known),dim,len(s),fmt(r),fmt(s),fmt(eta),len(eta),n//2])
  print(n,len(rows))
  for t in [True,False]:
   d=[(k,count[t,k,'patterns'],count[t,k,'dimension']) for k in range(1,n//2+1) if count[t,k,'patterns']]
   print('prior?',t,d,'total',sum(x for k,x,y in d),sum(y for k,x,y in d))
