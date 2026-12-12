import SwiftUI

/// Draws Moss from a Frame. Pure: no state, no clock, no UIKit. The same call draws the
/// live mascot, share cards, widgets and the icon.
///
/// Every part is shaded like the master: a top-to-bottom gradient plus soft radial lights
/// and shades clipped to the part. No outlines; parts meet through wide soft shadows.
enum Painter {
    static func draw(_ f: Frame, in ctx: GraphicsContext, size: CGSize) {
        var c = ctx
        c.concatenate(DesignSpace.transform(for: size))

        groundShadow(c, f)

        // Everything above the floor hops and squashes together, anchored where the feet land.
        var b = c
        let g = Geometry.ground
        b.translateBy(x: 0, y: -f.lift)
        b.translateBy(x: g.x, y: g.y)
        b.scaleBy(x: 1 + f.squash * 0.6, y: 1 - f.squash)
        b.translateBy(x: -g.x, y: -g.y)

        let tuckFeet = 1 - 0.35 * f.tuck
        shaded(b, Geometry.midFoot.path, Palette.Shade.midFoot, top: Geometry.midFoot.top, bottom: Geometry.midFoot.bottom)

        // The breath swells the shell and body a little, from the floor up.
        var breathing = b
        breathing.translateBy(x: 0, y: g.y)
        breathing.scaleBy(x: 1, y: 1 + 0.012 * f.breath)
        breathing.translateBy(x: 0, y: -g.y)
        shaded(breathing, Geometry.body.path, Palette.Shade.body, top: Geometry.body.top, bottom: Geometry.body.bottom)
        backFoot(b, Geometry.backFootL.squeezed(tuckFeet), side: -1)
        backFoot(b, Geometry.backFootR.squeezed(tuckFeet), side: 1)
        shell(breathing, f)
        headLayer(b, f)
        let ff = Geometry.frontFoot.squeezed(tuckFeet)
        shaded(b, ff.path, Palette.Shade.frontFoot, top: ff.top, bottom: ff.bottom)
    }

    // MARK: Parts

    static func groundShadow(_ c: GraphicsContext, _ f: Frame) {
        // The shadow stays on the floor; it shrinks and fades as Moss rises.
        let k = max(0.55, 1 - f.lift / 260)
        let s = Geometry.shadow
        glow(c, Glow(c: s.c, r: CGSize(width: s.r.width * k * (1 + f.squash * 0.6), height: s.r.height * k),
                     color: Palette.shadow, opacity: 0.30 * Double(k)))
        let contact = Double(max(0, 1 - f.lift / 40))
        guard contact > 0 else { return }
        for foot in [Geometry.backFootL, Geometry.backFootR, Geometry.frontFoot] {
            glow(c, Glow(c: CGPoint(x: foot.c.x, y: foot.c.y + foot.r.height * 0.92),
                         r: CGSize(width: foot.r.width * 1.05, height: 10),
                         color: Palette.contact, opacity: 0.45 * contact))
        }
    }

    /// Back feet are dark, with a light rim on their outer edge (bounce light), as in the master.
    static func backFoot(_ c: GraphicsContext, _ f: Oval, side: CGFloat) {
        let rim = Palette.Shade.rim
        let light = Glow(c: CGPoint(x: f.c.x + side * f.r.width * rim.at.x, y: f.c.y + f.r.height * rim.at.y),
                         r: CGSize(width: f.r.width * rim.r.width, height: f.r.height * rim.r.height),
                         color: rim.color, opacity: rim.opacity)
        shaded(c, f.path, Palette.Shade.backFoot, top: f.top, bottom: f.bottom, extra: [light])
    }

    static func shell(_ c: GraphicsContext, _ f: Frame) {
        let shell = Path.smooth(Geometry.shell)
        shaded(c, shell, Palette.Shade.shell, top: shell.boundingRect.minY, bottom: shell.boundingRect.maxY)
        var inShell = c
        inShell.clip(to: shell)
        // The plates: rounded hexagons, evenly lighter, with a slightly lighter core
        // so the edge reads soft but definite, as in the master.
        let pl = Palette.Shade.plate
        for plate in Geometry.scutes {
            inShell.fill(Path.roundedPolygon(plate, radius: Geometry.plateCorner),
                         with: .color(pl.color.opacity(pl.fill)))
            let centre = CGPoint(x: plate.map(\.x).reduce(0, +) / CGFloat(plate.count),
                                 y: plate.map(\.y).reduce(0, +) / CGFloat(plate.count))
            let inner = plate.map { CGPoint(x: centre.x + ($0.x - centre.x) * pl.inset,
                                            y: centre.y + ($0.y - centre.y) * pl.inset) }
            inShell.fill(Path.roundedPolygon(inner, radius: Geometry.plateCorner * pl.inset),
                         with: .color(pl.color.opacity(pl.core)))
        }
        // The opening the head goes into, visible only as the head leaves it.
        if f.tuck > 0.01 {
            glow(inShell, Glow(c: Geometry.shellOpening.c, r: Geometry.shellOpening.r,
                               color: Palette.opening, opacity: 0.5 * Double(min(1, f.tuck * 1.6))))
        }
    }

    /// Neck, head and face move as one, masked once by the shell's front rim,
    /// so the head can slide into the shell without a seam.
    static func headLayer(_ c: GraphicsContext, _ f: Frame) {
        c.drawLayer { layer in
            layer.clip(to: Path.polygon(Geometry.rimMask))
            let pivot = Geometry.headPivot
            layer.translateBy(x: f.headX + f.tuck * Geometry.tuckShift.x,
                              y: f.headY + f.tuck * Geometry.tuckShift.y - 2.5 * f.breath)
            layer.translateBy(x: pivot.x, y: pivot.y)
            layer.rotate(by: .radians(Double(f.tilt)))
            layer.translateBy(x: -pivot.x, y: -pivot.y)

            let neck = Path.smooth(Geometry.neck)
            shaded(layer, neck, Palette.Shade.neck, top: neck.boundingRect.minY, bottom: neck.boundingRect.maxY)
            let head = Path.smooth(Geometry.head)
            shaded(layer, head, Palette.Shade.head, top: head.boundingRect.minY, bottom: head.boundingRect.maxY)
            var onHead = layer
            onHead.clip(to: head)
            face(onHead, f)
        }
    }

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

    static func eye(_ c: GraphicsContext, _ e: Oval, glint: Oval, _ f: Frame) {
        let open = max(f.eyeOpen, 0.06)
        let happy = Double(min(max(f.eyeHappy, 0), 1))
        let ovalAlpha = smoothstep(0.12, 0.3, open) * (1 - happy)
        let ink = StrokeStyle(lineWidth: Geometry.smileWidth, lineCap: .round)

        if ovalAlpha > 0.001 {
            let r = CGSize(width: e.r.width, height: e.r.height * open)
            let rect = CGRect(x: e.c.x - r.width, y: e.c.y - r.height, width: r.width * 2, height: r.height * 2)
            c.fill(Path(ellipseIn: rect), with: .color(Palette.eye.opacity(ovalAlpha)))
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

    // MARK: Shading helpers

    /// Fills a part with its gradient, then its glows, all clipped to the part.
    static func shaded(_ c: GraphicsContext, _ path: Path, _ shade: PartShade,
                       top: CGFloat, bottom: CGFloat, extra: [Glow] = []) {
        var p = c
        p.clip(to: path)
        let box = path.boundingRect
        if let rad = shade.radial {
            // Sphere shading: an elliptical radial gradient from the lit side.
            let centre = rad.relative
                ? CGPoint(x: box.midX + rad.c.x * box.width / 2, y: box.midY + rad.c.y * box.height / 2)
                : rad.c
            let radii = rad.relative
                ? CGSize(width: rad.r.width * box.width / 2, height: rad.r.height * box.height / 2)
                : rad.r
            var g = p
            g.translateBy(x: centre.x, y: centre.y)
            g.scaleBy(x: radii.width, y: radii.height)
            // Big enough to cover the part in the scaled space; the gradient pads past radius 1.
            g.fill(Path(CGRect(x: -20, y: -20, width: 40, height: 40)),
                   with: .radialGradient(Gradient(stops: shade.stops), center: .zero, startRadius: 0, endRadius: 1))
        } else {
            let y0 = shade.span?.0 ?? top
            let y1 = shade.span?.1 ?? bottom
            p.fill(path, with: .linearGradient(Gradient(stops: shade.stops),
                                               startPoint: CGPoint(x: box.midX, y: y0),
                                               endPoint: CGPoint(x: box.midX, y: y1)))
        }
        for g in shade.glows + extra { glow(p, g) }
    }

    /// A soft elliptical light or shade: a radial gradient from the colour to clear.
    static func glow(_ c: GraphicsContext, _ g: Glow) {
        var p = c
        p.translateBy(x: g.c.x, y: g.c.y)
        p.scaleBy(x: g.r.width, y: g.r.height)
        p.fill(Path(ellipseIn: CGRect(x: -1, y: -1, width: 2, height: 2)),
               with: .radialGradient(Gradient(colors: [g.color.opacity(g.opacity), g.color.opacity(0)]),
                                     center: .zero, startRadius: 0, endRadius: 1))
    }

    static func smoothstep(_ e0: CGFloat, _ e1: CGFloat, _ x: CGFloat) -> Double {
        let t = min(max((x - e0) / (e1 - e0), 0), 1)
        return Double(t * t * (3 - 2 * t))
    }
}

extension Oval {
    /// The same foot, shorter, keeping its top edge: feet draw in as Moss tucks.
    func squeezed(_ k: CGFloat) -> Oval {
        let h = r.height * k
        return Oval(c: CGPoint(x: c.x, y: top + h), r: CGSize(width: r.width, height: h))
    }
}
