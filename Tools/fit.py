# Fits each part's sphere shading to the master and writes shading_fit.py (read by gen_swift.py).
# Usage: python3 Tools/fit.py            (from the repo root; needs macOS sips, no other packages)
#
# Model per part: an elliptical radial gradient (centre C, radii R) clipped to the part. For a
# candidate C, R is the smallest ellipse (part's aspect) reaching every visible pixel, so t in [0,1];
# the stops are the master's mean colour in each t bin over the part's *visible* pixels (in front
# parts, plates and the face excluded). C is grid-searched to minimise the within-bin error,
# which is the error the gradient leaves. Residual hot spots are printed for hand-placed glows.
import os, struct, subprocess, sys, tempfile
sys.path.insert(0, os.path.dirname(__file__))
import geom

MASTER = 'Moss/Assets.xcassets/MossMaster.imageset/moss-master.png'
STEP = 3          # sample every 3 master px
BINS = 14
GLOWS = dict(shell=6, head=4, frontFoot=2, backFootL=1, backFootR=1, midFoot=1)   # glows fitted per part

def load(path=MASTER):
    bmp = os.path.join(tempfile.mkdtemp(), 'm.bmp')
    subprocess.run(['sips', '-s', 'format', 'bmp', path, '--out', bmp], check=True, capture_output=True)
    b = open(bmp, 'rb').read()
    off, = struct.unpack_from('<I', b, 10)
    w, h = struct.unpack_from('<ii', b, 18)
    bpp, = struct.unpack_from('<H', b, 28)
    bp = bpp // 8; row = (w * bp + 3) & ~3
    def px(x, y):
        yy = (h - 1 - y) if h > 0 else y
        i = off + yy * row + x * bp
        return (b[i + 2], b[i + 1], b[i])
    return px, w, abs(h)

def smooth(pts, n=16):
    out = []; k = len(pts)
    for i in range(k):
        p0, p1, p2, p3 = pts[(i - 1) % k], pts[i], pts[(i + 1) % k], pts[(i + 2) % k]
        c1 = (p1[0] + (p2[0] - p0[0]) / 6, p1[1] + (p2[1] - p0[1]) / 6)
        c2 = (p2[0] - (p3[0] - p1[0]) / 6, p2[1] - (p3[1] - p1[1]) / 6)
        for j in range(n):
            t = j / n; u = 1 - t
            out.append((u**3 * p1[0] + 3 * u * u * t * c1[0] + 3 * u * t * t * c2[0] + t**3 * p2[0],
                        u**3 * p1[1] + 3 * u * u * t * c1[1] + 3 * u * t * t * c2[1] + t**3 * p2[1]))
    return out

def outline(name):
    import math
    kind, *a = geom.SHAPES[name]
    if kind == 'oval':
        (cx, cy), (rx, ry) = a
        return [(cx + rx * math.cos(2 * math.pi * i / 96), cy + ry * math.sin(2 * math.pi * i / 96)) for i in range(96)]
    if kind == 'ball':
        (cx, cy), (rx, ry), e = a
        def sp(v, k): return math.copysign(abs(v) ** (2 / k), v)
        out = []
        for i in range(96):
            a = 2 * math.pi * i / 96; k = e if math.sin(a) > 0 else 2     # superellipse below, ellipse above
            out.append((cx + rx * sp(math.cos(a), k), cy + ry * sp(math.sin(a), k)))
        return out
    if kind == 'smooth': return smooth(a[0])
    return list(a[0])

def mask(poly):
    """Set of sampled (x, y) inside poly, by scanline."""
    s = set()
    ys = [p[1] for p in poly]
    for y in range(int(min(ys)) // STEP * STEP, int(max(ys)) + 1, STEP):
        xs = []
        for i in range(len(poly)):
            (x0, y0), (x1, y1) = poly[i], poly[(i + 1) % len(poly)]
            if (y0 <= y < y1) or (y1 <= y < y0):
                xs.append(x0 + (y - y0) * (x1 - x0) / (y1 - y0))
        xs.sort()
        for a, b in zip(xs[0::2], xs[1::2]):
            for x in range((int(a) // STEP + 1) * STEP, int(b) + 1, STEP):
                s.add((x, y))
    return s

def fit(name, pts, px):
    poly = outline(name)
    bx0, bx1 = min(p[0] for p in poly), max(p[0] for p in poly)
    by0, by1 = min(p[1] for p in poly), max(p[1] for p in poly)
    hw, hh = (bx1 - bx0) / 2, (by1 - by0) / 2
    cols = [px(x, y) for x, y in pts]
    best = None
    # The master is lit from the upper left: light centres stay in the part's upper-left quadrant
    # (or beyond it). Unconstrained, the fit chose centres below or right that matched the numbers
    # but read wrong side by side.
    for i in range(-8, 9):
        for j in range(-8, 9):
            cx, cy = bx0 + hw * i / 8, by0 + hh * j / 8
            ds = [(((x - cx) / hw) ** 2 + ((y - cy) / hh) ** 2) ** 0.5 for x, y in pts]
            dmax = max(ds) or 1
            bins = [[0, 0, 0, 0, 0] for _ in range(BINS)]
            for d, c in zip(ds, cols):
                b = bins[min(BINS - 1, int(d / dmax * BINS))]
                b[0] += 1; b[1] += c[0]; b[2] += c[1]; b[3] += c[2]; b[4] += c[0]**2 + c[1]**2 + c[2]**2
            err = sum(b[4] - (b[1]**2 + b[2]**2 + b[3]**2) / b[0] for b in bins if b[0])
            if best is None or err < best[0]:
                best = (err, cx, cy, dmax, bins)
    err, cx, cy, dmax, bins = best
    stops = [((k + 0.5) / BINS, '%02x%02x%02x' % tuple(round(b[i] / b[0]) for i in (1, 2, 3)))
             for k, b in enumerate(bins) if b[0] >= 1]
    if len(stops) == 1: stops = [(0.0, stops[0][1]), (1.0, stops[0][1])]   # an empty gradient draws nothing
    assert len(stops) >= 2, name
    rms = (err / len(pts) / 3) ** 0.5
    res = dict(c=(round(cx, 1), round(cy, 1)), r=(round(hw * dmax, 1), round(hh * dmax, 1)), stops=stops, glows=[])
    return res, rms

def gradient_at(res, x, y):
    (cx, cy), (rx, ry) = res['c'], res['r']
    t = (((x - cx) / rx) ** 2 + ((y - cy) / ry) ** 2) ** 0.5
    st = [(l, tuple(int(h[i:i + 2], 16) for i in (0, 2, 4))) for l, h in res['stops']]
    if t <= st[0][0]: return st[0][1]
    for (l0, c0), (l1, c1) in zip(st, st[1:]):
        if t <= l1:
            k = (t - l0) / (l1 - l0); return tuple(c0[i] + (c1[i] - c0[i]) * k for i in range(3))
    return st[-1][1]

def model_at(res, x, y, glows=True):
    c = gradient_at(res, x, y)
    if not glows: return c
    for (gx, gy), (rx, ry), h, op in res['glows']:
        d = (((x - gx) / rx) ** 2 + ((y - gy) / ry) ** 2) ** 0.5
        if d < 1:
            col = [int(h[i:i + 2], 16) for i in (0, 2, 4)]
            c = tuple(c[i] + op * (1 - d) * (col[i] - c[i]) for i in range(3))
    return c

PLATE_COLOR = (0xd6, 0xfa, 0xe6)   # the master's lightest plate tone; opacity comes from each plate's edge

def plate_step(poly, px, is_moss, d=5):
    """A plate's opacity from its edge in the master: mean luminance step from 5 px outside to 5 px
    inside, every ~10 px along the edge (paper and hidden edges skipped), as an overlay opacity."""
    import math
    L = lambda c: 0.299 * c[0] + 0.587 * c[1] + 0.114 * c[2]
    cx = sum(p[0] for p in poly) / len(poly); cy = sum(p[1] for p in poly) / len(poly)
    steps, outs = [], []
    for i in range(len(poly)):
        (x0, y0), (x1, y1) = poly[i], poly[(i + 1) % len(poly)]
        n = max(1, int(math.hypot(x1 - x0, y1 - y0) / 10))
        for j in range(n):
            t = (j + 0.5) / n; x = x0 + (x1 - x0) * t; y = y0 + (y1 - y0) * t
            nx, ny = -(y1 - y0), x1 - x0; ln = math.hypot(nx, ny); nx /= ln; ny /= ln
            if (cx - x) * nx + (cy - y) * ny < 0: nx, ny = -nx, -ny        # point the normal inwards
            pi = (round(x + nx * d), round(y + ny * d)); po = (round(x - nx * d), round(y - ny * d))
            if not (is_moss(*pi) and is_moss(*po)): continue
            steps.append(L(px(*pi)) - L(px(*po))); outs.append(px(*po))
    step = sorted(steps)[len(steps) // 2]                                # median: robust to the head's edge
    out = tuple(sum(c[k] for c in outs) / len(outs) for k in range(3))
    return '%02x%02x%02x' % PLATE_COLOR, round(max(0.0, step / (L(PLATE_COLOR) - L(out))), 3), len(steps), round(step, 1)

def solve4(A, b):
    n = 4; M = [A[i][:] + [b[i]] for i in range(n)]
    for i in range(n):
        piv = max(range(i, n), key=lambda r: abs(M[r][i]))
        if abs(M[piv][i]) < 1e-9: return None
        M[i], M[piv] = M[piv], M[i]
        for r in range(n):
            if r != i:
                f = M[r][i] / M[i][i]
                M[r] = [M[r][k] - f * M[i][k] for k in range(n + 1)]
    return [M[i][n] / M[i][i] for i in range(n)]

def add_glows(res, pts, px, count, overlay=None, radii=(30, 50, 80, 120, 180), aspects=(0.5, 1.0, 1.8), grid=24):
    """Greedy soft glows on the residual: colour and opacity by least squares per candidate."""
    T = [px(x, y) for x, y in pts]
    B = [gradient_at(res, x, y) for x, y in pts]
    if overlay:   # (colour, opacity) per pixel or None: the plates, already part of the model
        for i, o in enumerate(overlay(pts)):
            if o: B[i] = tuple(B[i][c] + o[1] * (o[0][c] - B[i][c]) for c in range(3))
    xs = [p[0] for p in pts]; ys = [p[1] for p in pts]
    for _ in range(count):
        best = None
        for cx in range(int(min(xs)) - 20, int(max(xs)) + 21, grid):
            for cy in range(int(min(ys)) - 20, int(max(ys)) + 21, grid):
                for rx in radii:
                    for asp in aspects:
                        ry = rx * asp
                        A = [[0.0] * 4 for _ in range(4)]; bb = [0.0] * 4; idx = []
                        for i, (x, y) in enumerate(pts):
                            if abs(x - cx) >= rx or abs(y - cy) >= ry: continue
                            d = (((x - cx) / rx) ** 2 + ((y - cy) / ry) ** 2) ** 0.5
                            if d >= 1: continue
                            w = 1 - d; idx.append((i, w))
                            for c in range(3):
                                row = [0.0, 0.0, 0.0, -w * B[i][c]]; row[c] = w
                                r = T[i][c] - B[i][c]
                                for a in range(4):
                                    bb[a] += row[a] * r
                                    for k in range(4): A[a][k] += row[a] * row[k]
                        if len(idx) < 12: continue
                        sol = solve4(A, bb)
                        if not sol or not (0.04 < sol[3] <= 1): continue
                        op = sol[3]; col = [min(255, max(0, v / op)) for v in sol[:3]]
                        gain = 0.0
                        for i, w in idx:
                            for c in range(3):
                                new = B[i][c] + op * w * (col[c] - B[i][c])
                                gain += (T[i][c] - B[i][c]) ** 2 - (T[i][c] - new) ** 2
                        if best is None or gain > best[0]: best = (gain, cx, cy, rx, ry, op, col)
        if not best or best[0] <= 0: break
        gain, cx, cy, rx, ry, op, col = best
        for i, (x, y) in enumerate(pts):
            d = (((x - cx) / rx) ** 2 + ((y - cy) / ry) ** 2) ** 0.5
            if d < 1: B[i] = tuple(B[i][c] + op * (1 - d) * (col[c] - B[i][c]) for c in range(3))
        res['glows'].append(((cx, cy), (rx, ry), '%02x%02x%02x' % tuple(round(v) for v in col), round(op, 3)))
    rms = (sum((T[i][c] - B[i][c]) ** 2 for i in range(len(pts)) for c in range(3)) / len(pts) / 3) ** 0.5
    return rms

SCUTES = ('scute1', 'scute2', 'scute3', 'scute4')

# `fit.py head` refits only the named parts and keeps the rest (and plates, floor) from shading_fit.py.
ONLY = sys.argv[1:]

def main():
    from shading_fit import FIT as OLD
    px, W, H = load()
    def is_moss(x, y):
        r, g, b = px(x, y); return g - r > 20 or 0.299 * r + 0.587 * g + 0.114 * b < 90
    def is_face(x, y):
        r, g, b = px(x, y); return 0.299 * r + 0.587 * g + 0.114 * b < 110 or (r > 200 and g > 200 and b > 200 and abs(r - g) < 15)
    m = {k: mask(outline(k)) for k in geom.SHAPES if k not in ('shadow', 'shellOpening')}
    rim = m['rimMask']
    plates = set().union(*(m[k] for k in ('scute1', 'scute2', 'scute3', 'scute4')))
    # Draw order back to front; visible = own mask minus everything drawn later.
    order = ['midFoot', 'backFootL', 'backFootR', 'shell', 'head', 'frontFoot']
    own = dict(m); own['head'] = m['head'] & rim
    later = {}
    acc = set()
    for k in reversed(order):
        later[k] = set(acc); acc |= own[k]
    out = {}
    for k in order:
        if ONLY and k not in ONLY: out[k] = OLD[k]; continue
        # Keep off the silhouette too: edge pixels are blended with the paper. The feet keep a smaller
        # margin: their dark bottoms, right at the floor, are what makes them read as balls.
        e = 2 if 'Foot' in k else 5
        vis = [p for p in own[k] - later[k]
               if all(is_moss(min(W - 1, p[0] + dx), min(H - 1, p[1] + dy)) for dx in (-e, 0, e) for dy in (-e, 0, e))]
        # Leave a 2-sample margin from in-front parts so anti-aliased edges don't bias the fit.
        vis = [p for p in vis if not any((p[0] + dx, p[1] + dy) in later[k] for dx in (-6, 0, 6) for dy in (-6, 0, 6))]
        if k == 'shell': vis = [p for p in vis if p not in plates]
        if k == 'head': vis = [p for p in vis if not is_face(*p)]
        res, rms = fit(k, vis, px)
        n = GLOWS.get(k, 0)
        overlay = None
        if k == 'shell':
            # Plates first against the bare gradient; glows are then fitted over gaps *and* plates with
            # the plates in the model, so the glows can't soak up the plates' light; then plates again.
            ops = [plate_step(geom.SHAPES[s_][1], px, is_moss)[1] * g for s_, g in zip(SCUTES, geom.PLATE_GAIN)]
            col = PLATE_COLOR
            owner = {p: ops[i] for i, s_ in enumerate(SCUTES) for p in m[s_]}
            vis = vis + [p for p in plates if p not in later[k] and is_moss(*p) and all(
                is_moss(min(W - 1, p[0] + dx), min(H - 1, p[1] + dy)) for dx in (-5, 0, 5) for dy in (-5, 0, 5))]
            overlay = lambda pts: [((col), owner[p]) if p in owner else None for p in pts]
        grms = add_glows(res, vis[::2] if len(vis) > 3000 else vis, px, n, overlay) if n else rms
        out[k] = res
        print(f'{k:10s} {len(vis):5d} px  centre {res["c"]}  radii {res["r"]}  rms {rms:.1f} -> {grms:.1f} with {len(res["glows"])} glows')
    if ONLY:
        out['plate'], out['floor'] = OLD['plate'], OLD['floor']
        return write(out)
    out['plate'] = []
    for k in SCUTES:
        h, op, n, step = plate_step(geom.SHAPES[k][1], px, is_moss)
        g = geom.PLATE_GAIN[SCUTES.index(k)]
        out['plate'].append((h, round(op * g, 3)))
        print(f'{k:10s} edge step {step:+.1f} L over {n} edge points -> overlay #{h} at {op} x gain {g}')
    # The floor: soft glows on the master's paper below Moss, over plain paper (a flat gradient).
    floor = [(x, y) for y in range(630, 735, STEP) for x in range(150, 800, STEP)
             if not is_moss(x, y) and all(not is_moss(x + dx, y + dy) for dx in (-4, 0, 4) for dy in (-4, 0, 4))]
    paper = dict(c=(0, 0), r=(1, 1), stops=[(0.0, geom.COLORS['background']), (1.0, geom.COLORS['background'])], glows=[])
    frms = add_glows(paper, floor, px, 6, radii=(15, 40, 80, 160, 260, 340), aspects=(0.12, 0.2, 0.35, 0.6), grid=20)
    out['floor'] = paper
    print(f'floor      {len(floor):5d} px  rms -> {frms:.1f} with {len(paper["glows"])} glows')
    write(out)

def write(out):
    with open('Tools/shading_fit.py', 'w') as f:
        f.write('# Generated by fit.py from the master and geom.py. Do not edit; refit instead.\n')
        f.write('FIT = ' + repr(out) + '\n')
    print('wrote Tools/shading_fit.py')

if __name__ == '__main__':
    main()
