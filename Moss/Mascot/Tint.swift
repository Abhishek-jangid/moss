import SwiftUI

/// The colours an app gives Moss. Each is the mid tone of its part; the highlights and shadows
/// are worked out from it. nil keeps the master's mint.
struct MossColors: Equatable {
    var head: Color?
    var shell: Color?
    /// All four feet.
    var feet: Color?
    /// The four plates on the shell: top left (behind the head), top right, lower middle, right edge.
    /// A missing or nil entry follows the shell.
    var scales: [Color?] = []
}

extension EnvironmentValues {
    @Entry var mossColors = MossColors()
}

extension View {
    /// Recolours every Moss inside this view. Asset catalog colours adapt to light and dark mode.
    func mossColors(head: Color? = nil, shell: Color? = nil, feet: Color? = nil, scales: [Color?] = []) -> some View {
        environment(\.mossColors, MossColors(head: head, shell: shell, feet: feet, scales: scales))
    }
}

/// Every colour the painter uses for Moss's body, after recolouring. `.standard` is the master.
struct MossPalette {
    var head = Palette.Shade.head
    var shell = Palette.Shade.shell
    var midFoot = Palette.Shade.midFoot
    var backFootL = Palette.Shade.backFootL
    var backFootR = Palette.Shade.backFootR
    var frontFoot = Palette.Shade.frontFoot
    var rim = Geometry.rim.color
    var headShadow = Geometry.headShadow.color
    var lipRim = Color(hex: 0x9BE3C0)
    var plateOverlay = Array(repeating: Palette.Shade.plateColor, count: 4)
    /// The shell's shading under each plate, when that plate has its own colour.
    var plateShell: [PartShade?] = Array(repeating: nil, count: 4)

    static let standard = MossPalette()

    /// The master's mid tone of each part: the mean of its gradient, in OKLab.
    static let headMid = Lab.mean(Palette.Shade.head.stops).color
    static let shellMid = Lab.mean(Palette.Shade.shell.stops).color
    /// The front foot, the one fully in view; the other three keep their offsets from it.
    static let feetMid = Lab.mean(Palette.Shade.frontFoot.stops).color

    init() {}

    init(_ colors: MossColors, in env: EnvironmentValues) {
        func recolor(_ mid: Color, _ to: Color?) -> Recolor? {
            to.map { Recolor(from: Lab(mid.resolve(in: EnvironmentValues())), to: Lab($0.resolve(in: env))) }
        }
        if let r = recolor(Self.headMid, colors.head) {
            head = r.shade(head)
        }
        if let r = recolor(Self.shellMid, colors.shell) {
            shell = r.shade(shell)
            rim = r.color(rim)
            headShadow = r.color(headShadow)
            lipRim = r.color(lipRim)
            plateOverlay = plateOverlay.map(r.color)
        }
        if let r = recolor(Self.feetMid, colors.feet) {
            midFoot = r.shade(midFoot); backFootL = r.shade(backFootL)
            backFootR = r.shade(backFootR); frontFoot = r.shade(frontFoot)
        }
        // A plate's colour is its own mid tone, measured from the master's shell, whatever the shell's colour.
        for (i, c) in colors.scales.prefix(4).enumerated() {
            guard let r = recolor(Self.shellMid, c) else { continue }
            plateShell[i] = r.shade(Palette.Shade.shell)
            plateOverlay[i] = r.color(Palette.Shade.plateColor)
        }
    }
}

/// Moves a part's colours so its mid tone lands on the new colour, keeping the master's light and
/// dark pattern: in OKLCH, lightness shifts by the same amount, chroma scales, hue rotates.
struct Recolor {
    let dL: Double, k: Double, dh: Double

    init(from: Lab, to: Lab) {
        dL = to.L - from.L
        k = from.chroma > 1e-4 ? to.chroma / from.chroma : 0
        dh = to.hue - from.hue
    }

    func lab(_ c: Lab) -> Lab {
        // shortcut: lightness clips at white and black, so very light or very dark mid tones lose some
        // highlight or shadow; scale the range instead of shifting it if that ever matters.
        let L = min(max(c.L + dL, 0), 1), C = c.chroma * k, h = c.hue + dh
        return Lab(L: L, a: C * cos(h), b: C * sin(h))
    }

    func color(_ c: Color) -> Color { lab(Lab(c.resolve(in: EnvironmentValues()))).color }

    func shade(_ s: PartShade) -> PartShade {
        PartShade(c: s.c, r: s.r,
                  stops: s.stops.map { .init(color: color($0.color), location: $0.location) },
                  glows: s.glows.map { Glow(c: $0.c, r: $0.r, color: color($0.color), opacity: $0.opacity) })
    }
}

/// OKLab (Björn Ottosson), from and to linear sRGB.
struct Lab {
    var L, a, b: Double
    var chroma: Double { hypot(a, b) }
    var hue: Double { atan2(b, a) }

    init(L: Double, a: Double, b: Double) { self.L = L; self.a = a; self.b = b }

    init(_ c: Color.Resolved) {
        let r = Double(c.linearRed), g = Double(c.linearGreen), bl = Double(c.linearBlue)
        let l = cbrt(0.4122214708 * r + 0.5363325363 * g + 0.0514459929 * bl)
        let m = cbrt(0.2119034982 * r + 0.6806995451 * g + 0.1073969566 * bl)
        let s = cbrt(0.0883024619 * r + 0.2817188376 * g + 0.6299787005 * bl)
        L = 0.2104542553 * l + 0.7936177850 * m - 0.0040720468 * s
        a = 1.9779984951 * l - 2.4285922050 * m + 0.4505937099 * s
        b = 0.0259040371 * l + 0.7827717662 * m - 0.8086757660 * s
    }

    var color: Color {
        let l = pow(L + 0.3963377774 * a + 0.2158037573 * b, 3)
        let m = pow(L - 0.1055613458 * a - 0.0638541728 * b, 3)
        let s = pow(L - 0.0894841775 * a - 1.2914855480 * b, 3)
        func clip(_ v: Double) -> Float { Float(min(max(v, 0), 1)) }   // out of gamut: clip per channel
        return Color(Color.Resolved(colorSpace: .sRGBLinear,
                                    red: clip(4.0767416621 * l - 3.3077115913 * m + 0.2309699292 * s),
                                    green: clip(-1.2684380046 * l + 2.6097574011 * m - 0.3413193965 * s),
                                    blue: clip(-0.0041960863 * l - 0.7034186147 * m + 1.7076147010 * s)))
    }

    static func mean(_ stops: [Gradient.Stop]) -> Lab {
        let labs = stops.map { Lab($0.color.resolve(in: EnvironmentValues())) }
        let n = Double(labs.count)
        return Lab(L: labs.map(\.L).reduce(0, +) / n, a: labs.map(\.a).reduce(0, +) / n, b: labs.map(\.b).reduce(0, +) / n)
    }
}
