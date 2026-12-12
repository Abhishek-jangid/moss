import CoreGraphics

/// One frame of Moss: every channel's value, plain data. The painter draws any frame;
/// the rig produces one per screen frame; share cards and widgets build one by hand.
struct Frame: Sendable, Equatable {
    // Face
    var eyeOpen: CGFloat = 1      // 0 shut, 1 as in the master, >1 wide
    var eyeHappy: CGFloat = 0     // 0 ovals, 1 happy "^" arcs
    var lookX: CGFloat = 0        // -1…1, eyes and mouth shift across the face
    var lookY: CGFloat = 0
    var smile: CGFloat = 1        // 1 the master's smile, 0 flat, <0 frown
    var mouthOpen: CGFloat = 0    // 0 closed line, 1 open
    var blush: CGFloat = 0

    // Head and body, in design-grid units and radians
    var headX: CGFloat = 0
    var headY: CGFloat = 0
    var tilt: CGFloat = 0
    var tuck: CGFloat = 0         // 0 out, 1 tucked in
    var tuckStyle: TuckStyle = .neck
    var squash: CGFloat = 0       // >0 squashed, <0 stretched, anchored at the floor
    var lift: CGFloat = 0         // hop height
    var breath: CGFloat = 0       // -1…1

    static let rest = Frame()

    /// A still with no rig in memory: `Frame.still { $0.eyeHappy = 1 }`.
    static func still(_ edit: (inout Frame) -> Void = { _ in }) -> Frame {
        var f = Frame()
        edit(&f)
        return f
    }
}

/// How the head goes into the body when Moss tucks. The person is choosing between the three.
enum TuckStyle: String, CaseIterable, Sendable {
    case neck     // A: the head pulls back along the neck and shrinks, staying in front of the shell
    case hunker   // B: the shell leans forward and down over the head
    case blend    // C: the head shrinks into the neck's base and melts into the shell's colour
}
