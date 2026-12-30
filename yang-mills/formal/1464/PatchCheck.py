from itertools import product
count=0
for dims in product(range(5,14),repeat=3):
    roots=list(product(*(range(0,L-L%h,h) for L,h in zip(dims,(3,4,3)))))
    edges={(x,(y+s)%dims[1],z) for x,y,z in roots for s in (-1,1)}
    assert len(edges)==2*len(roots)
    for x,y,z in edges:
        assert (x,(y+1)%dims[1],z) not in edges and (x,y,(z+1)%dims[2]) not in edges
    count+=1
print(count,'periodic grids passed')
