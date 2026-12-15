"""Reconstruct both contact transports from the same 22 displacement digits."""
import json
from itertools import product
from pathlib import Path
from addresses import ZERO, rotate, divide_eta, times, plus, diff
from sector import ONE, digits, divide
from finite import Ring
XI=(0,0,1,0)
H={'H':(-1,1,2,-2),'T':(1,-1,-2,2),'P':(-1,1,-1,1),'F':(-1,1,-1,1)}
data=json.loads(Path(__file__).with_name('contacts.json').read_text())
states,rows=data['states'],data['rows']
letters=digits()

def branch(typ,slot):
    u,r,d=letters[typ,slot]
    a=divide_eta(rotate(ONE,r))
    b=plus(diff(H[typ],times(a,H[u])),divide_eta(d))
    return a,divide(b)

def placement(s):
    _,_,r,b=states[s]
    return rotate(ONE,r),divide(tuple(b))

def compose(g,h):
    a,b=g
    c,d=h
    return times(a,c),plus(b,times(a,d))

def check():
    assert len(states)==len(rows)==47 and sum(map(len,rows))==173
    for s,row in enumerate(rows):
        for l,r,t in row:
            u,v=states[s][:2]
            assert letters[u,l][0]==states[t][0] and letters[v,r][0]==states[t][1]
            L,R=branch(u,l),branch(v,r)
            assert compose(placement(s),R)==compose(L,placement(t))
            assert all(x.denominator in (1,2) for x in L[1]+R[1]+placement(s)[1])
    assert rows[33]==[[5,3,35],[5,4,29],[5,5,46]]
    assert [(u,v) for j,k,u in rows[33] for _,_,v in rows[u] if v==33]==[(29,33),(46,33)]
    print("Contacts: 47 states, 173 affine identities. Exactly two returns of length 2 at 33.")

def returns(path,owner):
    g=(ONE,ZERO)
    word=''
    for s,t in zip((33,)+path,path+(33,)):
        row,=[e for e in rows[s] if e[-1]==t]
        k=row[owner]
        word+=str(k)
        g=compose(g,branch(states[s][owner],k))
    return g,word

def tau(w):
    a,b,c,d=w
    return (a+3*b,-b,c+3*d,-d)

controls=[
    ((29,), (46,), 1, 'rotation'),
    ((29,33,29),(46,33,29),1,'rotation'),
    ((29,45,36),(46,39,29),0,'second'),
    ((29,38,38),(46,44,41),3,'half'),
    ((29,38,38),(46,39,29),0,'neither')
]

def sheetcheck(n):
    r=Ring(n)
    period=4*3**((n-1)//2)
    eta=r.embed((0,1,0,0))
    xi=r.embed(XI)
    # Enumerate the scalar group rather than assuming the predicted directions.
    group={r.mul(r.power(eta,i),r.power(xi,j)) for i in range(period) for j in range(6)}
    inv=lambda a:r.power(a,len(group)-1)
    pts=list(product(range(r.m),range(r.m),range(r.d),range(r.d)))
    for sg in (1,-1):
        sig=lambda x:r.sigma(x,sg)
        coeff={r.mul(a,inv(sig(a))) for a in group}
        sheets={(c,r.sub(x,r.mul(c,sig(x)))) for x in pts for c in coeff}
        d=period//2
        assert len(sheets)==3**n*d*(3 if sg==-1 and n>=2 else 1)
        def dest(pair):
            a,b=map(r.embed,pair)
            ia=inv(a)
            sa,sb=sig(a),sig(b)
            return {(c,u):(r.mul(ia,r.mul(c,sa)),r.mul(ia,r.sub(r.add(u,r.mul(c,sb)),b))) for c,u in sheets}
        nums=[]
        for u,v,j,name in controls:
            totals=[]
            for owner in (0,1):
                p,q=[dest(returns(w,owner)[0]) for w in (u,v)]
                totals.append(sum(p[s]==q[s] for s in sheets))
            assert totals[0]==totals[1]
            if n>=2:
                assert totals[0]=={'rotation':(d,0),'second':(0,3**n),'half':(d,3*d),'neither':(0,0)}[name][sg==-1]
            nums.append(totals[0])
        print("Precision",n,"sign",sg,"sheets",len(sheets),"equalizers",nums)

if __name__=='__main__':
    check()
    for u,v,j,name in controls:
        (a,b),p=returns(u,0)
        (c,d),q=returns(v,0)
        assert a==rotate(c,j)
        t=diff(b,rotate(d,j))
        if name=='second':
            assert t==(13,-5,-5,2) and times(t,tau(t))==(0,0,2,0)
            assert Ring(1).embed(t)==(0,2,0,0)
            r=Ring(2)
            c0=r.mul(r.embed(t),r.power(r.embed(tau(t)),71))
            assert r.mul(c0,r.embed(tau(t)))==r.embed(t) and c0[2:]!=(0,0)
            print("First-lift coefficient at level 2 in 1,eta,pi,eta*pi basis",c0)
        if name=='neither':assert all(Ring(1).embed(t)[:2])
        print(name,p,q,"exponent",j,"offset",tuple(map(str,t)))
    for n in range(1,5):
        sheetcheck(n)

