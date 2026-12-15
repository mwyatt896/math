"""Synthetic controls. All reported ratios compare routing probabilities."""
from fractions import Fraction as F
from route_audit import audit
import csv
import sys

def overlap(k, size, eps):
    # Agent i has private preference i mod size, added to a shared base.
    a = [f"route_{i}" for i in range(size)]
    policies = {f"agent_{i}": {v: (1-eps)/size + eps*(j == i % size)
                              for j,v in enumerate(a)} for i in range(k)}
    return a, policies

def tails(k):
    a = ["routine"] + [f"review_{j}" for j in range(k)]
    return a, {f"agent_{i}": {v: F(99,100) if j==0 else F(j==i+1,100)
                                for j,v in enumerate(a)} for i in range(k)}

def controls(out):
    w=csv.writer(out,lineterminator="\n")
    w.writerow(["case","agents","actions","max_pair_tv","Z","K","steps",
                "K_power_steps","normalized_review_mass","capped_review_mass"])
    for k,size in [(2,2),(8,2),(8,3),(8,4),(8,8)]:
        a,p=overlap(k,size,F(1,100))
        r=audit(a,p)
        assert r["Z"]==r["diameter_upper"]
        w.writerow(["shared_base",k,size,r["pairwise_tv"],r["Z"],r["coverage_factor"],
                    100,round(float(r["coverage_factor"]**100),6),"",""])
    for k in (2,8):
        a,p=tails(k)
        r=audit(a,p,[{"group":a[1:],"limit":"1/100"}],a[0])
        w.writerow(["review_cap",k,len(a),r["pairwise_tv"],r["Z"],r["coverage_factor"],
                    1,r["coverage_factor"],1-r["normalized_max"][a[0]],1-r["covered"][a[0]]])
    # Identical votes can be wrong. Action choice is separate from who executes.
    bad=audit(["use_bad_source","verify"],{str(i):{"use_bad_source":1,"verify":0} for i in range(8)})
    assert bad["Z"]==1 and bad["covered"]["verify"]==0
    w.writerow(["wrong_unanimity",8,2,0,1,1,100,1,"",""])

if __name__=="__main__":
    controls(sys.stdout)

