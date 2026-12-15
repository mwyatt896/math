"""Run with ReportLab 4 from this folder to regenerate mask.pdf."""
from reportlab.pdfgen.canvas import Canvas
from reportlab.lib.colors import HexColor as C
p=Canvas('mask.pdf',pagesize=(480,133),invariant=True)
p.setAuthor('Matt Wyatt')
p.setTitle('One mask of an affine lookup over four field elements')
navy,teal,rust,gray,mist=map(C,['#223A4D','#00645C','#A9471F','#BED0D1','#EAF4F2'])
def label(x,y,s,size=11,color=navy,font='Helvetica',align=1):
    p.setFont(font,size)
    p.setFillColor(color)
    [p.drawString,p.drawCentredString,p.drawRightString][align](x,y,s)
def elem(x,y,i):
    s=['0','1','a','a+1'][i]
    if i<2:
        label(x,y,s)
    else:
        label(x-(6 if i==3 else 0),y,'α',11.3,navy,'Symbol')
        if i==3:
            label(x+5,y,'+1',10.5)
def cell(x,y,hit,color,w=34):
    p.setLineWidth(.65)
    p.setFillColor(color if hit else mist)
    p.setStrokeColor(color if hit else gray)
    p.roundRect(x-w/2,y-8.1,w,16.2,2,stroke=1,fill=1)
    label(x,y-3.7,str(int(hit)),10.5,C('#FFFFFF') if hit else navy,
          'Helvetica-Bold' if hit else 'Helvetica')
label(81,118,'Address mask',11.5,navy,'Helvetica-Bold')
label(299,118,'Data mask',11.5,navy,'Helvetica-Bold')
label(81,21,'Hits in positions 1 and 3',10)
for j in range(4):
    x=26+36*j
    label(x,82,str(j+1),10)
    cell(x,66,j in (0,2),navy,29)
p.setStrokeColor(gray)
p.setLineWidth(.7)
p.line(170,6,170,127)
label(198,97,'t',12,navy,'Times-Italic')
for j in range(4):
    elem(235+j*43,97,j)
for i,hit in enumerate((1,3,2,0)):
    y=81-21*i
    elem(198,y-3.75,i)
    for j in range(4):
        cell(235+j*43,y,j==hit,teal if i<2 else rust)
for y,t,c in [(70.5,'Observed',teal),(28.5,'Determined',rust)]:
    p.setLineWidth(1.25)
    p.setStrokeColor(c)
    p.line(392,y+17,392,y-17)
    for z in (17,-17):
        p.line(388,y+z,392,y+z)
    label(402,y-3.7,t,11,c,'Helvetica-Bold',0)
p.showPage()
p.save()
