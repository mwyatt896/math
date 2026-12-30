from math import factorial,comb
from collections import Counter
from itertools import permutations
def classify(s):
 n=len(s);h=n//2
 if n==2:return 'base'
 M=[i for i,x in enumerate(s) if x=='0'];V=[i for i,x in enumerate(s) if x=='2']
 assert all(x%2==0 for x in M)
 if not any(x%2 for x in V):
  assert s[::2] in S and s[1::2]=='1'*h
  return 'even'
 assert all(x%2==1 for x in V)
 if len(M)>2:
  assert s[:h]==s[h:] and s[:h] in S
  return 'periodic'
 assert len(M)==2
 if M[1]==h:
  assert sum(V)==n;return 'M-opposite'
 assert V[1]==V[0]+h and M[1]==2*V[0]
 return 'V-opposite'
S={'02'}|set(open('Cp.txt').read().split())
print(Counter((len(s),classify(s)) for s in S))
for n in range(6,102,2):
 h=n//2
 # Newton inverse of 1-eT through n-2, next two coefficients 0.
 # E[t] = e^t at X and t arbitrary, with e=1 at the test.
 A=[(-1)**k for k in range(n-1)]
 H=[1]
 for j in range(1,n+1):H.append(-sum(A[k]*H[j-k] for k in range(1,min(n-2,j)+1)))
 assert not any(H[2:n-1])
 assert -sum(k*A[k]*H[n-k] for k in range(1,n-1))==-1
 for a in range(1,h):
  T=[j for j in range(n-1) if j!=n-1-2*a]
  assert sum(T)-sum(range(n-2))==2*a-1
  # determinant of binomial coefficients via unit upper Hessenberg recurrence
  d=[1]
  for i,t in enumerate(T):
   d.append(sum((-1)**(i-j)*comb(t,j)*d[j] for j in range(min(i,n-1-2*a),i+1)))
  assert d[-1]==comb(n-2,2*a-1)
print('dual Newton values, staircase determinants verified through n=100')
T={1:Counter({1:1}),2:Counter({1:1,2:1})}
for r in range(3,12):
 T[r]=T[r-1]+Counter({2*i:c for i,c in T[r-1].items()})-Counter({2*i:c for i,c in T[r-2].items()})+Counter({2:2**(r-1)})
 assert sum(T[r].values())==2**(r+1)-3*r
 if r<=5:assert T[r]==Counter(s.count('2') for s in S if len(s)==2**r)
print("power census verified",T[5])
