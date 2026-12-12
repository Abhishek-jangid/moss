# Emits Geometry.swift (shapes, points, colours, shading on the 1000-unit grid) from geom.py.
import sys, geom
K = 1000/900
def n(v): 
    v = v*K; s = f'{v:.1f}'; return s[:-2] if s.endswith('.0') else s
def pt(p): return f'CGPoint(x: {n(p[0])}, y: {n(p[1])})'
def sz(p): return f'CGSize(width: {n(p[0])}, height: {n(p[1])})'
def col(h): return f'Color(hex: 0x{h.upper()})'
def stops(ss): return '[' + ', '.join(f'.init(color: {col(c)}, location: {t})' for t, c in ss) + ']'
def glow(g): (c, r, h, a) = g; return f'Glow(c: {pt(c)}, r: {sz(r)}, color: {col(h)}, opacity: {a})'

out = ['// Generated from the measurements of moss-master.png (900 px), converted to a',
       '// 1000-unit design grid. Edit geom.py and regenerate rather than hand-editing.',
       '', 'import SwiftUI', '', 'enum Geometry {']
for k, v in geom.SHAPES.items():
    if v[0] == 'oval':
        out.append(f'    static let {k} = Oval(c: {pt(v[1])}, r: {sz(v[2])})')
    else:
        out.append(f'    static let {k}: [CGPoint] = [')
        pts = v[1]
        for i in range(0, len(pts), 4):
            out.append('        ' + ', '.join(pt(p) for p in pts[i:i+4]) + ',')
        out.append('    ]')
out.append('    static let scutes = [scute1, scute2, scute3, scute4]')
for k, v in geom.POINTS.items():
    out.append(f'    static let {k} = {pt(v)}')
out.append('    static let designRect = CGRect(origin: designOrigin, size: CGSize(width: designSize.x, height: designSize.y))')
for k, v in geom.SCALARS.items():
    out.append(f'    static let {k}: CGFloat = {n(v)}')
out += ['}', '', '/// Colours sampled from the master, named by role.', 'enum Palette {']
for k, v in geom.COLORS.items():
    out.append(f'    static let {k} = {col(v)}')
out.append('    /// Stage 1: one flat mid tone per part.')
out.append('    enum Flat {')
for k, v in geom.FLAT.items():
    out.append(f'        static let {k} = {col(v)}')
out.append('    }')
out.append('    /// Gradients run top to bottom; glows are soft lights and shades clipped to the part.')
out.append('    enum Shade {')
for k, (yr, ss, gl, rad) in geom.SHADING.items():
    y = f'({n(yr[0])}, {n(yr[1])})' if yr else 'nil'
    out.append(f'        static let {k} = PartShade(span: {y}, stops: {stops(ss)},')
    if rad is None:
        rs = 'nil'
    elif rad[0] == 'abs':
        rs = f'Radial(relative: false, c: {pt(rad[1])}, r: {sz(rad[2])})'
    else:
        rs = f'Radial(relative: true, c: CGPoint(x: {rad[1][0]}, y: {rad[1][1]}), r: CGSize(width: {rad[2][0]}, height: {rad[2][1]}))'
    out.append(f'            glows: [' + ', '.join(glow(g) for g in gl) + f'], radial: {rs})')
pl = geom.PLATE
out.append(f"        static let plate = (color: {col(pl['color'])}, fill: {pl['fill']}, core: {pl['core']}, inset: CGFloat({pl['inset']}))")
rim = geom.RIM
out.append(f"        static let rim = (color: {col(rim['color'])}, opacity: {rim['opacity']}, at: CGPoint(x: {rim['at'][0]}, y: {rim['at'][1]}), r: CGSize(width: {rim['r'][0]}, height: {rim['r'][1]}))")
out += ['    }', '}', '']
open(sys.argv[1] if len(sys.argv) > 1 else 'Moss/Mascot/Geometry.swift', 'w').write('\n'.join(out))
