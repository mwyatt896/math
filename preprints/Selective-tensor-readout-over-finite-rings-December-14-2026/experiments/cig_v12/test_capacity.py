"""Check the all-threshold witness-list theorem on finite explicit jets."""
from tree_jets import Compiler, rand_tree, brute_rows, paired_control
from stepanov_descent_v11 import rank_at, insert, reduce_vec
from itertools import product
from pathlib import Path
import json,random,time

def main():
    rng=random.Random(118237);checks=singletons=positive=0;start=time.perf_counter()
    for trial in range(20):
        n=3;tree=rand_tree(rng,n);C=Compiler(tree);rows=brute_rows(tree);basis=C.basis();universe=list(product((0,1),repeat=n));tmax=max((r.cost for r in rows),default=0)+1
        candidates={r.point for r in basis};assert len(candidates)<=tree.dim
        for r in basis:assert C.coefficient(r.point,r.jet)==r.vec
        for mask in range(1<<len(universe)):
            S={a for i,a in enumerate(universe) if mask>>i&1}
            for t in range(1,tmax+1):
                G=rank_at(rows,t);B=rank_at([r for r in rows if r.point not in S],t);g=G-B
                assert not g or any(r.point in S and r.cost<t for r in basis)
                checks+=1;positive+=bool(g);singletons+=len(S)==1
        # Direct verification of every weighted basis span, not just its rank.
        for t in range(1,tmax+1):
            B={}
            for r in basis:
                if r.cost<t:insert(r.vec,B)
            assert all(not reduce_vec(r.vec,B) for r in rows if r.cost<t)
    tree,clauses=paired_control(128,1<<80);C=Compiler(tree);t=time.perf_counter();B=C.basis()
    assert len(B)==1 and B[0].cost==1<<80
    from stepanov_descent_v11 import sat
    assert sat(clauses,B[0].point)
    res={'all_subset_threshold_checks':checks,'singleton_threshold_checks':singletons,'positive_gaps':positive,'large_control_global_only':{'n':128,'rank':len(B),'verified':True,'seconds':time.perf_counter()-t},'total_seconds':time.perf_counter()-start}
    Path(__file__).with_name('capacity_results.json').write_text(json.dumps(res,indent=2)+'\n');print(json.dumps(res,indent=2))
if __name__=='__main__':main()
