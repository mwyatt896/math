from Five import *
# Test support plus parity by replacing multiplicity with least positive
# integer matching parity. Search a superset of connected rivals.
def conn(H):
 V={next(iter(H))}
 while True:
  W=V|{q for q in H if q&union(V)}
  if W==V:return V==H
  V=W
def test():
 stats=Counter()
 for H in reps(5):
  A=union(H)
  counts=incidence(H)
  if max(counts.values())<=2:continue
  stats['higher shapes']+=1
  for j in [None,*set().union(*(star(i) for i in A))-A]:
   N=star(j) if j else frozenset()
   req={i:2-(m%2) for i,m in counts.items() if i not in N}
   if not any(r<counts[i] for i,r in req.items()):continue
   if j and sum(req.values())>15:continue
   for K in set(covers(H,N,4 if j else 5, req)):
    if K==H:continue
    # If there is room left to add squares, retain K conservatively.
    if len(K)==(4 if j else 5) and (odd(K)^odd(H))&(A-N):continue
    stats[('star' if j else 'direct',len(K))]+=1
    if j:
     rivals={K|{q} for q in faces(j)}
     if len(K)==3:
      rivals|={S|{f} for S in rivals for q in S for f in near(q)-S}
    else:rivals=[K]
    for S in rivals:
     if conn(S) and not ((odd(S)^odd(H))&(A-N)):
      typ='exterior' if j else 'direct'
      if not stats[typ]:print(typ,flat(H),j,flat(S))
      stats[typ]+=1
 print(stats)
test()
