import SwiftUI

/// The live mascot: one Canvas in a TimelineView. The rig advances once per frame and
/// returns a Frame; the painter draws it. No image assets, no per-state drawings.
struct MossView: View {
    let rig: MossRig
    var showGrid = false

    var body: some View {
        TimelineView(.animation) { timeline in
            Canvas { ctx, size in
                let frame = rig.advance(to: timeline.date)
                Painter.draw(frame, in: ctx, size: size)
                if showGrid { GridOverlay.draw(in: ctx, size: size) }
            }
        }
    }
}

/// A still Moss from a Frame: no rig, no clock. Used for share cards, widgets and the icon.
struct MossStill: View {
    var frame: Frame = .rest

    var body: some View {
        Canvas { ctx, size in
            Painter.draw(frame, in: ctx, size: size)
        }
    }

    /// Renders a still to an image, as a share card or widget would.
    @MainActor
    static func image(_ frame: Frame, width: CGFloat, background: Color = Palette.background) -> UIImage? {
        let view = MossStill(frame: frame)
            .frame(width: width, height: width / DesignSpace.aspect)
            .background(background)
        let renderer = ImageRenderer(content: view)
        renderer.scale = 3
        return renderer.uiImage
    }
}
