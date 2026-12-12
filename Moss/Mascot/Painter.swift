import SwiftUI

/// Draws Moss on the design grid. Stage 2: every part shaded like the master,
/// a top-to-bottom gradient plus soft radial lights and shades clipped to the part,
/// and the face. No outlines: parts meet through wide soft shadows.
enum Painter {
    static func draw(in ctx: GraphicsContext, size: CGSize) {
        var c = ctx
        c.concatenate(DesignSpace.transform(for: size))

        groundShadow(c)
        shaded(c, Geometry.midFoot.path, Palette.Shade.midFoot, top: Geometry.midFoot.top, bottom: Geometry.midFoot.bottom)
        shaded(c, Geometry.body.path, Palette.Shade.body, top: Geometry.body.top, bottom: Geometry.body.bottom)
        backFoot(c, Geometry.backFootL)
        backFoot(c, Geometry.backFootR)
        shell(c)
        let neck = Path.smooth(Geometry.neck)
        shaded(c, neck, Palette.Shade.neck, top: neck.boundingRect.minY, bottom: neck.boundingRect.maxY)
        let head = Path.smooth(Geometry.head)
        shaded(c, head, Palette.Shade.head, top: head.boundingRect.minY, bottom: head.boundingRect.maxY)
        shaded(c, Geometry.frontFoot.path, Palette.Shade.frontFoot, top: Geometry.frontFoot.top, bottom: Geometry.frontFoot.bottom)
        face(c)
    }

    // MARK: Parts

    static func groundShadow(_ c: GraphicsContext) {
        let s = Geometry.shadow
        glow(c, Glow(c: s.c, r: s.r, color: Palette.shadow, opacity: 0.30))
        // Tight contact shadows where each foot meets the floor.
        for f in [Geometry.backFootL, Geometry.backFootR, Geometry.frontFoot] {
            glow(c, Glow(c: CGPoint(x: f.c.x, y: f.c.y + f.r.height * 0.92),
                         r: CGSize(width: f.r.width * 1.05, height: 10),
                         color: Palette.contact, opacity: 0.45))
        }
    }

    static func backFoot(_ c: GraphicsContext, _ f: Oval) {
        let g = Palette.Shade.backFootGlow
        let light = Glow(c: CGPoint(x: f.c.x + f.r.width * g.offset.x, y: f.c.y + f.r.height * g.offset.y),
                         r: CGSize(width: f.r.width * g.scale.width, height: f.r.height * g.scale.height),
                         color: g.color, opacity: g.opacity)
        shaded(c, f.path, Palette.Shade.backFoot, top: f.top, bottom: f.bottom, extra: [light])
    }

    static func shell(_ c: GraphicsContext) {
        let shell = Path.smooth(Geometry.shell)
        shaded(c, shell, Palette.Shade.shell, top: shell.boundingRect.minY, bottom: shell.boundingRect.maxY)
        // The plates: lighter, soft-edged, clipped to the shell.
        var inShell = c
        inShell.clip(to: shell)
        let sg = Palette.Shade.scuteGlow
        for plate in Geometry.scutes {
            let centre = CGPoint(x: plate.map(\.x).reduce(0, +) / CGFloat(plate.count),
                                 y: plate.map(\.y).reduce(0, +) / CGFloat(plate.count))
            var p = inShell
            p.clip(to: Path.smooth(plate))
            glow(p, Glow(c: centre, r: sg.r, color: sg.color, opacity: sg.opacity))
        }
    }

    static func face(_ c: GraphicsContext) {
        c.fill(Geometry.eyeL.path, with: .color(Palette.eye))
        c.fill(Geometry.eyeR.path, with: .color(Palette.eye))
        c.fill(Geometry.glintL.path, with: .color(Palette.glint))
        c.fill(Geometry.glintR.path, with: .color(Palette.glint))

        var smile = Path()
        let a = Geometry.smileA, b = Geometry.smileB, q = Geometry.smileCtrl
        smile.move(to: a)
        smile.addQuadCurve(to: b, control: q)
        c.stroke(smile, with: .color(Palette.eye),
                 style: StrokeStyle(lineWidth: Geometry.smileWidth, lineCap: .round))
    }

    // MARK: Shading helpers

    /// Fills a part with its gradient, then its glows, all clipped to the part.
    static func shaded(_ c: GraphicsContext, _ path: Path, _ shade: PartShade,
                       top: CGFloat, bottom: CGFloat, extra: [Glow] = []) {
        var p = c
        p.clip(to: path)
        let y0 = shade.span?.0 ?? top
        let y1 = shade.span?.1 ?? bottom
        let x = path.boundingRect.midX
        p.fill(path, with: .linearGradient(Gradient(stops: shade.stops),
                                           startPoint: CGPoint(x: x, y: y0),
                                           endPoint: CGPoint(x: x, y: y1)))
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
}
