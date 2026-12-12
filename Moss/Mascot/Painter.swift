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
        let g = Geometry.ground

        // The floor shadow stays on the floor: in a hop it shrinks and fades.
        var floor = c
        let away = min(max(f.lift / 260, 0), 0.6)
        floor.opacity = Double(1 - away)
        floor.translateBy(x: g.x, y: g.y)
        floor.scaleBy(x: 1 - away * 0.6, y: 1 - away * 0.6)
        floor.translateBy(x: -g.x, y: -g.y)
        groundShadow(floor)

        // The whole figure: lifted by the hop, squashed (>0) or stretched (<0) from the floor, volume kept.
        var fig = c
        fig.translateBy(x: g.x, y: g.y - f.lift)
        fig.scaleBy(x: 1 + 0.5 * f.squash, y: 1 - f.squash)
        fig.translateBy(x: -g.x, y: -g.y)

        shaded(fig, Path.smooth(Geometry.midFoot), Palette.Shade.midFoot)
        shaded(fig, Path.smooth(Geometry.backFootL), Palette.Shade.backFootL)
        shaded(fig, Path.smooth(Geometry.backFootR), Palette.Shade.backFootR)
        // Breathing: shell and head swell up from the floor (volume kept), the head bobs a little
        // more; the feet stay planted. 1.2% at the peak reads as breath at 40 pt without wobbling.
        var body = fig
        let b = f.breath
        body.translateBy(x: g.x, y: g.y)
        body.scaleBy(x: 1 - 0.004 * b, y: 1 + 0.012 * b)
        body.translateBy(x: -g.x, y: -g.y)
        var leaned = body
        leaned.concatenate(lean(f))
        shell(leaned, tuck: f.tuck)
        var head = body
        head.translateBy(x: 0, y: -2.5 * b)
        headLayer(head, f)
        if f.tuckStyle == .hunker { hunkerLip(body, f) }
        shaded(fig, Geometry.frontFoot.path, Palette.Shade.frontFoot)
    }

    /// Head and neck, one part, masked once by the shell's front rim, so the head slides into the
    /// shell without a seam: the mask stays put while the head moves (pose, tilt, tuck) inside it.
    /// Right of neckFadeFrom the neck fades out into the shell's base.
    ///
    /// Tucking never cuts a hole or slot in the shell: the head moves into the body by one of three
    /// styles (TuckStyle), all drawn from the same tuck value.
    static func headLayer(_ c: GraphicsContext, _ f: Frame) {
        head(c, f, mask: Path.polygon(Geometry.rimMask), blend: f.tuckStyle == .blend ? f.tuck : 0)
    }

    /// The head's transform for a frame: pose and tilt about the neck, then the tuck by style.
    static func headTransform(_ f: Frame) -> CGAffineTransform {
        let p = Geometry.headPivot
        let pose = CGAffineTransform(translationX: -p.x, y: -p.y).rotated(by: f.tilt)
            .concatenating(CGAffineTransform(translationX: p.x + f.headX, y: p.y + f.headY))
        let t = f.tuck
        let (anchor, k, shift): (CGPoint, CGFloat, CGPoint) = switch f.tuckStyle {
        case .neck: (p, 1 - 0.4 * t, Geometry.tuckNeck)
        case .hunker: (p, 1 - 0.2 * t, Geometry.tuckHunker)
        case .blend: (Geometry.neckFadeFrom, 1 - 0.75 * t, .zero)   // into where the neck meets the body
        }
        return pose
            .concatenating(CGAffineTransform(translationX: -anchor.x, y: -anchor.y))
            .concatenating(CGAffineTransform(scaleX: k, y: k))
            .concatenating(CGAffineTransform(translationX: anchor.x + shift.x * t, y: anchor.y + shift.y * t))
    }

    /// Style B: the shell leans forward and down about its back-right foot as he tucks.
    static func lean(_ f: Frame) -> CGAffineTransform {
        guard f.tuckStyle == .hunker, f.tuck > 0 else { return .identity }
        let a = Geometry.lean, t = f.tuck
        return CGAffineTransform(translationX: -a.x, y: -a.y).rotated(by: -0.05 * t)
            .concatenating(CGAffineTransform(translationX: a.x + Geometry.leanShift.x * t, y: a.y + Geometry.leanShift.y * t))
    }

    /// Style B: the leaned shell drawn again over the head, inside the lip oval (grown from its centre
    /// by tuck), so the shell's front edge comes down over the head. Over the shell itself it draws
    /// the same pixels. A soft shadow falls on the head under the lip.
    static func hunkerLip(_ c: GraphicsContext, _ f: Frame) {
        let t = f.tuck
        guard t > 0.001 else { return }
        let o = Geometry.hunkerLip
        let lip = Path(ellipseIn: CGRect(x: o.c.x - o.r.width * t, y: o.c.y - o.r.height * t,
                                         width: 2 * o.r.width * t, height: 2 * o.r.height * t))
        var flap = c
        flap.clip(to: Path.polygon(Geometry.rimMask))
        flap.clip(to: lip)
        flap.concatenate(lean(f))
        shell(flap, tuck: t)
        var s = c
        s.clip(to: Path.smooth(Geometry.head).applying(headTransform(f)))
        s.clip(to: Path(CGRect(x: -500, y: -500, width: 2000, height: 2000)).subtracting(lip))
        for w in stride(from: 6.0, through: 36.0, by: 6.0) {
            s.stroke(lip, with: .color(Palette.shadow.opacity(0.05)), lineWidth: w)
        }
    }

    /// `blend` (style C) tints the head toward the shell's colour, softens its edge and, at the very
    /// end, fades what is left, so it melts into the body with no edge.
    static func head(_ c: GraphicsContext, _ f: Frame, mask: Path, blend: CGFloat = 0) {
        var o = c
        if blend > 0.001 {
            o.opacity = Double(1 - smoothstep(0.75, 1, blend))
            o.addFilter(.blur(radius: 14 * blend))
        }
        o.drawLayer { layer in
            layer.clip(to: mask)
            layer.concatenate(headTransform(f))
            let head = Path.smooth(Geometry.head)
            layer.drawLayer { h in
                shaded(h, head, Palette.Shade.head)
                h.blendMode = .destinationOut
                h.fill(Path(CGRect(x: 0, y: 0, width: 1000, height: 1000)),
                       with: .linearGradient(Gradient(colors: [.clear, .black]),
                                             startPoint: Geometry.neckFadeFrom, endPoint: Geometry.neckFadeTo))
            }
            var onHead = layer
            onHead.clip(to: head)
            face(onHead, f)
            if blend > 0.001 {
                onHead.fill(head, with: .color(Palette.blendShell.opacity(0.85 * Double(smoothstep(0.15, 0.9, blend)))))
            }
        }
    }

    /// The shell, then its four plates: rounded hexagons, each evenly lighter.
    static func shell(_ c: GraphicsContext, tuck: CGFloat = 0) {
        let shell = Path.smooth(Geometry.shell)
        shaded(c, shell, Palette.Shade.shell)
        var inShell = c
        inShell.clip(to: shell)
        rimLight(inShell, shell)
        // The head's shadow on the shell leaves with the head: left behind, it outlined a hole.
        inShell.opacity = 1 - smoothstep(0, 0.45, tuck)
        headShadow(inShell)
        inShell.opacity = 1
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
                inShell.fill(Path.roundedPolygon(outline, radius: Geometry.plateCorner),
                             with: .color(colour.opacity(opacity / 2)))
            }
        }
    }

    /// The shell's rim light down its right side: stacked strokes of its outline (half of each falls
    /// outside and is clipped), faded in from the left so it only shows on the right.
    static func rimLight(_ c: GraphicsContext, _ shell: Path) {
        let rim = Geometry.rim
        c.drawLayer { s in
            let steps = 6
            for i in 1...steps {
                s.stroke(shell, with: .color(rim.color.opacity(rim.opacity / Double(steps))),
                         lineWidth: rim.depth * 2 * CGFloat(i) / CGFloat(steps))
            }
            s.blendMode = .destinationIn
            s.fill(Path(CGRect(x: 0, y: 0, width: 1000, height: 1000)),
                   with: .linearGradient(Gradient(colors: [.clear, .black]), startPoint: rim.fadeFrom, endPoint: rim.fadeTo))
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

    /// The smile: a cubic through the master's measured centreline. `smile` scales how far the
    /// controls sit below the line between the ends (1 = the master, 0 flat, < 0 a frown).
    static func mouth(_ c: GraphicsContext, _ f: Frame) {
        let a = Geometry.smileA, b = Geometry.smileB
        func lerpBelow(_ q: CGPoint, _ k: CGFloat) -> CGPoint {
            let t = (q.x - a.x) / (b.x - a.x)
            let base = CGPoint(x: q.x, y: a.y + (b.y - a.y) * t)
            return CGPoint(x: q.x, y: base.y + (q.y - base.y) * k)
        }
        let c1 = lerpBelow(Geometry.smileC1, f.smile), c2 = lerpBelow(Geometry.smileC2, f.smile)
        let ink = StrokeStyle(lineWidth: Geometry.smileWidth, lineCap: .round, lineJoin: .round)
        var p = Path()
        p.move(to: a)
        if f.mouthOpen > 0.02 {
            // Open: the top lip flattens, the bottom drops.
            p.addCurve(to: b, control1: lerpBelow(Geometry.smileC1, f.smile * 0.25), control2: lerpBelow(Geometry.smileC2, f.smile * 0.25))
            p.addCurve(to: a, control1: CGPoint(x: c2.x, y: c2.y + f.mouthOpen * 30), control2: CGPoint(x: c1.x, y: c1.y + f.mouthOpen * 30))
            p.closeSubpath()
            c.fill(p, with: .color(Palette.eye))
        } else {
            p.addCurve(to: b, control1: c1, control2: c2)
        }
        c.stroke(p, with: .color(Palette.eye), style: ink)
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
