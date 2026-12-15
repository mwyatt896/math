"""Optional. Rebuild the two vector figures with reportlab and TeX Live's Latin Modern."""
import subprocess
from pathlib import Path
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfgen import canvas
from reportlab.lib.colors import HexColor

def kpse(name):
    return subprocess.check_output(["kpsewhich", name], text=True).strip()

def register(name, stem):
    face=pdfmetrics.EmbeddedType1Face(kpse(stem+".afm"), kpse(stem+".pfb"))
    pdfmetrics.registerTypeFace(face)
    pdfmetrics.registerFont(pdfmetrics.Font(name,face.name,"WinAnsiEncoding"))

register("roman","lmr10")
register("italic","lmri10")
register("bold","lmbx10")
base=Path(__file__).resolve().parents[1]
ink="#102F36"
teal="#075D59"
edge="#52656A"
grey="#E4EBEC"
white="#FFFFFF"
def setup(name,h,title):
    global c
    c=canvas.Canvas(str(base/name), pagesize=(440,h), invariant=1)
    c.setTitle(title)
    c.setAuthor("Matt Wyatt")
    c.setLineWidth(1.1)
    c.setLineCap(1)
def line(a,b,stroke=edge):
    c.setStrokeColor(HexColor(stroke))
    c.line(*a,*b)
def label(pt,s,font="italic",size=10.7,color=ink):
    c.setFillColor(HexColor(color))
    c.setFont(font,size)
    c.drawCentredString(pt[0],pt[1]-.32*size,s)
def vertex(pt,s,kind="",r=10):
    c.setStrokeColor(HexColor(teal if kind=="core" else edge))
    c.setFillColor(HexColor({"core":teal,"end":grey}.get(kind,white)))
    c.circle(*pt,r,fill=1,stroke=1)
    label((pt[0]-.5,pt[1]),s,color=white if kind=="core" else ink)
setup("block.pdf",142,"One 15-site block and the three end sites")
pts={"prev":(22,126),"old":(22,88),"next":(417,126),
     "A":(94,126),"B":(213,126),"R":(346,126),"L":(346,88),
     "U":(94,88),"V":(66,53),"C":(213,88),"D":(162,53),"E":(274,53),
     "P":(118,17),"Q":(67,17),"S":(184,17),"T":(221,17),"F":(258,17),"G":(310,17)}
for a,b in "AB BR RL BC CD CE EF EG AU UV DP PQ DS ST".split():
    line(pts[a],pts[b])
for a,b in [("prev","old"),("prev","A"),("R","next")]:
    line(pts[a],pts[b])
for key,pt in pts.items():
    if len(key)==1:
        vertex(pt,key,"core" if key in "ABCD" else "")
    else:
        vertex(pt,{"prev":"R","old":"L","next":"A"}[key],"end")
for x in [51,378]:
    c.setDash(2.5,3.5)
    line((x,70),(x,141),"#AEBEC0")
    c.setDash()
label((381,51),"filled = omitted","roman",9.3,teal)
label((381,35),"grey = end site","roman",9.3,edge)
c.showPage()
c.save()

setup("arms.pdf",124,"Three ways to place repeated and summed letters")
for x in [147,293]:
    c.setLineWidth(.55)
    line((x,8),(x,116),"#C3D3D5")
c.setLineWidth(1.1)
for i,(caption,name,side,child) in enumerate([
    ("Direct leaf","b","z","b"),
    ("Free relay","z","z","z"),
    ("Shared site","b","b + z","b")]):
    x=74+146*i
    label((x,114),caption,"bold",9.8)
    p=(x-44,86)
    a=(x,86)
    s=(x,51)
    l,r=(x-24,16),(x+24,16)
    line(p,a)
    if i==0:
        for dx in (-31,31):
            mid=(x+dx,51)
            line(a,mid)
            for ds in (-15,15):
                end=(x+dx+ds,16)
                line(mid,end)
                vertex(end,child)
            vertex(mid,side,"end")
    else:
        line(a,(x+50,86))
        label((x+40,94),"arm","roman",8.8,edge)
        line(a,s)
        line(s,l)
        line(s,r)
        vertex(s,side,"end",15 if i==2 else 10)
        vertex(l,child)
        vertex(r,child)
    vertex(p,"z","core")
    vertex(a,name)
c.showPage()
c.save()
