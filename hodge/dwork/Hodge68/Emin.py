import itertools
exec(open('E.py').read().split('rows=[]')[0].replace('return len(q),len(h),len(orbit)','return h,len(orbit)'))
rows=[]
W={tuple(int(x,16)+1 for x in l[1]):l[0] for l in list(csv.reader(open('Etargets.csv')))[1:] if l[3]=='open'}
while W:
 p=min(W);L=sorted({tuple(sorted((u*a+j)%12 for a in p)) for u in (1,5,7,11) for j in range(12) if all((u*a+j)%12 for a in p)})
 ids=[W.pop(a) for a in L]
 r,s=[sorted(i for i in range(12) if p.count(i)==c) for c in (2,0)]
 h,t=run(12,r,s,13)
 d=len(r); assert len(h)%13
 def apply(m,v):return tuple(sum(x*y for x,y in zip(m[i:i+d],v))%13 for i in range(0,d*d,d))
 unseen=set(itertools.product(range(13),repeat=d));unseen.remove((0,)*d)
 best=999;cnt=collections.Counter()
 while unseen:
  v=next(iter(unseen));o={apply(m,v) for m in h};unseen-=o
  cnt[len(o)]+=1
  if len(o)<best:best=len(o);arg=v
 print(ids,d,len(h),t,best,arg,cnt)
 rows.append([' '.join(ids),d,len(h),t,best,str(arg)])
with open('Emin.csv','w',newline='') as f:
 w=csv.writer(f);w.writerow(['IDs','rank','monodromy order','reflection orbit','smallest orbit','vector mod 13']);w.writerows(rows)
