# Measures the Image and Code panels of a Simulator screenshot against each other, at the same
# master-pixel points (the same panel finding and mapping as check.swift).
# Usage: python3 Tools/panel.py <screenshot.png> plates|grain|feet
#   plates  each plate's median luminance step across its edge (5 px in vs 5 px out), image vs code
#   grain   fine texture: std of luminance minus its 5x5 local mean, in flat patches, image vs code
#   feet    luminance down each foot's centre line and onto the floor, image vs code
#   region  x0 x1 y0 y1 step: code minus image luminance on a grid, image luminance in brackets
import math, os, sys
sys.path.insert(0, os.path.dirname(__file__))
import fit, geom

shot, mode = sys.argv[1], sys.argv[2]
px, W, H = fit.load(shot)
def isbg(c): return abs(c[0] - 0xf5) < 4 and abs(c[1] - 0xf3) < 4 and abs(c[2] - 0xef) < 4
def runs(y):
    out, start = [], -1
    for x in range(W + 1):
        bg = x < W and isbg(px(x, y))
        if bg and start < 0: start = x
        elif not bg and start >= 0:
            if x - start > W // 5: out.append((start, x))
            start = -1
    return out
top = next(y for y in range(H) if any(r[0] > W // 2 for r in runs(y)))
code = [r for r in runs(top + 45) if r[0] > W // 2][-1]
panels = {'image': (W - code[1], W - code[0]), 'code': code}
D = (105 * 10 / 9, 130 * 10 / 9, 690 * 10 / 9, 600 * 10 / 9)     # designRect, as in geom.py
def at(panel, mx, my):
    x0, x1 = panels[panel]; w = x1 - x0; s = w / D[2]
    return x0 + (mx * 10 / 9 - D[0]) * s, top + (my * 10 / 9 - D[1]) * s
def L(panel, mx, my, k=1):
    x, y = at(panel, mx, my); t = n = 0
    for dx in range(-k, k + 1):
        for dy in range(-k, k + 1):
            r, g, b = px(int(round(x)) + dx, int(round(y)) + dy); t += 0.299 * r + 0.587 * g + 0.114 * b; n += 1
    return t / n

if mode == 'plates':
    for k in ('scute1', 'scute2', 'scute3', 'scute4'):
        poly = fit.outline(k)
        cx = sum(p[0] for p in poly) / len(poly); cy = sum(p[1] for p in poly) / len(poly)
        st = {'image': [], 'code': []}
        for i in range(len(poly)):            # 25/50/75% along each edge: clear of the rounded corners
            (x0, y0), (x1, y1) = poly[i], poly[(i + 1) % len(poly)]
            nx, ny = -(y1 - y0), x1 - x0; ln = math.hypot(nx, ny) or 1; nx /= ln; ny /= ln
            if (cx - x0) * nx + (cy - y0) * ny < 0: nx, ny = -nx, -ny
            for t in (0.25, 0.5, 0.75):
                ex, ey = x0 + (x1 - x0) * t, y0 + (y1 - y0) * t
                for p in st: st[p].append(L(p, ex + nx * 5, ey + ny * 5) - L(p, ex - nx * 5, ey - ny * 5))
        med = {p: sorted(v)[len(v) // 2] for p, v in st.items()}
        print(f"{k}: edge step image {med['image']:+5.1f}  code {med['code']:+5.1f}  ratio {med['code'] / med['image']:.2f}")
elif mode == 'grain':
    for name, (mx, my) in dict(shellTop=(560, 300), shellSide=(690, 470), head=(250, 400), frontFoot=(457, 640)).items():
        out = []
        for p in ('image', 'code'):
            x, y = at(p, mx, my); vals = []
            for yy in range(int(y) - 8, int(y) + 9):
                for xx in range(int(x) - 8, int(x) + 9):
                    c = px(xx, yy); l = 0.299 * c[0] + 0.587 * c[1] + 0.114 * c[2]
                    m = sum(0.299 * px(xx + a, yy + b)[0] + 0.587 * px(xx + a, yy + b)[1] + 0.114 * px(xx + a, yy + b)[2]
                            for a in range(-2, 3) for b in range(-2, 3)) / 25
                    vals.append(l - m)
            out.append((sum(v * v for v in vals) / len(vals)) ** 0.5)
        print(f"{name:10s} grain std  image {out[0]:.2f}  code {out[1]:.2f}")
elif mode == 'feet':
    for name, x, y0, y1 in (('frontFoot', 457, 640, 716), ('backFootL', 295, 650, 694), ('backFootR', 681, 650, 694), ('between', 560, 640, 690)):
        print(name, 'x', x)
        for y in range(y0, y1 + 1, 4):
            a, b = L('image', x, y), L('code', x, y)
            print(f"   y {y}: image {a:5.1f}  code {b:5.1f}  Δ {b - a:+5.1f}")

if mode == 'inner':
    # Each plate's interior (its hexagon shrunk to 70% about the centroid), mean luminance image vs
    # code, and the opacity that would match it: L = base + op * (Lplate - base).
    LP = 0.299 * 0xd6 + 0.587 * 0xfa + 0.114 * 0xe6
    def inside(poly, x, y):
        c = False
        for (x0, y0), (x1, y1) in zip(poly, poly[1:] + poly[:1]):
            if (y0 > y) != (y1 > y) and x < x0 + (y - y0) * (x1 - x0) / (y1 - y0): c = not c
        return c
    for i, k in enumerate(('scute1', 'scute2', 'scute3', 'scute4')):
        poly = geom.SHAPES[k][1]; op = geom.PLATE_OPACITY[i]
        cx = sum(p[0] for p in poly) / len(poly); cy = sum(p[1] for p in poly) / len(poly)
        small = [(cx + (x - cx) * 0.7, cy + (y - cy) * 0.7) for x, y in poly]
        if k == 'scute1': small = [p for p in small]   # its left is behind the head: keep x > 400 below
        pts = [(x, y) for x in range(250, 800, 6) for y in range(240, 560, 6) if inside(small, x, y)
               and not (k == 'scute1' and x < 400)]
        im = sum(L('image', x, y) for x, y in pts) / len(pts); co = sum(L('code', x, y) for x, y in pts) / len(pts)
        new = op + (im - co) * (1 - op) / (LP - co)
        print(f'{k}: interior L image {im:6.1f}  code {co:6.1f}  Δ {co - im:+5.1f}  opacity {op} -> {new:.3f}  ({len(pts)} pts)')

if mode == 'face':
    # Dark blobs (eyes, smile) and light blobs (glints) in the face, image vs code, in master px:
    # bounding box, centre and area of each connected component, sampled every 0.5 master px.
    for name, test in (('dark', lambda l: l < 90), ('glint', lambda l: l > 225)):
        for p in ('image', 'code'):
            pts = {(x, y) for x in range(300, 760) for y in range(740, 1060)
                   if test(L(p, x / 2, y / 2, 0))}
            comps = []
            while pts:
                st = [pts.pop()]; c = []
                while st:
                    q = st.pop(); c.append(q)
                    for d in ((1, 0), (-1, 0), (0, 1), (0, -1)):
                        r = (q[0] + d[0], q[1] + d[1])
                        if r in pts: pts.remove(r); st.append(r)
                if len(c) > 20: comps.append(c)
            for c in sorted(comps, key=lambda c: min(q[0] for q in c)):
                xs = [q[0] / 2 for q in c]; ys = [q[1] / 2 for q in c]
                print(f'{name:5s} {p:5s} x {min(xs):5.1f}-{max(xs):5.1f}  y {min(ys):5.1f}-{max(ys):5.1f}  '
                      f'centre ({sum(xs)/len(xs):5.1f},{sum(ys)/len(ys):5.1f})  area {len(c)/4:6.1f}')

if mode == 'region':
    # region x0 x1 y0 y1 step: code minus image luminance on a grid (master px), image L in brackets
    x0, x1, y0, y1, st = map(int, sys.argv[3:8])
    print('      ' + ''.join(f'{x:>9d}' for x in range(x0, x1 + 1, st)))
    for y in range(y0, y1 + 1, st):
        print(f'y {y:4d}' + ''.join(f'{L("code", x, y, 2) - L("image", x, y, 2):+5.0f}({L("image", x, y, 2):3.0f})'[:9].rjust(9) for x in range(x0, x1 + 1, st)))
