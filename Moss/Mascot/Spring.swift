import CoreGraphics

/// A damped spring. `response` is seconds per oscillation, as in SwiftUI; `damping` 1 has
/// no bounce. Integrated in fixed sub-steps of at most 1/600 s: one step per frame is
/// unstable for the stiff eye and mouth channels and shows as a twitch between expressions.
struct Spring {
    var value: CGFloat
    var velocity: CGFloat = 0
    var target: CGFloat
    var response: CGFloat
    var damping: CGFloat

    init(_ value: CGFloat, response: CGFloat, damping: CGFloat) {
        self.value = value
        self.target = value
        self.response = response
        self.damping = damping
    }

    mutating func step(_ dt: Double) {
        guard dt > 0 else { return }
        let omega = 2 * .pi / response
        let count = max(1, Int((dt * 600).rounded(.up)))
        let h = CGFloat(dt) / CGFloat(count)
        for _ in 0..<count {
            let force = -omega * omega * (value - target) - 2 * damping * omega * velocity
            velocity += force * h
            value += velocity * h
        }
    }

    /// Events kick the velocity rather than set the value, so motion stays continuous.
    mutating func kick(_ dv: CGFloat) { velocity += dv }
}

/// Every expressive value Moss has, each with its own spring.
enum Channel: Int, CaseIterable {
    case eyeOpen, eyeHappy, lookX, lookY, smile, mouthOpen, blush, headX, headY, tilt, tuck, squash

    /// Tuned by feel: eyes quick and crisp, head soft and a little bouncy, squash very bouncy.
    var tuning: (response: CGFloat, damping: CGFloat) {
        switch self {
        case .eyeOpen, .eyeHappy, .lookX, .lookY: return (0.12, 1)
        case .smile, .mouthOpen: return (0.16, 1)
        case .blush: return (0.5, 1)
        case .headX, .headY, .tilt: return (0.46, 0.56)
        case .tuck: return (0.5, 0.85)
        case .squash: return (0.34, 0.3)
        }
    }

    var rest: CGFloat {
        switch self {
        case .eyeOpen, .smile: return 1
        default: return 0
        }
    }
}
