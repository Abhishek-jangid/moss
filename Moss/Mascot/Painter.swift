import SwiftUI

/// Draws Moss from a Frame. Pure: no state, no clock, no UIKit. The same call draws the
/// live mascot, share cards, widgets and the icon.
///
/// Every part shades like a sphere: a radial gradient fitted to the master (fit.py), clipped to
/// the part, plus soft glows. No outlines; parts meet where their colours already agree.
enum Painter {
    static func draw(_ f: Frame, in ctx: GraphicsContext, size: CGSize) {
        var c = ctx
        c.concatenate(DesignSpace.transform(for: size))

        groundShadow(c)

        shaded(c, Geometry.midFoot.path, Palette.Shade.midFoot)
        shaded(c, Geometry.backFootL.path, Palette.Shade.backFootL)
        shaded(c, Geometry.backFootR.path, Palette.Shade.backFootR)
        shell(c)
        headLayer(c, f)
        shaded(c, Geometry.frontFoot.path, Palette.Shade.frontFoot)
    }

    /// Neck and head, masked once by the shell's front rim, so the head can later slide
    /// into the shell without a seam.
    static func headLayer(_ c: GraphicsContext, _ f: Frame) {
        c.drawLayer { layer in
            layer.clip(to: Path.polygon(Geometry.rimMask))
            shaded(layer, Path.smooth(Geometry.neck), Palette.Shade.neck)
            let head = Path.smooth(Geometry.head)
            shaded(layer, head, Palette.Shade.head)
            var onHead = layer
            onHead.clip(to: head)
            face(onHead, f)
        }
    }

    /// The shell, then its four plates: rounded hexagons (measured outlines), each evenly lighter.
    static func shell(_ c: GraphicsContext) {
        let shell = Path.smooth(Geometry.shell)
        shaded(c, shell, Palette.Shade.shell)
        var inShell = c
        inShell.clip(to: shell)
        headShadow(inShell)
        // Two fills per plate, the second inset by plateSoftness: a soft edge about as wide as the
        // master's (3 px), still definite.
        let colour = Palette.Shade.plateColor
        for (plate, opacity) in zip(Geometry.scutes, Palette.Shade.plateOpacity) {
            let c = CGPoint(x: plate.map(\.x).reduce(0, +) / CGFloat(plate.count),
                            y: plate.map(\.y).reduce(0, +) / CGFloat(plate.count))
            let inset = plate.map { p -> CGPoint in
                let d = hypot(p.x - c.x, p.y - c.y)
                let k = max(0, d - Geometry.plateSoftness) / d
                return CGPoint(x: c.x + (p.x - c.x) * k, y: c.y + (p.y - c.y) * k)
            }
            for outline in [plate, inset] {
                inShell.fill(Path.smooth(outline),
                             with: .color(colour.opacity(opacity / 2)))
            }
        }
    }

    /// A wide soft shadow where the head meets the shell (never a colour step): stacked strokes of
    /// the head's outline, so the shell darkens toward the head's right edge. The head covers the
    /// inner half of every stroke.
    static func headShadow(_ c: GraphicsContext) {
        let hs = Geometry.headShadow
        c.drawLayer { s in
            let head = Path.smooth(Geometry.head)
            let steps = 8
            for i in 1...steps {
                let width = hs.depth * 2 * CGFloat(i) / CGFloat(steps)
                s.stroke(head, with: .color(hs.color.opacity(hs.opacity / Double(steps))), lineWidth: width)
            }
            // Only along the right side: fade out toward the head's top left, softly.
            s.blendMode = .destinationIn
            s.fill(Path(CGRect(x: 0, y: 0, width: 1000, height: 1000)),
                   with: .linearGradient(Gradient(colors: [.clear, .black]), startPoint: hs.fadeFrom, endPoint: hs.fadeTo))
        }
    }

    // MARK: Face

    static func face(_ c: GraphicsContext, _ f: Frame) {
        var c = c
        c.translateBy(x: f.lookX * Geometry.faceLookX, y: f.lookY * Geometry.faceLookY)
        if f.blush > 0.01 {
            for o in [Geometry.blushL, Geometry.blushR] {
                glow(c, Glow(c: o.c, r: CGSize(width: o.r.width * 1.3, height: o.r.height * 1.4),
                             color: Palette.blush, opacity: 0.55 * Double(f.blush)))
            }
        }
        eye(c, Geometry.eyeL, glint: Geometry.glintL, f)
        eye(c, Geometry.eyeR, glint: Geometry.glintR, f)
        mouth(c, f)
    }

    /// Eyes flush with the face: a dark oval, a touch lighter at the top as in the master,
    /// the same catchlight in the same spot in both.
    static func eye(_ c: GraphicsContext, _ e: Oval, glint: Oval, _ f: Frame) {
        let open = max(f.eyeOpen, 0.06)
        let happy = Double(min(max(f.eyeHappy, 0), 1))
        let ovalAlpha = smoothstep(0.12, 0.3, open) * (1 - happy)
        let ink = StrokeStyle(lineWidth: Geometry.smileWidth, lineCap: .round)

        if ovalAlpha > 0.001 {
            let r = CGSize(width: e.r.width, height: e.r.height * open)
            let rect = CGRect(x: e.c.x - r.width, y: e.c.y - r.height, width: r.width * 2, height: r.height * 2)
            var g = c
            g.opacity = ovalAlpha
            g.fill(Path(ellipseIn: rect), with: .linearGradient(
                Gradient(colors: [Palette.eyeTop, Palette.eyeBottom]),
                startPoint: CGPoint(x: e.c.x, y: rect.minY), endPoint: CGPoint(x: e.c.x, y: rect.maxY)))
            // The catchlight rides with the top of the eye and fades as the lid comes down.
            let ga = ovalAlpha * smoothstep(0.45, 0.8, open)
            if ga > 0.001 {
                let gy = e.c.y + (glint.c.y - e.c.y) * open
                c.fill(Path(ellipseIn: CGRect(x: glint.c.x - glint.r.width, y: gy - glint.r.height,
                                              width: glint.r.width * 2, height: glint.r.height * 2)),
                       with: .color(Palette.glint.opacity(ga)))
            }
        }
        // Shut: a soft downward curve.
        let shutAlpha = (1 - smoothstep(0.12, 0.3, open)) * (1 - happy)
        if shutAlpha > 0.001 {
            var p = Path()
            p.move(to: CGPoint(x: e.c.x - e.r.width * 1.1, y: e.c.y))
            p.addQuadCurve(to: CGPoint(x: e.c.x + e.r.width * 1.1, y: e.c.y),
                           control: CGPoint(x: e.c.x, y: e.c.y + e.r.height * 0.45))
            c.stroke(p, with: .color(Palette.eye.opacity(shutAlpha)), style: ink)
        }
        // Happy: an upward arc.
        if happy > 0.001 {
            var p = Path()
            p.move(to: CGPoint(x: e.c.x - e.r.width * 1.15, y: e.c.y + e.r.height * 0.2))
            p.addQuadCurve(to: CGPoint(x: e.c.x + e.r.width * 1.15, y: e.c.y + e.r.height * 0.2),
                           control: CGPoint(x: e.c.x, y: e.c.y - e.r.height * 0.75))
            c.stroke(p, with: .color(Palette.eye.opacity(happy)), style: ink)
        }
    }

    static func mouth(_ c: GraphicsContext, _ f: Frame) {
        let a = Geometry.smileA, b = Geometry.smileB, q = Geometry.smileCtrl
        let mid = CGPoint(x: (a.x + b.x) / 2, y: (a.y + b.y) / 2)
        // smile = 1 puts the control point exactly where the master's is.
        let ctrl = CGPoint(x: mid.x + (q.x - mid.x) * f.smile, y: mid.y + (q.y - mid.y) * f.smile)
        let ink = StrokeStyle(lineWidth: Geometry.smileWidth, lineCap: .round, lineJoin: .round)
        if f.mouthOpen > 0.02 {
            let top = CGPoint(x: mid.x + (q.x - mid.x) * f.smile * 0.25, y: mid.y + (q.y - mid.y) * f.smile * 0.25)
            let bottom = CGPoint(x: ctrl.x, y: ctrl.y + f.mouthOpen * 30)
            var p = Path()
            p.move(to: a)
            p.addQuadCurve(to: b, control: top)
            p.addQuadCurve(to: a, control: bottom)
            p.closeSubpath()
            c.fill(p, with: .color(Palette.eye))
            c.stroke(p, with: .color(Palette.eye), style: ink)
        } else {
            var p = Path()
            p.move(to: a)
            p.addQuadCurve(to: b, control: ctrl)
            c.stroke(p, with: .color(Palette.eye), style: ink)
        }
    }

    static func smoothstep(_ e0: CGFloat, _ e1: CGFloat, _ x: CGFloat) -> Double {
        let t = min(max((x - e0) / (e1 - e0), 0), 1)
        return Double(t * t * (3 - 2 * t))
    }

    /// The floor shadow and contact shadows under the feet, fitted to the master.
    static func groundShadow(_ c: GraphicsContext) {
        for g in Palette.Shade.floor { glow(c, g) }
    }

    /// Fills a part with its fitted radial gradient, then its glows, all clipped to the part.
    static func shaded(_ c: GraphicsContext, _ path: Path, _ shade: PartShade) {
        var p = c
        p.clip(to: path)
        var g = p
        g.translateBy(x: shade.c.x, y: shade.c.y)
        g.scaleBy(x: shade.r.width, y: shade.r.height)
        // Covers the part in the scaled space; the gradient pads past radius 1.
        g.fill(Path(CGRect(x: -4, y: -4, width: 8, height: 8)),
               with: .radialGradient(Gradient(stops: shade.stops), center: .zero, startRadius: 0, endRadius: 1))
        for glow in shade.glows { Self.glow(p, glow) }
        grain(p)
    }

    /// The master's matte grain: a seeded noise tile, one master pixel per noise pixel, overlaid.
    static func grain(_ c: GraphicsContext) {
        var g = c
        g.blendMode = .overlay
        g.opacity = Geometry.grainOpacity
        g.fill(Path(CGRect(x: 0, y: 0, width: 1000, height: 1000)),
               with: .tiledImage(grainTile, origin: .zero, sourceRect: CGRect(x: 0, y: 0, width: 1, height: 1),
                                 scale: 1000 / 900))
    }

    /// Mid-grey noise, roughly Gaussian (sum of four uniforms), from a fixed seed so every
    /// render is the same. Made once.
    static let grainTile: Image = {
        let n = Geometry.grainSize
        var seed: UInt32 = 0x9E3779B9
        func next() -> Int { seed = seed &* 1664525 &+ 1013904223; return Int(seed >> 24) }
        let bytes = (0..<(n * n)).map { _ in UInt8(clamping: (next() + next() + next() + next()) / 4 * 2 - 128 + 0) }
        let cg = CGImage(width: n, height: n, bitsPerComponent: 8, bitsPerPixel: 8, bytesPerRow: n,
                         space: CGColorSpaceCreateDeviceGray(), bitmapInfo: CGBitmapInfo(rawValue: 0),
                         provider: CGDataProvider(data: Data(bytes) as CFData)!, decode: nil,
                         shouldInterpolate: true, intent: .defaultIntent)!
        return Image(decorative: cg, scale: 1)
    }()

    /// A soft elliptical light or shade: a radial gradient from the colour to clear.
    static func glow(_ c: GraphicsContext, _ g: Glow) {
        var p = c
        p.translateBy(x: g.c.x, y: g.c.y)
        p.scaleBy(x: g.r.width, y: g.r.height)
        p.fill(Path(ellipseIn: CGRect(x: -1, y: -1, width: 2, height: 2)),
               with: .radialGradient(Gradient(colors: [g.color.opacity(g.opacity), g.color.opacity(0)]),
                                     center: .zero, startRadius: 0, endRadius: 1))
    }
}
