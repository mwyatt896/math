import csv,math
R=list(csv.reader(open('../Hodge68/Eorders.csv')))[-45:]
for r in list(csv.reader(open('../Hodge69/E.csv')))[1:]:
 i=int(r[0].split()[0]);d=int(R[i][2]);g=18//int(r[1])
 assert d%g==0
 z=2;assert len({pow(z,j,19) for j in range(18)})==18
 def comp(a):
  v=[1]
  for e in map(int,a.split()):
   v=[(x-y*pow(z,e,19))%19 for x,y in zip([0]+v,v+[0])]
  assert all(v[j]==0 for j in range(d) if j%g)
  return [(-x)%19 for x in v[:-1:g]]
 print(i,18//g,d//g,*comp(R[i][3]),*comp(R[i][4]))
