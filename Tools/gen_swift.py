# Emits Geometry.swift (shapes, points, colours, shading on the 1000-unit grid) from geom.py.
import sys, geom, shading_fit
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
    elif v[0] == 'ball':
        out.append(f'    static let {k} = Oval(c: {pt(v[1])}, r: {sz(v[2])}, exponent: {v[3]})')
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
hs = geom.HEAD_SHADOW
rm = geom.RIM
out.append(f"    static let rim = (color: {col(rm['color'])}, depth: CGFloat({n(rm['depth'])}), opacity: {rm['opacity']}, fadeFrom: {pt(rm['fade'][0])}, fadeTo: {pt(rm['fade'][1])})")
out.append(f'    static let roll = {glow(geom.ROLL)}')
out.append(f"    static let headShadow = (color: {col(hs['color'])}, depth: CGFloat({n(hs['depth'])}), opacity: {hs['opacity']}, fadeFrom: {pt(hs['fade'][0])}, fadeTo: {pt(hs['fade'][1])})")
out.append(f"    static let grainSize = {geom.GRAIN['size']}")
out.append(f"    static let grainOpacity: Double = {geom.GRAIN['opacity']}")
out += ['}', '', '/// Colours sampled from the master, named by role.', 'enum Palette {']
for k, v in geom.COLORS.items():
    out.append(f'    static let {k} = {col(v)}')
out.append('    /// Sphere shading fitted to the master by fit.py: an elliptical radial gradient per part.')
out.append('    enum Shade {')
for k, v in shading_fit.FIT.items():
    if k in ('plate', 'floor'): continue
    out.append(f"        static let {k} = PartShade(c: {pt(v['c'])}, r: {sz(v['r'])}, stops: {stops(v['stops'])}, glows: [{', '.join(glow(g) for g in v['glows'] + geom.GLOWS.get(k, []))}])")
out.append(f"        /// The floor shadow and contact shadows, fitted to the master's paper below Moss.")
out.append(f"        static let floor: [Glow] = [{', '.join(glow(g) for g in shading_fit.FIT['floor']['glows'])}]")
pc = shading_fit.FIT['plate'][0][0]
out.append(f'        /// The plates: one light overlay, each plate evenly, at the opacity in geom.PLATE_OPACITY')
out.append(f'        /// (scute1…4), calibrated in the panel.')
out.append(f'        static let plateColor = {col(pc)}')
out.append(f"        static let plateOpacity: [Double] = {geom.PLATE_OPACITY}")
out += ['    }', '}', '']
open(sys.argv[1] if len(sys.argv) > 1 else 'Moss/Mascot/Geometry.swift', 'w').write('\n'.join(out))
