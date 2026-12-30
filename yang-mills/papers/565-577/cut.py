"""Check signed defect using its exact two-cut Gaussian projection."""
import numpy as np

def heights(L, s):
    u=2*np.pi*np.arange(L)/L
    a=4*np.sin((s-u)/2)**2+4*np.sin(u/2)**2
    C=np.fft.fft(1/(L**-2+a))/L
    n=L//4-1
    cuts=[n, L//2]
    K=np.array([[C[(j-i)%L] for j in cuts] for i in cuts])
    v=np.array([C[-j] for j in cuts])
    J=np.vdot(v,np.linalg.solve(K,v)).real
    assert J>=abs(C[n])**2/C[0].real-1e-13
    real=(np.exp(1j*n*s)*C[2*n]).real
    return (real-J)/L

if __name__=="__main__":
    for L in [64,128,256,512,1024,2048,4096]:
        ans=[heights(L,(2*np.pi+d)/L) for d in (-0.01,0.,0.01)]
        print(L,'L^3 h / eps^2',np.round(ans,8))
        assert max(ans)<0
