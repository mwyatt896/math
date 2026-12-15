"""Rebuild both graph figures with ReportLab 4. Run from the source directory."""
from math import pi,cos,sin
from reportlab.pdfgen import canvas
from reportlab.lib.colors import HexColor as col
navy='#223A4D'; teal='#00635B'; rust='#A9471F'; mist='#EAF4F2';gray='#75888C'; white='#FFFFFF'
def line(p,q,c=navy,w=1.65,gap=False,dash=False):
    if gap:line(p,q,white,w+3.6)
    a.saveState();a.setLineCap(1);a.setStrokeColor(col(c))
    if dash:a.setDash(4,3)
    a.setLineWidth(w);a.line(*p,*q);a.restoreState()
def label(p,v,c=navy,size=12,bold=True):
    a.setFont('Helvetica-Bold' if bold else 'Helvetica',size);a.setFillColor(col(c))
    a.drawCentredString(p[0],p[1]-size*.34,str(v))
def node(p,n,c=teal,r=9):
    a.setFillColor(col(white));a.setStrokeColor(col(c));a.setLineWidth(1.65)
    a.circle(*p,r,stroke=1,fill=1);label(p,n,c,11.8)
def ring(c,r,k,start):
    return [(c[0]+r*cos(start-2*pi*i/k),c[1]+r*sin(start-2*pi*i/k)) for i in range(k)]
def frame(f,h,n):
    global a
    a=canvas.Canvas(f+'.pdf',pagesize=(508,h),invariant=1)
    a.setTitle(n);a.setAuthor('Matt Wyatt')
    line((254,10),(254,h-9),'#CBD8DC',.6)
def panels(left,right,h):
    label((125,h-12),left,navy,12.1)
    label((381,h-12),right,navy,12.1)
def box(x,y,w,h):
    a.setFillColor(col(mist));a.setStrokeColor(col(teal));a.setLineWidth(.95)
    a.roundRect(x,y,w,h,7,stroke=1,fill=1)
frame('petersen',226,'Two labellings of the same Petersen graph')
panels('Two pentagons','The eight-cycle and two chords',226)
C=(125,99)
P=dict(enumerate(ring(C,88,5,pi/2)))
P.update(dict(zip([7,8,6,9,5],ring(C,43,5,pi/2))))
edges=[(i,(i+1)%8) for i in range(8)]+[(0,4),(2,6),(1,8),(5,8),(3,9),(7,9),(8,9)]
assert len({frozenset(x) for x in edges})==15
assert all(sum(j in e for e in edges)==3 for j in range(10))
def presentation(P):
    for x,y in edges:
        c=navy if x<8 and y<8 else teal
        if (x,y) in ((0,4),(2,6)):c=rust
        line(P[x],P[y],c,1.8,True)
    for i,p in P.items():node(p,i,teal if i>7 else navy)
presentation(P)
Q=dict(enumerate(ring((381,104),85,8,pi)))
Q.update({8:(363,137),9:(398,76)})
presentation(Q)
a.showPage();a.save()
frame('cases',247,'Two positions for the shared endpoint')
panels('Diagonal label','Column label',247)
pts=ring((125,110),85,8,pi)
names=['a','P','c','Q','b','R','d','S']
for i in range(8):line(pts[i-1],pts[i])
box(80,76,90,68)
for i,x,y in ((1,89,144),(3,161,144),(5,161,76),(7,89,76)):
    line(pts[i],(x,y))
# Route the third zero edge along the exterior of the ring.
outside=[pts[2],(125,211),(13,211),(13,11),(125,11),pts[6]]
for p,q in zip(outside,outside[1:]):line(p,q,rust,2,False,True)
z=(125,110)
for i in [0,4]:line(pts[i],z,rust,2,True,True)
label((125,131),'W',teal,12)
node(z,'z',rust)
for p,n in zip(pts,names):node(p,n,navy)
pts=ring((381,110),86,8,pi)
for i in (0,1,4,5,6,7):line(pts[i-1],pts[i])
box(331,149,100,63)
p0,p1,p2,p3,p4,p5,p6,p7=pts
Y=(346,166);T=(416,166);Z=(381,169);C=(409,195)
line(p1,Y);line(T,p3)
for i in (1,3,5,7):
    x,y=pts[i]
    line((x,y),(381+1.31*(x-381),110+1.31*(y-110)),gray,1.6)
line(p0,Z,rust,2,True,True);line(p4,Z,rust,2,True,True)
line(C,(495,195),rust,2,True,True);line((495,195),(495,11),rust,2,True,True);line((495,11),(381,11),rust,2,True,True);line((381,11),p6,rust,2,True,True)
for p,n in zip(pts,names):
    if n!='c':node(p,n,navy)
label((353,195),'M',teal,12)
for p,n in ((Y,'y'),(T,'t'),(Z,'z'),(C,'c')):node(p,n,rust if n in 'zc' else teal,8)
a.showPage();a.save()
