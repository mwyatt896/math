from itertools import product, combinations
def step(x,i):
    return tuple((a+(j==i))%L[j] for j,a in enumerate(x))
total=0
for L in product(range(5,10),repeat=3):
    X,Y,Z=L
    edges=set()
    for x,y,z in product(range(0,X-1,2),range(0,Y-1,2),range(Z)):
        last=Z%2 and z==Z-1
        edges.add(((x,y if last else y+z%2,z),int(last)))
    assert 25*len(edges)>=4*X*Y*Z
    for u in product(*map(range,L)):
        for i,j in combinations(range(3),2):
            assert len(edges & {(u,i),(u,j),(step(u,i),j),(step(u,j),i)})<=1
            total+=1
print('125 periodic grids,',total,'plaquettes checked')
