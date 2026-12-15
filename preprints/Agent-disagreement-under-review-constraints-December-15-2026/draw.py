"""Rebuild the two vector figures. Requires ReportLab 4."""
from reportlab.pdfgen.canvas import Canvas
from reportlab.lib.colors import HexColor

ink, green, blue, muted, pale = map(HexColor, (
    "#162F36", "#075D59", "#C8DFDC", "#465E67", "#D5E0E1"
))


def label(c, x, y, s, size=10, color=ink, align="left", font="Helvetica"):
    c.setFillColor(color)
    c.setFont(font, size)
    {"left": c.drawString, "right": c.drawRightString,
     "center": c.drawCentredString}[align](x, y, s)


def panel():
    c = Canvas("panel.pdf", pagesize=(444, 123), invariant=1)
    label(c, 0, 110, "Which check runs when a case is reviewed?", 10, font="Helvetica-Bold")
    label(c, 443, 110, "Review rate   1%", 9.5, muted, "right")
    for y, title, split, a, b in [(69, "Average", 7, "A   87.5%", "12.5%"),
                                  (28, "Minimax", 4, "A   50%", "B   50%")]:
        label(c, 0, y+9, title, 10)
        x, width = 75, 368
        for j in range(8):
            c.setFillColor(blue if j < split else green)
            c.rect(x+j*width/8, y, width/8, 27, stroke=0, fill=1)
        c.setStrokeColor(HexColor("#FFFFFF"))
        c.setLineWidth(1)
        for j in range(1,8):
            x0 = x+j*width/8
            c.line(x0, y, x0, y+5)
            c.line(x0, y+22, x0, y+27)
        label(c, x+width*split/16, y+10, a, 10, ink, "center","Helvetica-Bold")
        label(c, x+width*(8+split)/16, y+10, b, 9.5, HexColor("#FFFFFF"),
              "center", "Helvetica-Bold")
    label(c, 75, 8, "A    Rerun the test                 B    Compare build identifiers", 9.5, muted)
    c.save()


def branches():
    c = Canvas("tree.pdf", pagesize=(440, 121), invariant=1)
    start, stop, review, left, right = (32,58), (180,98), (180,31), (345,54), (345,9)
    for u, v in [(start,stop),(start,review),(review,left),(review,right)]:
        c.setStrokeColor(muted)
        c.setLineWidth(1.1)
        c.line(*u,*v)
    for (x,y) in [start,stop,review,left,right]:
        c.setFillColor(green)
        c.circle(x,y,3.8,fill=1,stroke=0)
    label(c, 32, 74, "Start", 10, ink, "center", "Helvetica-Bold")
    label(c, 191, 95, "Routine", 10, ink, font="Helvetica-Bold")
    label(c, 180, 12, "Review", 10, ink, "center", "Helvetica-Bold")
    label(c, 356, 51, "Rerun test", 10, ink, font="Helvetica-Bold")
    label(c, 356, 6, "Compare logs", 10, ink, font="Helvetica-Bold")
    for x,y,s in [(92,89,"1/2, 1/2"),(93,25,"1/2, 1/2"),(260,53,"1, 0"),(262,4,"0, 1")]:
        label(c,x,y,s,10,green,"center")
    label(c, 439, 109, "Agent 1, agent 2", 9.5, muted,"right")
    c.save()


if __name__ == "__main__":
    panel()
    branches()
