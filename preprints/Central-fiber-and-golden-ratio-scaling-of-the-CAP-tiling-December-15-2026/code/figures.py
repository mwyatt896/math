"""Two vector illustrations. Optional dependency: reportlab."""
from reportlab.pdfgen.canvas import Canvas
from reportlab.lib.colors import HexColor as col
from pathlib import Path
from math import sin,cos,pi
root=Path(__file__).resolve().parent.parent
teal=col('#00675F');pm=col('#913F1B');slate=col('#2A3F49')
light=col('#AAC3C7');faint=col('#EBF3F4');sand=col('#F9EDE5')
def text(x,y,s,sz=10,c=slate,font='Helvetica'):
    g.setFillColor(c);g.setFont(font,sz)
    g.drawCentredString(x,y,s)
def line(x,y,t,u,c=slate,w=1):
    g.setStrokeColor(c);g.setLineWidth(w);g.line(x,y,t,u)
def point(x,y,k,i):
    c=teal if k=='H' else pm
    g.setFillColor(c);g.circle(x,y,2.7,stroke=0,fill=1)
    text(x-1,y+(7 if k=='H' else -17),k,11,c,'Times-Italic')
    text(x+5,y+(5 if k=='H' else -19),str(i%6),8,c,'Times-Roman')
g=Canvas(str(root/'partners.pdf'),pagesize=(414,104),invariant=1)
g.setTitle("The three central partner cycles")
for i in range(3):
    x=69+138*i;y=52;d=29
    g.setFillColor(faint);g.rect(x-d,y-d,2*d,2*d,fill=1,stroke=0)
    for j in [-1,1]:
        line(x-d,y+d*j,x+d,y+d*j,teal if j==1 else pm,1.3)
        line(x+d*j,y-d,x+d*j,y+d,slate,1.3)
    for j in [0,1]:
        point(x-d+2*d*j,y+d,'H',i+3*j)
        point(x-d+2*d*j,y-d,'P',i+1+3*j)
g.showPage();g.save()
g=Canvas(str(root/'sectors.pdf'),pagesize=(414,168),invariant=1)
g.setTitle("The central sector and the triangular corner")
def poly(vertices,fill=faint,c=light):
    h=g.beginPath();h.moveTo(*vertices[0])
    for v in vertices[1:]:h.lineTo(*v)
    h.close();g.setFillColor(fill);g.setStrokeColor(c);g.setLineWidth(.8);g.drawPath(h,fill=1,stroke=1)
ph=(1+5**.5)/2;s=ph-1
for x in [98,311]:
    y=83;r=76
    pts=[(x+r*cos(i*pi/3),y+r*sin(i*pi/3)) for i in range(6)]
    poly(pts)
    for v in pts:line(x,y,*v,light,.6)
    if x==98:
        poly([(x,y),pts[2],pts[3]],col('#C3E2DF'),teal)
        for j in range(6):
            a=(2.5-j)*pi/3
            X,Y=x+43*cos(a),y+43*sin(a)
            text(X,Y+2,'H'+str(j),9,teal,'Helvetica-Bold')
            text(X,Y-9,'P'+str((j-2)%6),9,pm,'Helvetica-Bold')
    else:
        C=(x+r*.5*(ph+1)/ph,y+r*(3**.5/2)*s/ph)
        D=(x+r*.5*s/ph,y+r*(3**.5/2)*s/ph)
        poly([(x,y),pts[0],pts[1]],sand,pm)
        poly([D,C,pts[1]],col('#C3E2DF'),teal)
        g.setFillColor(teal);g.circle(*C,2.6,fill=1,stroke=0)
        text(C[0]+10,C[1]+3,"C",10,teal,"Times-Italic")
        text(x+37,y+40,"F0",9,teal,'Helvetica-Bold')
        text(x+38,y+12,"H2, P0",8,pm,'Helvetica-Bold')
    g.setFillColor(slate);g.circle(x,y,1.8,fill=1,stroke=0)
text(98,2,'(a)  Possible labels near zero',10)
text(311,2,'(b)  The vertex of a marker triangle',10)
g.showPage();g.save()

