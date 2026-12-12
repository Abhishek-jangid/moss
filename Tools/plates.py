# Measures the shell plates' outlines in the master: from each plate's rough centre, a ray every 15
# degrees; the edge is where luminance drops most over 6 px (plates are lighter than the gaps).
# Searches between 0.5x and 1.6x the old outline's radius along the ray. Prints geom.py-ready points.
# Usage: python3 Tools/plates.py
import math, os, sys
sys.path.insert(0, os.path.dirname(__file__))
import fit, geom

px, W, H = fit.load()
def L(x, y):
    t = 0
    for dx in (-1, 0, 1):
        for dy in (-1, 0, 1):
            r, g, b = px(int(x) + dx, int(y) + dy); t += 0.299 * r + 0.587 * g + 0.114 * b
    return t / 9

def ray_hit(poly, cx, cy, a):
    """Distance from (cx, cy) along angle a to the polygon's edge."""
    dx, dy = math.cos(a), math.sin(a); best = None
    for i in range(len(poly)):
        (x0, y0), (x1, y1) = poly[i], poly[(i + 1) % len(poly)]
        ex, ey = x1 - x0, y1 - y0; den = dx * ey - dy * ex
        if abs(den) < 1e-9: continue
        t = ((x0 - cx) * ey - (y0 - cy) * ex) / den; u = ((x0 - cx) * dy - (y0 - cy) * dx) / den
        if t > 0 and 0 <= u <= 1: best = t if best is None else min(best, t)
    return best

for k in ('scute1', 'scute2', 'scute3', 'scute4'):
    poly = geom.SHAPES[k][1]
    cx = sum(p[0] for p in poly) / len(poly); cy = sum(p[1] for p in poly) / len(poly)
    pts = []; strengths = []
    for i in range(24):
        a = 2 * math.pi * i / 24; r0 = ray_hit(poly, cx, cy, a)
        best = None
        for r in range(int(r0 * 0.5), int(r0 * 1.6)):
            x, y = cx + math.cos(a) * r, cy + math.sin(a) * r
            if not (0 < x < W - 2 and 0 < y < H - 2): break
            s = L(cx + math.cos(a) * (r - 3), cy + math.sin(a) * (r - 3)) - L(cx + math.cos(a) * (r + 3), cy + math.sin(a) * (r + 3))
            if best is None or s > best[0]: best = (s, r)
        s, r = best
        pts.append((round(cx + math.cos(a) * r), round(cy + math.sin(a) * r))); strengths.append(round(s, 1))
    print(f"    {k}=('smooth', {pts}),")
    print(f"    # steps: {strengths}")
