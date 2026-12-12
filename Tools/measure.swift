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
default:
    print("modes: outline | px | row | col")
}
