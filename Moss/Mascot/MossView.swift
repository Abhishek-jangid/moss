import SwiftUI

/// The live mascot: one Canvas in a TimelineView. The rig advances once per frame and
/// returns a Frame; the painter draws it. No image assets, no per-state drawings.
///
/// Touch: drag and his eyes follow your finger; tap his head to hop, his shell to tuck.
/// Hit testing lives here, in the view: the touch is mapped to design space and tested
/// against the head and shell, then the rig gets an event.
struct MossView: View {
    let rig: MossRig
    var showGrid = false
    var interactive = true

    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        GeometryReader { geo in
            TimelineView(.animation) { timeline in
                Canvas { ctx, size in
                    let frame = rig.advance(to: timeline.date)
                    Painter.draw(frame, in: ctx, size: size)
                    if showGrid { GridOverlay.draw(in: ctx, size: size) }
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
        let headShift = CGAffineTransform(translationX: f.headX + f.tuck * Geometry.tuckShift.x,
                                          y: f.headY + f.tuck * Geometry.tuckShift.y - f.lift)
        let head = Path.smooth(Geometry.head).applying(headShift)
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
