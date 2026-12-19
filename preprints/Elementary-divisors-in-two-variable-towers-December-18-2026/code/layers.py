"""Compare elementary divisors by recursion, formula and total length."""
from collections import Counter

def steps(p,d,n,m):
    if n == m == 0:
        return Counter()
    if n>=m:
        old, size = steps(p,d,n-1,m), d*(p**m-1)
    else:
        old, size = steps(p,d,n,m-1), d*(2*p**n-1)
    assert size>=sum(old.values())
    old[0] = size-sum(old.values())
    return Counter({k+1:v for k,v in old.items() if v})

def formula(p,d,n,m):
    ans=Counter()
    for i in range(1,min(n,m)+1):
        ans[n+m-2*i+2]=d*p**(i-1)
        ans[n+m-2*i+1]=d*(p-2)*p**(i-1)
    if m>n:
        ans[m-n]=d*p**n
    return ans

for p in (13,29):
    for d in (2,4):
        for n in range(8):
            for m in range(8):
                a=steps(p,d,n,m)
                assert a==formula(p,d,n,m)
                phi=lambda i:(p-1)*p**(i-1)
                assert sum(k*v for k,v in a.items())==d*(m+sum(
                    min(phi(j),2*phi(i)) for i in range(1,n+1) for j in range(1,m+1)))
print("Layer multiplicities and lengths agree in all 256 tests.")
