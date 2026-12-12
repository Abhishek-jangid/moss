// Compares the Image and Code panels in a Simulator screenshot, point by point on the master grid.
// Usage: swift Tools/check.swift <screenshot.png> [step=10] [diff.png]
// Finds the code panel (background #f5f3ef on a white screen) and the image panel mirroring it, maps master pixels
// (900 px image) into both through the same aspect-fit as DesignSpace, then reports:
//   silhouette: how many grid points are "Moss" in one panel and background in the other, with a map
//   luminance: per-point |ΔL| (0-255) over points that are Moss in both, and the worst points
// shortcut: design rect is duplicated from geom.py (designOrigin/designSize); update both together.
import Foundation
import ImageIO
import CoreGraphics

let args = CommandLine.arguments
guard args.count > 1, let src = CGImageSourceCreateWithURL(URL(fileURLWithPath: args[1]) as CFURL, nil),
      let img = CGImageSourceCreateImageAtIndex(src, 0, nil) else { print("usage: check.swift shot.png [step] [diff.png]"); exit(1) }
let step = args.count > 2 ? Int(args[2]) ?? 10 : 10
// profile: swift check.swift shot.png profile x0,y0 x1,y1 — image vs code along a line, every 2 master px.
let profile = args.count > 4 && args[2] == "profile"
let W = img.width, H = img.height
var px = [UInt8](repeating: 0, count: W * H * 4)
let ctx = CGContext(data: &px, width: W, height: H, bitsPerComponent: 8, bytesPerRow: W * 4,
                    space: CGColorSpace(name: CGColorSpace.sRGB)!, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
ctx.draw(img, in: CGRect(x: 0, y: 0, width: W, height: H))
func rgb(_ x: Int, _ y: Int) -> (Int, Int, Int) {
    let i = (min(max(y, 0), H - 1) * W + min(max(x, 0), W - 1)) * 4
    return (Int(px[i]), Int(px[i + 1]), Int(px[i + 2]))
}
/// Mean of a 3x3 window: the master has a fine grain the code doesn't draw.
func avg(_ x: Int, _ y: Int) -> (Int, Int, Int) {
    var t = (0, 0, 0)
    for dy in -1...1 { for dx in -1...1 { let c = rgb(x + dx, y + dy); t.0 += c.0; t.1 += c.1; t.2 += c.2 } }
    return (t.0 / 9, t.1 / 9, t.2 / 9)
}
func isPanelBG(_ c: (Int, Int, Int)) -> Bool { abs(c.0 - 0xf5) < 4 && abs(c.1 - 0xf3) < 4 && abs(c.2 - 0xef) < 4 }
func lum(_ c: (Int, Int, Int)) -> Double { 0.299 * Double(c.0) + 0.587 * Double(c.1) + 0.114 * Double(c.2) }

// Panels: first row with two long runs of panel background; widths from a row lower down (below the corners).
func runs(_ y: Int) -> [(Int, Int)] {
    var out: [(Int, Int)] = []; var start = -1
    for x in 0...W { let bg = x < W && isPanelBG(rgb(x, y))
        if bg && start < 0 { start = x } else if !bg && start >= 0 { if x - start > W / 5 { out.append((start, x)) }; start = -1 } }
    return out
}
// The code panel's empty top band is pure #f5f3ef; the image panel mirrors it about the screen's centre
// (the master's own paper is not uniform enough to detect).
guard let top = (0..<H).first(where: { y in runs(y).contains { $0.0 > W / 2 } }),
      let code = runs(top + 45).last(where: { $0.0 > W / 2 }) else { print("no code panel found"); exit(1) }
let r = [(W - code.1, W - code.0), code]
let design = CGRect(x: 105 * 10.0 / 9, y: 130 * 10.0 / 9, width: 690 * 10.0 / 9, height: 600 * 10.0 / 9)
func mapper(_ run: (Int, Int)) -> (Double, Double) -> (Int, Int) {
    let w = Double(run.1 - run.0), x0 = Double(run.0), h = w * design.height / design.width
    let s = min(w / design.width, h / design.height)
    return { mx, my in
        let gx = mx * 10 / 9, gy = my * 10 / 9
        return (Int((x0 + (gx - design.minX) * s).rounded()), Int((Double(top) + (gy - design.minY) * s).rounded()))
    }
}
let imageAt = mapper(r[0]), codeAt = mapper(r[1])
if profile {
    let a = args[3].split(separator: ",").map { Double($0)! }, b = args[4].split(separator: ",").map { Double($0)! }
    let n = Int(max(abs(b[0] - a[0]), abs(b[1] - a[1])) / 2)
    for i in 0...n {
        let t = Double(i) / Double(max(n, 1)), mx = a[0] + (b[0] - a[0]) * t, my = a[1] + (b[1] - a[1]) * t
        let ia = imageAt(mx, my), ca = codeAt(mx, my)
        print(String(format: "(%3.0f,%3.0f)  image L %5.1f   code L %5.1f   Δ %+5.1f", mx, my, lum(avg(ia.0, ia.1)), lum(avg(ca.0, ca.1)), lum(avg(ca.0, ca.1)) - lum(avg(ia.0, ia.1))))
    }
    exit(0)
}
print("panels at y \(top): image x \(r[0]), code x \(r[1]), screenshot \(W)x\(H)")

// Points in master pixels across the design rect.
var onlyImage = 0, onlyCode = 0, both = 0, faces = 0
var diffs: [(Double, Int, Int, (Int, Int, Int), (Int, Int, Int))] = []
var map: [String] = []
for my in stride(from: 130, through: 730, by: step) {
    var line = ""
    for mx in stride(from: 105, through: 795, by: step) {
        let a = imageAt(Double(mx), Double(my)), b = codeAt(Double(mx), Double(my))
        let ca = avg(a.0, a.1), cb = avg(b.0, b.1)
        // "Moss" = green-tinted or near black (eyes); the grey floor shadow is not Moss.
        let ma = ca.1 - ca.0 > 20 || lum(ca) < 90, mb = cb.1 - cb.0 > 20 || lum(cb) < 90
        switch (ma, mb) {
        case (true, true):
            both += 1
            let d = lum(cb) - lum(ca)
            // The face (eyes, mouth, glints) is excluded from the shading stats, not from the map.
            let face = lum(ca) < 110 || (ca.0 > 200 && abs(ca.0 - ca.1) < 15)
            if face { faces += 1 } else { diffs.append((abs(d), mx, my, ca, cb)) }
            line += abs(d) <= 4 ? "." : abs(d) <= 10 ? ":" : face ? "f" : d > 0 ? (d <= 20 ? "l" : "L") : (d <= -20 ? "D" : "d")
        case (true, false): onlyImage += 1; line += "-"
        case (false, true): onlyCode += 1; line += "+"
        default: line += " "
        }
    }
    map.append(line)
}
print("silhouette: both \(both), image only (-) \(onlyImage), code only (+) \(onlyCode), IoU \(String(format: "%.3f", Double(both) / Double(max(1, both + onlyImage + onlyCode))))")
if !diffs.isEmpty {
    let ds = diffs.map(\.0).sorted()
    func within(_ t: Double) -> String { String(format: "%.0f%%", 100 * Double(ds.filter { $0 <= t }.count) / Double(ds.count)) }
    print("luminance over \(ds.count) shared points (\(faces) face points left out), 3x3 means: mean |ΔL| \(String(format: "%.1f", ds.reduce(0, +) / Double(ds.count))), median \(String(format: "%.1f", ds[ds.count / 2])), ≤4: \(within(4)), ≤8: \(within(8)), ≤15: \(within(15))")
    func hex(_ c: (Int, Int, Int)) -> String { String(format: "%02x%02x%02x", c.0, c.1, c.2) }
    print("worst points (master px): image → code")
    for d in diffs.sorted(by: { $0.0 > $1.0 }).prefix(12) {
        print(String(format: "  (%3d,%3d)  #%@ → #%@  ΔL %+.0f", d.1, d.2, hex(d.3), hex(d.4), lum(d.4) - lum(d.3)))
    }
}
print("map: . ≤4  : ≤10  l/L code lighter ≤20/>20  d/D code darker  f face  - image only  + code only   (rows y 130…730, cols x 105…795, every \(step) px)")
map.forEach { print("  |" + $0 + "|") }
