import csv,math,collections,ast
c={tuple(int(i,16) for i in r[1]):r for r in list(csv.reader(open('Cprofiles.csv')))[1:]}
a={(int(r[0]),tuple(map(int,r[1].split()))):int(r[3]) for r in list(csv.reader(open('A.csv')))[1:]}
seen=set()
for r in list(csv.reader(open('Blocks.csv')))[1:]:
 n=int(r[0]);p=tuple(map(int,r[1].split()));s=ast.literal_eval(r[2])
 assert a[n,p]==int(r[-1]) and (n,p) not in seen
 seen.add((n,p))
 if n==12:assert (r[3]=='small')==(c[p][3]!='open')
 assert sorted(b+i*m-1 for m,b in s for i in range(n//m))==list(p)
 for m,b in s:
  v=[b+j*m for j in range(n//m)]
  assert len(set(v))==len(v) and all((j-v[0])%m==0 for j in v)
 assert math.factorial(n)//math.prod(math.factorial(j) for j in collections.Counter(p).values())==int(r[-1])
assert seen=={k for k in a if k[0]!=6}
P={p for p in c if c[p][3]=='open'}
counts=[]
while P:
 p=min(P)
 orb={tuple(sorted((u*(j+1)+k)%12-1 for j in p)) for u in [1,5,7,11] for k in range(12) if all((u*(j+1)+k)%12 for j in p)}
 assert orb<=P
 P-=orb;counts.append(len(orb))
print('85 profiles agree. Remaining 12 orbits:',counts)
