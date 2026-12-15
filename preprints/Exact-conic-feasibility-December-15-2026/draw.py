"""Run with ReportLab 4 from this folder to regenerate cone.pdf."""
from reportlab.pdfgen.canvas import Canvas
from reportlab.lib.colors import HexColor as C
from math import exp, log
p = Canvas('cone.pdf', pagesize=(432, 180), invariant=True)
p.setAuthor('Matt Wyatt')
p.setTitle('Trace truncation and a nonclosed projection')
navy, teal, rust, gray, mist = map(C,['#223A4D','#00645C','#A9471F','#90A4A8','#BEE2DA'])
p.setLineCap(1)
def line(x,y,u,v,color=navy,width=1):
    p.setStrokeColor(color)
    p.setLineWidth(width)
    p.line(x,y,u,v)
def text(x,y,s,size=10,color=navy,font='Helvetica',align=0):
    p.setFillColor(color)
    p.setFont(font,size)
    [p.drawString,p.drawCentredString,p.drawRightString][align](x,y,s)
def dot(x,y,filled=True):
    p.setLineWidth(1.35)
    p.setFillColor(teal if filled else C('#FFFFFF'))
    p.setStrokeColor(teal)
    p.circle(x,y,2.8,fill=1)
def path(points,fill=False):
    a=p.beginPath()
    a.moveTo(*points[0])
    for pt in points[1:]:
        a.lineTo(*pt)
    if fill:
        a.close()
    p.setLineWidth(1.45)
    p.setFillColor(mist)
    p.setStrokeColor(teal)
    p.drawPath(a,fill=int(fill),stroke=int(not fill))
def coord(x):
    return 24+32*x,17+32/x
def arc(a,b):
    return [coord(a*exp(log(b/a)*i/256)) for i in range(257)]
text(13,165,"Lift with b = 1",11,navy,"Helvetica-Bold")
line(191,7,191,174,C('#CBD8DC'),.65)
for i in [1,2,3,4]:
    line(24+i*32,17,24+i*32,158,C('#DBE6E8'),.55)
    line(24,17+i*32,165,17+i*32,C('#DBE6E8'),.55)
    text(24+i*32,5,str(i),9,navy,align=1)
    text(17,14+i*32,str(i),9,navy,align=2)
path(arc(.25,4),True)
line(24,17,167,17)
line(24,17,24,158)
text(173,14,'a',12,navy,'Times-Italic')
text(13,154,'c',12,navy,'Times-Italic')
text(17,5,'0',9,navy,align=2)
line(24,153,160,17,rust,1.45)
path(arc(1/4.4,4.4))
dot(*coord(.25))
dot(*coord(4))
text(53,132,'a + c = 17/4',10,rust)
text(60,22,'ac = 1',9,teal)
text(207,165,'Projection onto the a-axis',11,navy,"Helvetica-Bold")
for y,title in [(118,"No trace cap"),(48,"Trace at most 17/4")]:
    text(207,y+23,title,10,navy,"Helvetica-Bold")
    line(217,y,420,y,gray,.9)
    for x,s in [(217,"0"),(377,"4")]:
        line(x,y-3,x,y+3,navy,.75)
        text(x,y-14,s,9,navy,align=1)
    text(425,y-3,'a',11,navy,'Times-Italic')
line(217,118,417,118,teal,2.3)
line(412,121,418,118,teal,1.8)
line(412,115,418,118,teal,1.8)
dot(217,118,False)
text(241,98,'The infimum 0 is excluded.',9.6,teal)
line(227,48,377,48,teal,2.3)
dot(227,48)
dot(377,48)
text(231,34,'1/4',9,teal,align=1)
text(241,13,'Both endpoints are attained.',9.6,teal)
p.showPage()
p.save()
