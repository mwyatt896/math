"""Optional regeneration of the torus figure. Requires reportlab."""
from pathlib import Path
from reportlab.pdfgen.canvas import Canvas
from reportlab.lib.colors import HexColor
from check import plane, TORUS

pattern = '1234'
centers = [(0, 0)] + next(cs for keys, cs in TORUS.items() if pattern in keys.split())
colors = ['#085C5A', '#456999', '#95512F', '#634983']
size = 13
out = Path(__file__).resolve().parent.parent / "torus.pdf"
page = Canvas(str(out), pagesize=(450, 99), invariant=1)
page.setTitle("A common placement in three quotient fibers")
page.setAuthor("Matt Wyatt")
ink = HexColor('#253C4C')
for t, f in enumerate(plane(tuple(map(int, pattern)))):
    x0 = 11+151*t
    points = {}
    for index, (u, v) in enumerate(centers):
        for a, b in f:
            xy = ((u+a) % 10, (v+b) % 5)
            assert xy not in points
            points[xy] = index
    assert len(points) == 24
    page.setFont('Helvetica-Bold', 9)
    page.setFillColor(ink)
    page.drawCentredString(x0+65, 89, ('Ordinary fiber', 'Fiber at 0', 'Fiber at 6 mod r')[t])
    for x in range(10):
        page.setFont('Helvetica', 7)
        page.setFillColor(ink)
        page.drawCentredString(x0+(x+.5)*size, 5, str(x))
        for y in range(5):
            u, v = x0+x*size, 15+y*size
            if x == 0:
                page.setFont('Helvetica', 7)
                page.setFillColor(ink)
                page.drawRightString(u-3, v+4, str(y))
            i = points.get((x, y))
            page.setFillColor(HexColor('#ECF0F2' if i is None else colors[i]))
            page.rect(u+.35, v+.35, size-.7, size-.7, fill=1, stroke=0)
            if i is not None:
                page.setFillColor(HexColor('#FFFFFF'))
                page.setFont('Helvetica-Bold', 7)
                page.drawCentredString(u+size/2, v+4, str(i))
page.showPage()
page.save()

