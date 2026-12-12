// Reads the master (900 px) for measuring. Usage:
//   swift Tools/measure.swift outline [step]      left/right edge per row, top/bottom edge per column
//   swift Tools/measure.swift px x,y x,y ...      hex colour at master pixels
//   swift Tools/measure.swift row y x0 x1 [step]  hex colours along a row
//   swift Tools/measure.swift col x y0 y1 [step]  hex colours along a column
import Foundation
import ImageIO
import CoreGraphics

let path = "Moss/Assets.xcassets/MossMaster.imageset/moss-master.png"
guard let src = CGImageSourceCreateWithURL(URL(fileURLWithPath: path) as CFURL, nil),
      let img = CGImageSourceCreateImageAtIndex(src, 0, nil) else { print("run from the repo root"); exit(1) }
let W = img.width, H = img.height
var px = [UInt8](repeating: 0, count: W * H * 4)
let ctx = CGContext(data: &px, width: W, height: H, bitsPerComponent: 8, bytesPerRow: W * 4,
                    space: CGColorSpace(name: CGColorSpace.sRGB)!, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
ctx.draw(img, in: CGRect(x: 0, y: 0, width: W, height: H))
func rgb(_ x: Int, _ y: Int) -> (Int, Int, Int) { let i = (y * W + x) * 4; return (Int(px[i]), Int(px[i + 1]), Int(px[i + 2])) }
func hex(_ x: Int, _ y: Int) -> String { let c = rgb(x, y); return String(format: "%02x%02x%02x", c.0, c.1, c.2) }
// Same rule as check.swift: Moss is green-tinted or near black (eyes); the grey floor shadow is not Moss.
func moss(_ x: Int, _ y: Int) -> Bool { let c = rgb(x, y); return c.1 - c.0 > 20 || 0.299 * Double(c.0) + 0.587 * Double(c.1) + 0.114 * Double(c.2) < 90 }

let a = Array(CommandLine.arguments.dropFirst())
switch a.first {
case "outline":
    let s = a.count > 1 ? Int(a[1])! : 10
    print("rows: y  left  right")
    for y in stride(from: 0, to: H, by: s) { let xs = (0..<W).filter { moss($0, y) }; if let l = xs.first, let r = xs.last { print("  \(y)  \(l)  \(r)") } }
    print("cols: x  top  bottom")
    for x in stride(from: 0, to: W, by: s) { let ys = (0..<H).filter { moss(x, $0) }; if let t = ys.first, let b = ys.last { print("  \(x)  \(t)  \(b)") } }
case "px":
    for p in a.dropFirst() { let v = p.split(separator: ",").map { Int($0)! }; print("(\(v[0]),\(v[1])) #\(hex(v[0], v[1]))") }
case "row":
    let y = Int(a[1])!, s = a.count > 4 ? Int(a[4])! : 10
    print(stride(from: Int(a[2])!, through: Int(a[3])!, by: s).map { "\($0):\(hex($0, y))" }.joined(separator: " "))
case "col":
    let x = Int(a[1])!, s = a.count > 4 ? Int(a[4])! : 10
    print(stride(from: Int(a[2])!, through: Int(a[3])!, by: s).map { "\($0):\(hex(x, $0))" }.joined(separator: " "))
case "dark": break
default:
    print("modes: outline | px | row | col | dark")
}

// dark: bounding boxes of near-black blobs (eyes, mouth) and white blobs (glints) in the head area.
if a.first == "dark" {
    for (name, test) in [("dark", { (c: (Int, Int, Int)) in 0.299 * Double(c.0) + 0.587 * Double(c.1) + 0.114 * Double(c.2) < 80 }),
                         ("white", { (c: (Int, Int, Int)) in c.0 > 249 && c.1 > 249 && c.2 > 249 })] {
        var seen = Set<Int>()
        for y in 380..<520 { for x in 150..<360 where !seen.contains(y * W + x) && test(rgb(x, y)) {
            var stack = [(x, y)], box = (x, y, x, y), n = 0, sx = 0, sy = 0
            seen.insert(y * W + x)
            while let (px, py) = stack.popLast() {
                n += 1; sx += px; sy += py
                box = (min(box.0, px), min(box.1, py), max(box.2, px), max(box.3, py))
                for (dx, dy) in [(1, 0), (-1, 0), (0, 1), (0, -1)] {
                    let q = (px + dx, py + dy)
                    if (150..<360).contains(q.0) && (380..<520).contains(q.1) && !seen.contains(q.1 * W + q.0) && test(rgb(q.0, q.1)) { seen.insert(q.1 * W + q.0); stack.append(q) }
                }
            }
            if n > 15 { print("\(name) box x \(box.0)…\(box.2) y \(box.1)…\(box.3)  centroid (\(sx / n), \(sy / n))  px \(n)") }
        } }
    }
}
