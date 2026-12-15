"""Fixed-scale decoder and deterministic regression tests, Python 3.10+.

Sites are reduced words in three involutions. All calculations use one
payload triple at fixed scale 4. Corruption means adding an arbitrary triple.
"""
import random
from itertools import chain
from inspect_code import D, M, p, push

assert __debug__

def neighbors(s):
    return tuple(s[:-1] if s and s[-1]==i else s+(i,) for i in range(3))

def grow(F):
    return set(F) | set(chain.from_iterable(map(neighbors,F)))

def reduce(rows, columns):
    """Eliminate the first 'columns' unknowns, also transforming other columns."""
    m=0
    pivots=[]
    for j in range(columns):
        i=next((i for i in range(m,len(rows)) if rows[i][j]%p),None)
        if i is None:
            continue
        rows[m],rows[i]=rows[i],rows[m]
        inv=pow(rows[m][j],-1,p)
        rows[m]=[v*inv%p for v in rows[m]]
        for i in range(len(rows)):
            c=rows[i][j]
            if i!=m and c:
                rows[i]=[(x-c*y)%p for x,y in zip(rows[i],rows[m])]
        pivots.append(j)
        m+=1
    return pivots

def solve_three(rows):
    piv=reduce(rows,3)
    if any(row[-1] for row in rows[len(piv):]):
        return None
    vals=[0]*3
    for k,j in enumerate(piv):
        vals[j]=rows[k][-1]
    return vals

class Decoder:
    def __init__(self,F):
        self.hole=sorted(F)
        self.collar=sorted(grow(grow(F))-set(F))
        cols=self.hole+self.collar
        idx={s:j for j,s in enumerate(cols)}
        self.rows=[]
        for s in sorted(grow(F)):
            terms=[(idx[s],D(4))]+[(idx[u],M[i]) for i,u in enumerate(neighbors(s))]
            push(self.rows,3*len(cols),terms)
        self.d=3*len(F)
        assert len(reduce(self.rows,self.d))==self.d

    def recover(self,report):
        y=list(chain.from_iterable(report[s] for s in self.collar))
        d=self.d
        rhs=[-sum(x*b for x,b in zip(row[d:],y))%p for row in self.rows]
        for i in range(len(self.collar)):
            j=d+3*i
            delta=solve_three([row[j:j+3]+[v] for row,v in zip(self.rows[d:],rhs[d:])])
            if delta is not None:
                x=[(v-sum(a*b for a,b in zip(row[j:j+3],delta)))%p
                   for row,v in zip(self.rows[:d],rhs[:d])]
                return {s:tuple(x[3*k:3*k+3]) for k,s in enumerate(self.hole)}
        raise ValueError("report is outside the stated fault model")

def random_word(radius,rng):
    # Enforce all equations through radius-1, then extend the same way forever.
    word={():tuple(rng.randrange(p) for _ in range(3))}
    for _ in range(radius):
        for s in sorted(list(word)):
            rest=[(i,u) for i,u in enumerate(neighbors(s)) if u not in word]
            if not rest:
                continue
            for i,u in rest[:-1]:
                word[u]=tuple(rng.randrange(p) for _ in range(3))
            j,v=rest[-1]
            a,b,_=word[s]
            r=-4*a-sum(word[u][2] for u in neighbors(s) if u!=v)
            t=-4*b-sum(word[u][0]+(i+1)*word[u][1]
                       for i,u in enumerate(neighbors(s)) if u!=v)
            y=rng.randrange(p)
            word[v]=((t-(j+1)*y)%p,y,r%p)
    return word

def run():
    rng=random.Random(20261214)
    root={()}
    one=grow(root)
    two=grow(one)
    three=grow(two)
    shapes=[root,one,two,one-root,two-one,{(0,),(0,1),(1,2),()}]
    for _ in range(14):
        shapes.append(set(rng.sample(sorted(three),rng.randrange(1,13))))
    clean=errors=0
    for F in shapes:
        decoder=Decoder(F)
        for _ in range(2):
            word=random_word(5,rng)
            y={u:word[u] for u in decoder.collar}
            target={u:word[u] for u in F}
            assert decoder.recover(y)==target
            clean+=1
            for s in decoder.collar:
                y[s]=tuple((v+rng.randrange(1,p))%p for v in word[s])
                assert decoder.recover(y)==target
                errors+=1
                y[s]=word[s]
    print(f"{len(shapes)} test windows, {clean} clean trials, {errors} one-error trials")

if __name__=="__main__":
    run()

