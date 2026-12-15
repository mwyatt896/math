"""Rebuild the vector illustration and check the eight-kite dissection.
Run with Python 3 and ReportLab. The printed proof does not require this file.
Coordinates use 1 and exp(i*pi/3), in the fine scale of the manuscript.
"""
from collections import Counter
from math import sqrt
from pathlib import Path
from reportlab.pdfgen.canvas import Canvas
from reportlab.lib.colors import HexColor

def rot(p,j):
    a,b=p
    for _ in range(j%6):
        a,b=-b,a+b
    return a,b

def plus(p,q):
    return p[0]+q[0],p[1]+q[1]

def edges(p):
    return Counter(zip(p,p[1:]+p[:1]))

hat=((0,0),(-1,-1),(0,-2),(1,-2),(2,-2),(2,-1),(4,-2),
     (5,-1),(4,0),(3,0),(2,2),(0,3),(0,2),(-1,2))
kite=((0,0),(-1,-1),(0,-2),(1,-2))
groups=(((0,0),[0,1,2,3]),((2,2),[0,5]),((4,-2),[3,4]))
pieces=[(c,tuple(plus(c,rot(p,j)) for p in kite)) for c,js in groups for j in js]
assert len({frozenset(p) for _,p in pieces})==8
total=sum((edges(p) for _,p in pieces),Counter())
assert total-Counter({(b,a):n for (a,b),n in total.items()})==edges(hat)
assert {c for c,p in pieces} <= {(0,0)}|{rot((2,2),j) for j in range(6)}
print("Boundary verified by cancellation. All eight kite centers lie within one step.")
doc=Canvas(str(Path(__file__).resolve().parents[1]/"build"/"collars.pdf"),
           pagesize=(460,158),invariant=1)
doc.setTitle("An eight-kite Hat and three disjoint reading rings")
doc.setAuthor("Matt Wyatt")
ink="#162B35"
teal="#00665D"
ochre="#A05B18"
blue="#435B99"
def color(c): return HexColor(c)
def point(z,s,x,y):
    a,b=z
    return x+s*(a+b/2), y+s*b*sqrt(3)/2
def polygon(p,paint,stroke,width):
    path=doc.beginPath()
    for i,z in enumerate(p):
        (path.moveTo if i==0 else path.lineTo)(*point(z,21,82,73))
    path.close()
    doc.setStrokeColor(color(stroke))
    doc.setLineWidth(width)
    if paint:doc.setFillColor(color(paint))
    doc.drawPath(path,fill=int(bool(paint)),stroke=1)
def label(x,y,t,c=ink,size=10,font="Helvetica"):
    doc.setFillColor(color(c));doc.setFont(font,size)
    doc.drawCentredString(x,y,t)
for c,p in pieces:
    polygon(p,{(0,0):"#CBE8E2",(2,2):"#F4DEC4",(4,-2):"#D5DFF2"}[c],"#526B73",.52)
polygon(hat,None,ink,1.2)
for i,(c,js) in enumerate(groups):
    x,y=point(c,21,82,73)
    doc.setFillColor(color(ink));doc.circle(x,y,2.3,fill=1,stroke=0)
    dx,dy=[(-13,3),(7,4),(7,-9)][i]
    label(x+dx,y+dy,"ABC"[i],ink,11,"Times-BoldItalic")
label(112,5,"(a)   Eight kites in three fans",size=10)
def norm(p):
    a,b=p;return max(abs(a),abs(b),abs(a+b))
def xy(p):return point(p,9.6,339,86)
sites={(a,b) for a in range(-7,8) for b in range(-7,8) if norm((a,b))<=7}
doc.setStrokeColor(color("#D3DCE1"));doc.setLineWidth(.38)
for p in sites:
    for d in [(0,1),(1,0),(-1,1)]:
        q=plus(p,d)
        if q in sites:doc.line(*xy(p),*xy(q))
for p in sites:
    idx=norm(p)//2
    doc.setFillColor(color([ink,teal,ochre,blue][idx]))
    doc.circle(*xy(p),2.5 if not idx else 1.95,fill=1,stroke=0)
for i,(t,c) in enumerate(zip(["F","1 - 2","3 - 4","5 - 6"],[ink,teal,ochre,blue])):
    y=111-i*19
    doc.setFillColor(color(c));doc.circle(422,y,2.3,fill=1,stroke=0)
    label(440,y-3,t,c,9,"Times-Italic" if i==0 else "Helvetica")
label(352,5,"(b)   Three rings around seven erased sites",size=10)
doc.save()
