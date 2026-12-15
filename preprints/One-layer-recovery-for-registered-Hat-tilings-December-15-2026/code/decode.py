"""One-layer recovery from Theorem 1.1 via Section 7, for any finite nonempty hole.
The input is promised to come from a registered plane tiling. This program
does not test that promise. It uses independent.py's orientation labels
(1..6 rotated originals, 7..12 rotated reflections, 0 empty).
"""
from collections import Counter
from pathlib import Path
from independent import SITES, ball, enumerate_words
import json

def add(p,q):
    return (p[0]+q[0],p[1]+q[1])

def expand(hole):
    return {add(p,d) for p in hole for d in ball(1)}

class Catalogue:
    def __init__(self):
        self.words=sorted(enumerate_words())
        assert len(self.words)==6408
        self.accept=[[0]*13 for _ in SITES]
        for n,word in enumerate(self.words):
            for j,v in enumerate(word):
                self.accept[j][v] |= 1<<n

    def decode(self,hole,ring):
        """Return one interior from Section 7. No input beyond the ring is read."""
        hole=set(hole)
        if not hole: return {}
        centers=sorted(expand(hole))
        if set(ring)!=set(centers)-hole:
            raise ValueError("Supply exactly the first exterior layer")
        scopes=[tuple(add(p,d) for d in SITES) for p in centers]
        occurrences={}
        for i,scope in enumerate(scopes):
            for j,p in enumerate(scope): occurrences.setdefault(p,[]).append((i,j))
        allowed=[(1<<len(self.words))-1]*len(centers)
        def constrain(p,v,domains):
            if not 0<=v<13: raise ValueError("Invalid symbol")
            for i,j in occurrences[p]:
                domains[i] &= self.accept[j][v]
                if not domains[i]: return False
            return True
        for p,v in ring.items():
            if not constrain(p,v,allowed): raise ValueError("Inconsistent ring")
        # Explicit stack: (assignment, remaining word sets, unchecked centers).
        stack=[(dict(ring),allowed,set(range(len(centers))))]
        while stack:
            current,domains,todo=stack.pop()
            if not todo: return {p:current[p] for p in hole}
            i=min(todo,key=lambda t:(domains[t].bit_count(),t))
            choices=domains[i]
            while choices:
                bit=choices&-choices
                choices-=bit
                word=self.words[bit.bit_length()-1]
                trial=current.copy()
                rest=domains.copy()
                for p,v in zip(scopes[i],word):
                    if p in trial:
                        assert trial[p]==v
                    elif not constrain(p,v,rest):break
                    else:trial[p]=v
                else:
                    stack.append((trial,rest,todo-{i}))
        raise ValueError("No consistent words")

def test():
    sample={(x,y):v for x,y,v in json.loads(Path(__file__).with_name("example.json").read_text())}
    solver=Catalogue()
    for r in range(5):
        hole=set(ball(r))
        ring={p:sample[p] for p in expand(hole)-hole}
        assert solver.decode(hole,ring)=={p:sample[p] for p in hole}
        print("Correct symbols:",len(hole),"observed:",len(ring))
    # Vote on the original seven sites after corrupting one exterior reading.
    target=set(ball(1))
    expected=tuple(sample[p] for p in sorted(target))
    for bad in (1,2,3):
        inside=target
        votes=Counter()
        for layer in range(1,4):
            outer=expand(inside)
            ring={p:sample[p] for p in outer-inside}
            if layer==bad:
                p=min(ring)
                ring[p]=(ring[p]+1)%13
            try:
                candidate=solver.decode(inside,ring)
            except ValueError:
                assert layer==bad
            else:
                votes[tuple(candidate[p] for p in sorted(target))]+=1
            inside=outer
        assert votes[expected]>=2
    print("All three single-error demonstrations passed.")

if __name__=="__main__":
    if not __debug__: raise RuntimeError("Run without -O")
    test()
