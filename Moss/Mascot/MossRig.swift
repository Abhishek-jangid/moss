import Foundation
import CoreGraphics

/// The rig owns time. Screens never animate Moss directly: they set an expression or fire
/// events on the rig, and the view asks it for one Frame per screen frame.
///
/// A plain class on purpose (not observable): it is advanced inside the drawing pass,
/// and changing observable state there would invalidate the view mid-draw.
final class MossRig {
    /// The frame drawn most recently. Readouts read this; they never call `advance`,
    /// which would run the clock twice per screen frame.
    private(set) var lastFrame = Frame.rest
    private(set) var time: Double = 0
    private(set) var expression: Expression = .idle

    /// Gate check for step 4: switch through every expression on the rig's own clock.
    var cyclesExpressions = false {
        didSet { cycleClock = 0 }
    }

    private var springs: [Spring] = Channel.allCases.map {
        Spring($0.rest, response: $0.tuning.response, damping: $0.tuning.damping)
    }
    private var lastDate: Date?
    private var cycleClock: Double = 0
    private let cyclePeriod: Double = 1.1

    // MARK: Screens call these

    func express(_ e: Expression) {
        expression = e
        for ch in Channel.allCases { springs[ch.rawValue].target = e.target(ch) }
    }

    // MARK: Clock

    /// Advances the rig's clock to `date` and returns the frame to draw.
    func advance(to date: Date) -> Frame {
        // Clamp: a backgrounded app or a dropped frame must not make the springs leap.
        let dt = lastDate.map { min(max(date.timeIntervalSince($0), 0), 1.0 / 15) } ?? 0
        lastDate = date
        time += dt

        if cyclesExpressions {
            cycleClock += dt
            if cycleClock >= cyclePeriod {
                cycleClock -= cyclePeriod
                let all = Expression.allCases
                let next = all[(all.firstIndex(of: expression)! + 1) % all.count]
                express(next)
            }
        }

        for i in springs.indices { springs[i].step(dt) }
        lastFrame = makeFrame()
        return lastFrame
    }

    func value(_ ch: Channel) -> CGFloat { springs[ch.rawValue].value }

    private func makeFrame() -> Frame {
        var f = Frame()
        f.eyeOpen = value(.eyeOpen)
        f.eyeHappy = value(.eyeHappy)
        f.lookX = value(.lookX)
        f.lookY = value(.lookY)
        f.smile = value(.smile)
        f.mouthOpen = max(0, value(.mouthOpen))
        f.blush = max(0, value(.blush))
        f.headX = value(.headX)
        f.headY = value(.headY)
        f.tilt = value(.tilt)
        f.tuck = min(max(value(.tuck), 0), 1.05)
        f.squash = value(.squash)
        return f
    }
}
