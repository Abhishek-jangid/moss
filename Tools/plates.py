# Measures the shell plates' outlines in the master: from each plate's rough centre, a ray every 15
# degrees; the edge is where luminance drops most over 6 px (plates are lighter than the gaps).
# Searches between 0.5x and 1.6x the old outline's radius along the ray. Prints geom.py-ready points.
# Usage: python3 Tools/plates.py        (ray-cast edge points; for smooth outlines)
#        python3 Tools/plates.py hex    (fit the hexagons in geom.py to the master's edges)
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

for k in (('scute1', 'scute2', 'scute3', 'scute4') if len(sys.argv) == 1 else ()):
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

# --- Hexagon fit (run: python3 Tools/plates.py hex) ---------------------------------------------
# For each plate's hexagon in geom.py: along each edge's normal at 25/50/75% of its length, find the
# strongest light-to-dark step (plate is lighter) within +-15 px; move the edge line by the median
# offset; corners are the intersections of neighbouring edge lines.
def fit_hex(poly):
    cx = sum(p[0] for p in poly) / len(poly); cy = sum(p[1] for p in poly) / len(poly)
    lines = []
    for i in range(len(poly)):
        (x0, y0), (x1, y1) = poly[i], poly[(i + 1) % len(poly)]
        ex, ey = x1 - x0, y1 - y0; ln = math.hypot(ex, ey); nx, ny = -ey / ln, ex / ln
        if (cx - x0) * nx + (cy - y0) * ny < 0: nx, ny = -nx, -ny          # inward normal
        offs = []
        for t in (0.25, 0.5, 0.75):
            mx, my = x0 + ex * t, y0 + ey * t; best = None
            for d in range(-15, 16):
                px_, py_ = mx + nx * d, my + ny * d
                s = L(px_ + nx * 3, py_ + ny * 3) - L(px_ - nx * 3, py_ - ny * 3)
                if best is None or s > best[0]: best = (s, d)
            if best[0] > 3: offs.append(best[1])
        d = sorted(offs)[len(offs) // 2] if offs else 0
        lines.append(((x0 + nx * d, y0 + ny * d), (ex, ey), d, len(offs)))
    corners = []
    for i in range(len(lines)):
        (p, u, _, _), (q, v, _, _) = lines[i - 1], lines[i]
        den = u[0] * v[1] - u[1] * v[0]
        t = ((q[0] - p[0]) * v[1] - (q[1] - p[1]) * v[0]) / den
        corners.append((round(p[0] + u[0] * t), round(p[1] + u[1] * t)))
    return corners, [(l[2], l[3]) for l in lines]

if len(sys.argv) > 1 and sys.argv[1] == 'hex':
    for k in ('scute1', 'scute2', 'scute3', 'scute4'):
        c, shifts = fit_hex(geom.SHAPES[k][1])
        print(f"    {k}=('rounded', {c}),   # edge shifts (px, found at n of 3): {shifts}")
