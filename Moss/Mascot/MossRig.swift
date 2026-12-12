import Foundation
import CoreGraphics

/// The rig owns time. Screens never animate Moss directly: they set an expression or fire
/// events (`hop()`, `tuck()`, `talk()`), and the view asks for one Frame per screen frame.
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
    var cyclesExpressions = false { didSet { cycleClock = 0 } }

    /// Reduce Motion keeps expressions and blinks, and drops breath, hops and squash kicks.
    var reduceMotion = false

    private var springs: [Spring] = Channel.allCases.map {
        Spring($0.rest, response: $0.tuning.response, damping: $0.tuning.damping)
    }
    private var lastDate: Date?
    private var cycleClock: Double = 0
    private let cyclePeriod: Double = 1.1

    // Behaviour state, all on the rig's clock.
    private var breathPhase: Double = 0
    private var nextBlink: Double = 2
    private var blinkStart: Double = -10
    private var doubleBlinkPending = false
    private var nextGlance: Double = 3
    private var glanceUntil: Double = 0
    private var glance = CGPoint.zero
    private var dragLook: CGPoint?
    private var flash: (expression: Expression, until: Double)?
    private var hopPhase: HopPhase = .grounded
    private var lift: CGFloat = 0
    private var liftVelocity: CGFloat = 0
    private var tuckPhase: TuckPhase = .out
    private var tuckClock: Double = 0
    private var talkUntil: Double = 0
    private var talkPhase: Double = 0
    private var walkSteps = 0
    private var walkPhase: Double = 0   // steps done so far, with the current one's fraction

    /// One step at speed 1: a foot lifts and is planted again, on the rig's clock.
    static let stepDuration: Double = 0.45
    static let walkSpeedRange: ClosedRange<Double> = 0.25...4

    /// How fast he walks: 1 is one step per 0.45 s, 2 twice as fast, 0.5 half. Clamped to
    /// walkSpeedRange. It can change mid-walk: the step count stays exact and nothing jumps.
    var walkSpeed: Double = 1 {
        didSet { walkSpeed = min(max(walkSpeed, Self.walkSpeedRange.lowerBound), Self.walkSpeedRange.upperBound) }
    }
    /// The order the feet step in, as the person set it with the legs numbered left to right in the
    /// image: 4, 1, 3, 2. Indices: 0 backFootL (leg 1), 1 frontFoot (2), 2 midFoot (3), 3 backFootR (4).
    static let footOrder = [3, 0, 2, 1]

    private enum HopPhase { case grounded, anticipating(until: Double), airborne }
    private enum TuckPhase { case out, goingIn, hidden, peeking, comingOut }

    // MARK: Screens call these

    func express(_ e: Expression) {
        expression = e
        flash = nil
    }

    /// Eyes follow a point in design space (a finger), or go back to their own glances.
    func lookAt(_ p: CGPoint?) {
        guard let p else { dragLook = nil; return }
        let hc = Geometry.faceCentre
        dragLook = CGPoint(x: min(max((p.x - hc.x) / 260, -1), 1),
                           y: min(max((p.y - hc.y) / 220, -1), 1))
    }

    /// A ballistic hop: anticipation squash, take-off stretch, gravity, landing squash.
    func hop() {
        guard case .grounded = hopPhase, tuckPhase == .out, !isWalking else { return }
        flash = (.happy, time + 0.9)
        guard !reduceMotion else { return }
        hopPhase = .anticipating(until: time + 0.11)
        springs[Channel.squash.rawValue].kick(2.4)
    }

    /// In, hidden, a one-eyed peek, then out.
    func tuck() {
        guard tuckPhase == .out, !isWalking else { return }
        tuckPhase = .goingIn
        tuckClock = 0
    }

    /// Walks in place exactly `steps` steps (one foot lifted and planted per step), then stands.
    /// Ignored while he is already walking, hopping or tucked.
    func walk(steps: Int) {
        guard steps > 0, !isWalking, tuckPhase == .out, case .grounded = hopPhase else { return }
        walkSteps = steps
        walkPhase = 0
    }

    var isWalking: Bool { walkPhase < Double(walkSteps) }
    /// Steps finished in the current or last walk: a step counts once its foot is planted again.
    var stepsTaken: Int { Int(walkPhase) }

    /// Mouth moves for a while, as if Moss is saying something.
    func talk(for seconds: Double = 1.8) {
        talkUntil = time + seconds
    }

    var isTucked: Bool { tuckPhase != .out }

    // MARK: Clock

    /// Advances the rig's clock to `date` and returns the frame to draw.
    func advance(to date: Date) -> Frame {
        // Clamp: a backgrounded app or a dropped frame must not make the springs leap.
        let dt = lastDate.map { min(max(date.timeIntervalSince($0), 0), 1.0 / 15) } ?? 0
        lastDate = date
        time += dt

        cycle(dt)
        stepTuck(dt)
        if isWalking { walkPhase = min(walkPhase + dt * walkSpeed / Self.stepDuration, Double(walkSteps)) }
        stepGlances()
        stepHop(dt)
        setTargets(dt)
        for i in springs.indices { springs[i].step(dt) }

        // Accumulate the phase: the period changes when Moss is sleepy, and computing
        // sin(time / period) would make the breath jump.
        let period = expression == .sleepy ? 4.6 : 3.4
        breathPhase += dt * 2 * .pi / period

        lastFrame = makeFrame()
        return lastFrame
    }

    func value(_ ch: Channel) -> CGFloat { springs[ch.rawValue].value }

    // MARK: Behaviours

    private func cycle(_ dt: Double) {
        guard cyclesExpressions else { return }
        cycleClock += dt
        if cycleClock >= cyclePeriod {
            cycleClock -= cyclePeriod
            let all = Expression.allCases
            express(all[(all.firstIndex(of: expression)! + 1) % all.count])
        }
    }

    private func stepGlances() {
        guard time >= nextGlance else { return }
        // Idle glances, sometimes straight back at the viewer.
        if Double.random(in: 0...1) < 0.3 {
            glance = .zero
        } else {
            glance = CGPoint(x: CGFloat.random(in: -0.9...0.9), y: CGFloat.random(in: -0.45...0.35))
        }
        glanceUntil = time + Double.random(in: 0.7...1.5)
        nextGlance = time + Double.random(in: 2.5...6)
    }

    private func stepHop(_ dt: Double) {
        switch hopPhase {
        case .grounded:
            break
        case .anticipating(let until):
            if time >= until {
                hopPhase = .airborne
                liftVelocity = 640
                springs[Channel.squash.rawValue].kick(-3.0)
            }
        case .airborne:
            liftVelocity -= 3200 * CGFloat(dt)
            lift += liftVelocity * CGFloat(dt)
            if lift <= 0 {
                lift = 0
                liftVelocity = 0
                hopPhase = .grounded
                springs[Channel.squash.rawValue].kick(3.4)
            }
        }
    }

    private func stepTuck(_ dt: Double) {
        tuckClock += dt
        switch tuckPhase {
        case .out: break
        case .goingIn: if tuckClock > 0.45 { tuckPhase = .hidden; tuckClock = 0 }
        case .hidden: if tuckClock > 1.4 { tuckPhase = .peeking; tuckClock = 0 }
        case .peeking: if tuckClock > 0.7 { tuckPhase = .comingOut; tuckClock = 0 }
        case .comingOut: if tuckClock > 0.6 { tuckPhase = .out; tuckClock = 0 }
        }
    }

    private func setTargets(_ dt: Double) {
        if let f = flash, time >= f.until { flash = nil }
        let e = flash?.expression ?? expression
        for ch in Channel.allCases { springs[ch.rawValue].target = e.target(ch) }

        func set(_ ch: Channel, _ v: CGFloat) { springs[ch.rawValue].target = v }
        func target(_ ch: Channel) -> CGFloat { springs[ch.rawValue].target }

        // Eyes: a finger wins, then a glance (only when nothing else is going on).
        if let d = dragLook {
            set(.lookX, d.x)
            set(.lookY, d.y)
        } else if time < glanceUntil && (e == .idle || e == .reading) && tuckPhase == .out {
            set(.lookX, min(max(target(.lookX) + glance.x, -1), 1))
            set(.lookY, min(max(target(.lookY) + glance.y, -1), 1))
        }

        switch tuckPhase {
        case .out, .comingOut: set(.tuck, 0)
        case .goingIn: set(.tuck, 1)
        case .hidden:
            set(.tuck, 1)      // inside the shell, the left eye still showing past its front edge
            set(.lookX, -0.6)
        case .peeking:
            set(.tuck, 0.5)    // coming out, step 1: halfway, a short pause, then all the way out
            set(.lookX, -0.6)
            set(.eyeOpen, 1.1)
            set(.smile, 0.5)
        }

        if time < talkUntil {
            talkPhase += dt * 2 * .pi * 3.2
            let syllable = 0.12 + 0.38 * abs(sin(talkPhase) * sin(talkPhase * 0.53 + 1))
            set(.mouthOpen, max(target(.mouthOpen), CGFloat(syllable)))
        }

        if reduceMotion { set(.squash, 0) }
    }

    /// 1 open, dipping to 0 for a blink: close fast, hold, open a little slower.
    private func blinkFactor() -> CGFloat {
        if time >= nextBlink {
            blinkStart = time
            if doubleBlinkPending {
                doubleBlinkPending = false
                nextBlink = time + Double.random(in: 2.5...5.5)
            } else if Double.random(in: 0...1) < 0.2 {
                doubleBlinkPending = true
                nextBlink = time + 0.26
            } else {
                nextBlink = time + Double.random(in: 2.5...5.5)
            }
        }
        let t = time - blinkStart
        let close = 0.07, hold = 0.03, open = 0.12
        switch t {
        case ..<0: return 1
        case ..<close: return CGFloat(1 - t / close)
        case ..<(close + hold): return 0
        case ..<(close + hold + open): return CGFloat((t - close - hold) / open)
        default: return 1
        }
    }

    private func makeFrame() -> Frame {
        var f = Frame()
        f.eyeOpen = value(.eyeOpen) * blinkFactor()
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
        f.squash = reduceMotion ? 0 : value(.squash)
        f.lift = reduceMotion ? 0 : lift
        f.breath = reduceMotion ? 0 : CGFloat(sin(breathPhase))
        if isWalking {
            // Each step's foot rises and comes down on a half sine; the body dips a little while a
            // foot is up and sways one way, then the other, step by step. Everything is 0 at a step's start and end, so steps join and the walk ends at rest.
            let k = Int(walkPhase), u = walkPhase - Double(k)
            let up = CGFloat(sin(.pi * u))
            let foot = Self.footOrder[k % 4]
            switch foot {
            case 0: f.liftBackL = 28 * up
            case 1: f.liftFront = 34 * up
            case 2: f.liftMid = 28 * up
            default: f.liftBackR = 28 * up
            }
            if !reduceMotion {
                f.walkBob = 2.5 * up
                f.walkSway = (k % 2 == 0 ? 0.012 : -0.012) * up
            }
        }
        return f
    }
}
