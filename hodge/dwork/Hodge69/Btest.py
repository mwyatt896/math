def rank(A,p):
 R={}
 for r in A:
  for i in range(len(r)):
   x=r[i]
   if x%p:
    if i not in R:
     R[i]=[pow(x,-1,p)*a%p for a in r]
     break
    r=[(a-x*b)%p for a,b in zip(r,R[i])]
 return len(R)
def evals(v):
 m,a,b,c,n,t=v
 return [m*m+3*a,2*m*n-3*(a*a+b),2*m*t+3*b*c,n*n+a**3+3*c+3*a*b,2*n*t+b**3-3*c*c-3*a*b*c,t*t+c**3+1]
def check(p,m,a,b,c,n,t):
 v=[m,a,b,c,n,t]
 assert all(x%p==0 for x in evals(v))
 D=[[2*m,3,0,0,0,0],[2*n,-6*a,-3,0,2*m,0],[2*t,0,3*c,3*b,0,2*m],[0,3*a*a+3*b,3*a,3,2*n,0],[0,-3*b*c,3*b*b-3*a*c,-6*c-3*a*b,2*t,2*n],[0,0,0,3*c*c,0,2*t]]
 U=[c,b,a,-1]
 V=[t,m*c,m*b,m*a+n,-m]
 U2=[sum(U[i]*U[j] for i in range(4) for j in range(4) if i+j==k) for k in range(7)]
 def shift(z,k):return [0]*k+z+[0]*(10-len(z)-k)
 M=[shift(U2,k) for k in range(4)]+[shift(V,k) for k in range(5)]
 print(v,p,rank(D,p),rank(M,p),[rank(M+[shift([1],k)],p) for k in [1,2,4,5,7]],[rank(M+[shift(U,k)],p) for k in [0,2,3,5,6]])
 assert rank(D,p)==6 and rank(M,p)==9
 assert all(rank(M+[shift([1],k)],p)==10 for k in [1,2,4,5,7])
 assert all(rank(M+[shift(U,k)],p)==10 for k in [0,2,3,5,6])
 for i in range(10):
  assert (sum(U2[j]*U[k] for j in range(7) for k in range(4) if j+k==i)+sum(V[j]*V[k] for j in range(5) for k in range(5) if j+k==i)+int(i==9 or i==0))%p==0
if __name__=='__main__':check(17,2,10,9,7,1,8)
