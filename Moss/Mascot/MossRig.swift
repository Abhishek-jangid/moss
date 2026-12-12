import Foundation

/// The rig owns time. Screens never animate Moss directly: they set targets or fire
/// events on the rig, and the view asks it for one Frame per screen frame.
///
/// A plain class on purpose (not observable): it is advanced inside the drawing pass,
/// and changing observable state there would invalidate the view mid-draw.
final class MossRig {
    /// The frame drawn most recently. Readouts read this; they never call `advance`.
    private(set) var lastFrame = Frame.rest
    private(set) var time: Double = 0
    private var lastDate: Date?

    /// Advances the rig's clock to `date` and returns the frame to draw.
    func advance(to date: Date) -> Frame {
        // Clamp: a backgrounded app or a dropped frame must not make the springs leap.
        let dt = lastDate.map { min(max(date.timeIntervalSince($0), 0), 1.0 / 15) } ?? 0
        lastDate = date
        time += dt
        lastFrame = makeFrame()
        return lastFrame
    }

    private func makeFrame() -> Frame {
        Frame.rest
    }
}
