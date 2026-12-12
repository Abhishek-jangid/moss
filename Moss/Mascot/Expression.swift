import CoreGraphics

/// An expression is a set of spring targets, not a drawing. Every pose is the same
/// drawing with different numbers, so Moss cannot drift off-model between poses.
enum Expression: String, CaseIterable, Identifiable {
    case idle, happy, sleepy, curious, reading, sad, surprised

    var id: String { rawValue }

    /// Targets that differ from rest; every other channel goes back to rest.
    var targets: [Channel: CGFloat] {
        switch self {
        case .idle:
            return [:]
        case .happy:
            return [.eyeHappy: 1, .smile: 1.35, .mouthOpen: 0.35, .blush: 0.9, .headY: -8, .tilt: -0.05]
        case .sleepy:
            return [.eyeOpen: 0.14, .smile: 0.4, .headY: 14, .tilt: 0.06, .lookY: 0.4]
        case .curious:
            return [.eyeOpen: 1.12, .lookX: 0.8, .lookY: -0.35, .smile: 0.6, .headX: -12, .tilt: -0.1]
        case .reading:
            return [.lookX: 0.35, .lookY: 0.85, .smile: 0.75, .headY: 8, .tilt: 0.05, .eyeOpen: 0.85]
        case .sad:
            return [.smile: -0.55, .eyeOpen: 0.78, .lookY: 0.55, .headY: 12, .tilt: 0.07]
        case .surprised:
            return [.eyeOpen: 1.28, .smile: 0.2, .mouthOpen: 0.6, .headY: -12]
        }
    }

    func target(_ ch: Channel) -> CGFloat { targets[ch] ?? ch.rest }
}
