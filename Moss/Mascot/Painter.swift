import SwiftUI

/// Draws Moss from a Frame. Pure: no state, no clock, no UIKit. The same call draws the
/// live mascot, share cards, widgets and the icon.
///
/// Redo, stage 1: the measured silhouette, one flat mid tone per part, back to front.
enum Painter {
    static func draw(_ f: Frame, in ctx: GraphicsContext, size: CGSize) {
        var c = ctx
        c.concatenate(DesignSpace.transform(for: size))

        groundShadow(c)

        c.fill(Geometry.midFoot.path, with: .color(Palette.Flat.midFoot))
        c.fill(Geometry.backFootL.path, with: .color(Palette.Flat.backFoot))
        c.fill(Geometry.backFootR.path, with: .color(Palette.Flat.backFoot))
        c.fill(Path.smooth(Geometry.shell), with: .color(Palette.Flat.shell))
        headLayer(c)
        c.fill(Geometry.frontFoot.path, with: .color(Palette.Flat.frontFoot))
    }

    /// Neck and head, masked once by the shell's front rim, so the head can later slide
    /// into the shell without a seam.
    static func headLayer(_ c: GraphicsContext) {
        c.drawLayer { layer in
            layer.clip(to: Path.polygon(Geometry.rimMask))
            layer.fill(Path.smooth(Geometry.neck), with: .color(Palette.Flat.neck))
            layer.fill(Path.smooth(Geometry.head), with: .color(Palette.Flat.head))
        }
    }

    static func groundShadow(_ c: GraphicsContext) {
        glow(c, Glow(c: Geometry.shadow.c, r: Geometry.shadow.r, color: Palette.shadow, opacity: 0.3))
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
