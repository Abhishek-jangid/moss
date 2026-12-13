import SwiftUI

/// The live mascot: one Canvas in a TimelineView. The rig advances once per frame and
/// returns a Frame; the painter draws it. No image assets, no per-state drawings.
///
/// Touch: drag and his eyes follow your finger; tap his head to hop, his shell to tuck.
/// Hit testing lives here, in the view: the touch is mapped to design space and tested
/// against the head and shell, then the rig gets an event.
struct MossView: View {
    let rig: MossRig
    var interactive = true

    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.mossColors) private var colors
    @Environment(\.self) private var env

    var body: some View {
        // Recoloured once per change, not per frame.
        let palette = MossPalette(colors, in: env)
        return GeometryReader { geo in
            TimelineView(.animation) { timeline in
                Canvas { ctx, size in
                    let frame = rig.advance(to: timeline.date)
                    Painter.draw(frame, in: ctx, size: size, palette: palette)
                }
            }
            .contentShape(Rectangle())
            .gesture(touch(in: geo.size), including: interactive ? .all : .subviews)
        }
        .onAppear { rig.reduceMotion = reduceMotion }
        .onChange(of: reduceMotion) { _, on in rig.reduceMotion = on }
        .accessibilityElement()
        .accessibilityLabel("Moss, a mint tortoise")
        .accessibilityAddTraits(.isButton)
        .accessibilityHint("Hops when activated")
        .accessibilityAction { rig.hop() }
    }

    private func touch(in size: CGSize) -> some Gesture {
        DragGesture(minimumDistance: 0)
            .onChanged { v in
                rig.lookAt(DesignSpace.toDesign(v.location, in: size))
            }
            .onEnded { v in
                rig.lookAt(nil)
                let moved = hypot(v.translation.width, v.translation.height)
                guard moved < 12 else { return }
                tap(at: DesignSpace.toDesign(v.location, in: size))
            }
    }

    private func tap(at p: CGPoint) {
        let f = rig.lastFrame
        // The head is wherever the last frame put it.
        let head = Path.smooth(Geometry.head).applying(Painter.headTransform(f))
            .applying(CGAffineTransform(translationX: 0, y: -f.lift))
        let shell = Path.smooth(Geometry.shell).applying(CGAffineTransform(translationX: 0, y: -f.lift))
        if head.contains(p) && f.tuck < 0.5 {
            rig.hop()
        } else if shell.contains(p) {
            rig.tuck()
        } else if Geometry.designRect.contains(p) {
            rig.hop()
        }
    }
}

/// A still Moss from a Frame: no rig, no clock. Used for share cards, widgets and the icon.
struct MossStill: View {
    var frame: Frame = .rest
    @Environment(\.mossColors) private var colors
    @Environment(\.self) private var env

    var body: some View {
        let palette = MossPalette(colors, in: env)
        return Canvas { ctx, size in
            Painter.draw(frame, in: ctx, size: size, palette: palette)
        }
    }

    /// Renders a still to an image, as a share card or widget would.
    @MainActor
    /// The renderer has no surrounding environment, so the colours are passed in.
    static func image(_ frame: Frame, width: CGFloat, background: Color = Palette.background,
                      colors: MossColors = MossColors()) -> UIImage? {
        let view = MossStill(frame: frame)
            .frame(width: width, height: width / DesignSpace.aspect)
            .background(background)
            .environment(\.mossColors, colors)
        let renderer = ImageRenderer(content: view)
        renderer.scale = 3
        return renderer.uiImage
    }
}
