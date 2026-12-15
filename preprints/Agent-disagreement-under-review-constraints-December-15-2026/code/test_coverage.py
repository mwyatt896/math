import unittest
from itertools import combinations_with_replacement,product
from fractions import Fraction as F
from benchmark import overlap,tails
from route_audit import audit,path

class CoverageTests(unittest.TestCase):
    def test_sharp(self):
        for k,m in product(range(2,10),range(2,10)):
            a,p=overlap(k,m,F(1,100))
            r=audit(a,p)
            self.assertEqual(r["Z"],1+F(min(k,m)-1,100))
            self.assertEqual(r["Z"],r["diameter_upper"])

    def test_grid(self):
        names=["x","y","z"]
        vectors=[dict(zip(names,[F(i,4),F(j,4),F(4-i-j,4)]))
                 for i in range(5) for j in range(5-i)]
        for k in (2,3,4):
            for group in combinations_with_replacement(vectors,k):
                p={str(i):v for i,v in enumerate(group)}
                res=audit(names,p)
                if k==2:self.assertEqual(res["Z"],1+res["pairwise_tv"])
                self.assertLessEqual(res["Z"],res["diameter_upper"])
                self.assertLessEqual(res["Z"],res["mean_factor"])
                self.assertEqual(sum(res["covered"].values()),1)
                for a in names:
                    self.assertEqual(res["Z"]*res["covered"][a],max(v[a] for v in group))

    def test_cap(self):
        for k in (2,3,8):
            a,p=tails(k)
            r=audit(a,p,[{"group":a[1:],"limit":"1/100"}],a[0])
            self.assertEqual(r["coverage_factor"],k)
            self.assertEqual(1-r["covered"]["routine"],F(1,100))
            self.assertEqual(1-r["normalized_max"]["routine"],F(k,99+k))
            for v in a:
                self.assertGreaterEqual(r["covered"][v]*k,max(x[v] for x in p.values()))

    def test_overlap_caps(self):
        a,p=tails(3)
        r=audit(a,p,[{"group":a[1:3],"limit":"0.01"},{"group":a[2:],"limit":"0.005"}],a[0])
        self.assertEqual(r["coverage_factor"],4)
        self.assertEqual(sum(r["covered"][u] for u in a[2:]),F(1,200))

    def test_invalid(self):
        a,p=tails(2)
        for payload in [dict(caps=[{"group":a[1:],"limit":0}],fallback=a[0]),
                        dict(caps=[{"group":a,"limit":"0.8"}],fallback=a[0])]:
            with self.assertRaises(ValueError):audit(a,p,**payload)
        for row in [{"routine":1},dict.fromkeys(a,1),dict.fromkeys(a,-1),dict.fromkeys(a,False)]:
            with self.assertRaises(ValueError):audit(a,{"A":row})

    def test_switching(self):
        a=["x","y"]
        p={"A":{"x":1,"y":0},"B":{"x":0,"y":1}}
        trace=[dict(actions=a,proposals=p)]*2
        self.assertEqual(path(trace)["factor_bound"],4)
        # A single expert chosen once cannot produce xy.
        self.assertEqual(sum(row["x"]*row["y"] for row in p.values()),0)

    def test_binary_any_number(self):
        a,p=overlap(32,2,F(1,100))
        r=path([dict(actions=a,proposals=p)]*100)
        self.assertEqual(r["factor_bound"],F(101,100)**100)
        self.assertLess(r["log_bound_nats"],1)
if __name__=="__main__":
    unittest.main()

