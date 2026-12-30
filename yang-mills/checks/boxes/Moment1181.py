from fractions import Fraction as Q
for t in [Q(2682,1000),Q(1788,1000)]:
 a,b=[0,1],[1,0]
 for k in range(17):
  for v in (a,b): v.append(v[-2]+(k*(v[k-1] if k else 0)-(k+3)*v[-1])/t)
  if k%2==0: print(t,k+2,float(-b[-1]/a[-1]),float(1/a[-1]))
