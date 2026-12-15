"""Generate the geometric illustration in main.tex. Requires ReportLab."""
from pathlib import Path
from reportlab.pdfgen.canvas import Canvas
from reportlab.lib.colors import HexColor

dest = Path(__file__).resolve().parents[1] / 'regions.pdf'
c = Canvas(str(dest), pagesize=(455,214), invariant=1)
c.setTitle("One erased square and a finite-array packing")
c.setAuthor("Matt Wyatt")
def color(v):
    return HexColor("#"+v)
ink = color("203541")
slate = color("94A6A9")
outer = color("EFF3F4")
ring = color("B8E3DE")
loss = color("F2AA6B")
mark = color("27726C")
hot = color("B3470C")
white = color("FFFFFF")
def fill(x,y,w,h,shade):
    c.setFillColor(shade)
    c.rect(x,y,w,h,fill=1,stroke=0)
def centered(x,y,s,size=9,bold=False):
    c.setFillColor(ink)
    c.setFont("Helvetica-Bold" if bold else "Helvetica",size)
    c.drawCentredString(x,y,s)
def line(x,y,a,b,shade=ink,width=1.1):
    c.setStrokeColor(shade)
    c.setLineWidth(width)
    c.line(x,y,a,b)
def square(x,y,d,v,w):
    c.setStrokeColor(v)
    c.setLineWidth(w)
    c.rect(x,y,d,d,stroke=1,fill=0)
for idx in range(2):
    x = 33 + 229*idx
    y = 28
    d = 160
    n = 10 if not idx else 16
    u = d/n
    centered(x+d/2,199,["(a) One repair across four blocks","(b) A packing on a finite array"][idx],10.1,True)
    fill(x,y,d,d,outer)
    def at(i,j):
        return x+j*u, y+(n-1-i)*u
    def patch(i,j,h,v):
        return fill(*at(i+h-1,j), h*u,h*u,v)
    if not idx:
        patch(1,1,7,ring)
        patch(3,3,3,loss)
    else:
        patch(2,2,12,white)
        S = [2,3,4,7,8,9,12,13]
        for i in S:
            for j in S:
                fill(*at(i,j),u,u,mark)
    for t in range(1,n):
        line(x+t*u,y,x+t*u,y+d,slate,0.37)
        line(x,y+t*u,x+d,y+t*u,slate,0.37)
    square(x,y,d,ink,.85)
    if not idx:
        line(x+d/2,y,x+d/2,y+d,ink,1.8)
        line(x,y+d/2,x+d,y+d/2,ink,1.8)
        square(*at(5,3),3*u,hot,1.45)
        legends = [(x+4,loss,"Erased"),(x+71, ring, "Readable ring")]
    else:
        square(*at(13,2),12*u,ink,1.15)
        square(*at(13,11),3*u,hot,2.1)
        legends = [(x-4,mark,"Marked"),(x+67,white,"Last cover")]
    for loc,shade,s in legends:
        fill(loc,6,8,8,shade)
        if shade == white:
            square(loc,6,8,hot,1.4)
        c.setFillColor(ink)
        c.setFont("Helvetica",9.2)
        c.drawString(loc+13,6.6,s)
c.showPage()
c.save()
