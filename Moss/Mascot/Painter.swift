import SwiftUI

/// Draws Moss on the design grid. Stage 1: flat silhouettes, one sampled mid tone per part,
/// back to front, to check proportions against the master before any shading.
enum Painter {
    static func draw(in ctx: GraphicsContext, size: CGSize) {
        var c = ctx
        c.concatenate(DesignSpace.transform(for: size))

        c.fill(Geometry.shadow.path, with: .color(Palette.shadow.opacity(0.16)))
        c.fill(Geometry.midFoot.path, with: .color(Palette.Flat.midFoot))
        c.fill(Geometry.body.path, with: .color(Palette.Flat.body))
        c.fill(Geometry.backFootL.path, with: .color(Palette.Flat.backFoot))
        c.fill(Geometry.backFootR.path, with: .color(Palette.Flat.backFoot))
        c.fill(Path.smooth(Geometry.shell), with: .color(Palette.Flat.shell))
        c.fill(Path.smooth(Geometry.neck), with: .color(Palette.Flat.neck))
        c.fill(Path.smooth(Geometry.head), with: .color(Palette.Flat.head))
        c.fill(Geometry.frontFoot.path, with: .color(Palette.Flat.frontFoot))

        // Face placeholders, so the silhouette can be read at a glance.
        c.fill(Geometry.eyeL.path, with: .color(Palette.eye))
        c.fill(Geometry.eyeR.path, with: .color(Palette.eye))
    }
}
