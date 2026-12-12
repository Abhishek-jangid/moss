import SwiftUI

/// A measured ellipse on the design grid: centre and radii.
struct Oval {
    let c: CGPoint
    let r: CGSize
    var rect: CGRect { CGRect(x: c.x - r.width, y: c.y - r.height, width: r.width * 2, height: r.height * 2) }
    var top: CGFloat { c.y - r.height }
    var bottom: CGFloat { c.y + r.height }
    var path: Path { Path(ellipseIn: rect) }

    /// A foot: a ball resting on the floor, cut flat at the bottom with a base half its width.
    /// The ellipse is 1.072× taller and cut where its sides are at 60°, so it fills the oval's box.
    var bunPath: Path {
        let tall = r.height * 1.072
        let ball = Path(ellipseIn: CGRect(x: c.x - r.width, y: c.y + 0.072 * r.height - tall,
                                          width: r.width * 2, height: tall * 2))
        return ball.intersection(Path(CGRect(x: c.x - r.width - 1, y: top - 1,
                                             width: r.width * 2 + 2, height: r.height * 2 + 1)))
    }
}

/// A soft elliptical light or shade, clipped to the part it belongs to.
struct Glow {
    let c: CGPoint
    let r: CGSize
    let color: Color
    let opacity: Double
}

/// How one part is shaded: a top-to-bottom gradient plus soft glows.
struct PartShade {
    /// Gradient start and end on the y axis, or nil to use the part's own top and bottom.
    let span: (CGFloat, CGFloat)?
    let stops: [Gradient.Stop]
    let glows: [Glow]
}

extension Color {
    init(hex: UInt32) {
        self.init(.sRGB,
                  red: Double((hex >> 16) & 0xFF) / 255,
                  green: Double((hex >> 8) & 0xFF) / 255,
                  blue: Double(hex & 0xFF) / 255,
                  opacity: 1)
    }
}

extension Path {
    /// A closed Catmull-Rom curve through measured outline points.
    static func smooth(_ pts: [CGPoint]) -> Path {
        var p = Path()
        let n = pts.count
        guard n > 2 else { return p }
        p.move(to: pts[0])
        for i in 0..<n {
            let p0 = pts[(i - 1 + n) % n], p1 = pts[i], p2 = pts[(i + 1) % n], p3 = pts[(i + 2) % n]
            let c1 = CGPoint(x: p1.x + (p2.x - p0.x) / 6, y: p1.y + (p2.y - p0.y) / 6)
            let c2 = CGPoint(x: p2.x - (p3.x - p1.x) / 6, y: p2.y - (p3.y - p1.y) / 6)
            p.addCurve(to: p2, control1: c1, control2: c2)
        }
        p.closeSubpath()
        return p
    }

    /// A polygon with each corner rounded by a quadratic of the given radius (the shell's plates).
    static func roundedPolygon(_ pts: [CGPoint], radius: CGFloat) -> Path {
        var p = Path()
        let n = pts.count
        guard n > 2 else { return p }
        func toward(_ a: CGPoint, _ b: CGPoint, _ d: CGFloat) -> CGPoint {
            let len = hypot(b.x - a.x, b.y - a.y)
            let k = min(d, len / 2) / max(len, 0.001)
            return CGPoint(x: a.x + (b.x - a.x) * k, y: a.y + (b.y - a.y) * k)
        }
        p.move(to: toward(pts[0], pts[1], radius))
        for i in 1...n {
            let v = pts[i % n], prev = pts[i - 1], next = pts[(i + 1) % n]
            p.addLine(to: toward(v, prev, radius))
            p.addQuadCurve(to: toward(v, next, radius), control: v)
        }
        p.closeSubpath()
        return p
    }

    static func polygon(_ pts: [CGPoint]) -> Path {
        var p = Path()
        p.addLines(pts)
        p.closeSubpath()
        return p
    }
}

/// Maps the design grid into any view size: the designRect is aspect-fitted and centred.
enum DesignSpace {
    static func transform(for size: CGSize) -> CGAffineTransform {
        let d = Geometry.designRect
        let s = min(size.width / d.width, size.height / d.height)
        let tx = (size.width - d.width * s) / 2 - d.minX * s
        let ty = (size.height - d.height * s) / 2 - d.minY * s
        return CGAffineTransform(a: s, b: 0, c: 0, d: s, tx: tx, ty: ty)
    }

    /// View point to design-grid point (for touches).
    static func toDesign(_ p: CGPoint, in size: CGSize) -> CGPoint {
        p.applying(transform(for: size).inverted())
    }

    static var aspect: CGFloat { Geometry.designRect.width / Geometry.designRect.height }
}
