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
        shaded(c, Path.smooth(Geometry.backFootL), Palette.Shade.backFootL)
        shaded(c, Path.smooth(Geometry.backFootR), Palette.Shade.backFootR)
        shaded(c, Path.smooth(Geometry.shell), Palette.Shade.shell)
        headLayer(c)
        shaded(c, Path.smooth(Geometry.frontFoot), Palette.Shade.frontFoot)
    }

    /// Neck and head, masked once by the shell's front rim, so the head can later slide
    /// into the shell without a seam.
    static func headLayer(_ c: GraphicsContext) {
        c.drawLayer { layer in
            layer.clip(to: Path.polygon(Geometry.rimMask))
            shaded(layer, Path.smooth(Geometry.neck), Palette.Shade.neck)
            shaded(layer, Path.smooth(Geometry.head), Palette.Shade.head)
        }
    }

    static func groundShadow(_ c: GraphicsContext) {
        glow(c, Glow(c: Geometry.shadow.c, r: Geometry.shadow.r, color: Palette.shadow, opacity: 0.3))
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
