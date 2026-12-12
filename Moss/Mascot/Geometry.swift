// Generated from the measurements of moss-master.png (900 px), converted to a
// 1000-unit design grid. Edit geom.py and regenerate rather than hand-editing.

import SwiftUI

enum Geometry {
    static let shadow = Oval(c: CGPoint(x: 522.2, y: 766.7), r: CGSize(width: 366.7, height: 33.3))
    static let midFoot = Oval(c: CGPoint(x: 608.9, y: 722.2), r: CGSize(width: 40, height: 26.7))
    static let body = Oval(c: CGPoint(x: 577.8, y: 683.3), r: CGSize(width: 227.8, height: 51.1))
    static let backFootL = Oval(c: CGPoint(x: 327.8, y: 712.2), r: CGSize(width: 57.8, height: 43.3))
    static let backFootR = Oval(c: CGPoint(x: 757.8, y: 712.2), r: CGSize(width: 60, height: 44.4))
    static let frontFoot = Oval(c: CGPoint(x: 508.9, y: 724.4), r: CGSize(width: 64.4, height: 53.3))
    static let shell: [CGPoint] = [
        CGPoint(x: 291.1, y: 366.7), CGPoint(x: 338.9, y: 297.8), CGPoint(x: 413.3, y: 251.1), CGPoint(x: 505.6, y: 232.2),
        CGPoint(x: 605.6, y: 237.8), CGPoint(x: 694.4, y: 270), CGPoint(x: 766.7, y: 333.3), CGPoint(x: 816.7, y: 422.2),
        CGPoint(x: 844.4, y: 511.1), CGPoint(x: 851.1, y: 583.3), CGPoint(x: 838.9, y: 635.6), CGPoint(x: 802.2, y: 666.7),
        CGPoint(x: 727.8, y: 682.2), CGPoint(x: 633.3, y: 677.8), CGPoint(x: 546.7, y: 660), CGPoint(x: 488.9, y: 644.4),
        CGPoint(x: 422.2, y: 627.8), CGPoint(x: 344.4, y: 588.9), CGPoint(x: 286.7, y: 522.2), CGPoint(x: 266.7, y: 444.4),
    ]
    static let neck: [CGPoint] = [
        CGPoint(x: 227.8, y: 600), CGPoint(x: 277.8, y: 657.8), CGPoint(x: 355.6, y: 682.2), CGPoint(x: 455.6, y: 693.3),
        CGPoint(x: 535.6, y: 700), CGPoint(x: 580, y: 677.8), CGPoint(x: 524.4, y: 622.2), CGPoint(x: 468.9, y: 572.2),
        CGPoint(x: 422.2, y: 550), CGPoint(x: 333.3, y: 572.2),
    ]
    static let head: [CGPoint] = [
        CGPoint(x: 150, y: 502.2), CGPoint(x: 166.7, y: 433.3), CGPoint(x: 216.7, y: 381.1), CGPoint(x: 283.3, y: 358.9),
        CGPoint(x: 355.6, y: 366.7), CGPoint(x: 411.1, y: 397.8), CGPoint(x: 437.8, y: 450), CGPoint(x: 443.3, y: 511.1),
        CGPoint(x: 433.3, y: 572.2), CGPoint(x: 397.8, y: 617.8), CGPoint(x: 327.8, y: 644.4), CGPoint(x: 253.3, y: 648.9),
        CGPoint(x: 191.1, y: 613.3), CGPoint(x: 157.8, y: 555.6),
    ]
    static let scute1: [CGPoint] = [
        CGPoint(x: 366.7, y: 333.3), CGPoint(x: 422.2, y: 305.6), CGPoint(x: 522.2, y: 311.1), CGPoint(x: 552.2, y: 377.8),
        CGPoint(x: 516.7, y: 450), CGPoint(x: 383.3, y: 444.4),
    ]
    static let scute2: [CGPoint] = [
        CGPoint(x: 577.8, y: 302.2), CGPoint(x: 650, y: 277.8), CGPoint(x: 716.7, y: 316.7), CGPoint(x: 733.3, y: 383.3),
        CGPoint(x: 683.3, y: 416.7), CGPoint(x: 583.3, y: 383.3),
    ]
    static let scute3: [CGPoint] = [
        CGPoint(x: 522.2, y: 461.1), CGPoint(x: 588.9, y: 420), CGPoint(x: 683.3, y: 431.1), CGPoint(x: 713.3, y: 500),
        CGPoint(x: 683.3, y: 572.2), CGPoint(x: 550, y: 561.1),
    ]
    static let scute4: [CGPoint] = [
        CGPoint(x: 733.3, y: 450), CGPoint(x: 791.1, y: 420), CGPoint(x: 831.1, y: 472.2), CGPoint(x: 838.9, y: 550),
        CGPoint(x: 791.1, y: 580), CGPoint(x: 735.6, y: 533.3),
    ]
    static let rimMask: [CGPoint] = [
        CGPoint(x: -222.2, y: -222.2), CGPoint(x: 333.3, y: -222.2), CGPoint(x: 346.7, y: 277.8), CGPoint(x: 394.4, y: 355.6),
        CGPoint(x: 446.7, y: 433.3), CGPoint(x: 462.2, y: 522.2), CGPoint(x: 482.2, y: 594.4), CGPoint(x: 488.9, y: 655.6),
        CGPoint(x: 522.2, y: 688.9), CGPoint(x: 544.4, y: 1222.2), CGPoint(x: -222.2, y: 1222.2),
    ]
    static let shellOpening = Oval(c: CGPoint(x: 355.6, y: 533.3), r: CGSize(width: 105.6, height: 133.3))
    static let eyeL = Oval(c: CGPoint(x: 217.8, y: 502.2), r: CGSize(width: 20, height: 33.3))
    static let eyeR = Oval(c: CGPoint(x: 354.4, y: 482.2), r: CGSize(width: 20, height: 31.1))
    static let glintL = Oval(c: CGPoint(x: 223.3, y: 480), r: CGSize(width: 6.1, height: 6.1))
    static let glintR = Oval(c: CGPoint(x: 360, y: 458.9), r: CGSize(width: 6.1, height: 6.1))
    static let blushL = Oval(c: CGPoint(x: 197.8, y: 561.1), r: CGSize(width: 28.9, height: 13.3))
    static let blushR = Oval(c: CGPoint(x: 380, y: 542.2), r: CGSize(width: 26.7, height: 12.2))
    static let scutes = [scute1, scute2, scute3, scute4]
    static let smileA = CGPoint(x: 268.9, y: 532.2)
    static let smileB = CGPoint(x: 312.2, y: 523.3)
    static let smileCtrl = CGPoint(x: 287.8, y: 551.1)
    static let headPivot = CGPoint(x: 366.7, y: 622.2)
    static let ground = CGPoint(x: 522.2, y: 777.8)
    static let tuckShift = CGPoint(x: 333.3, y: 44.4)
    static let faceCentre = CGPoint(x: 286.7, y: 505.6)
    static let designOrigin = CGPoint(x: 116.7, y: 144.4)
    static let designSize = CGPoint(x: 766.7, y: 666.7)
    static let designRect = CGRect(origin: designOrigin, size: CGSize(width: designSize.x, height: designSize.y))
    static let plateCorner: CGFloat = 33.3
    static let smileWidth: CGFloat = 8.3
    static let smileDepth: CGFloat = 23.3
    static let faceLookX: CGFloat = 11.1
    static let faceLookY: CGFloat = 6.7
}

/// Colours sampled from the master, named by role.
enum Palette {
    static let background = Color(hex: 0xF5F3EF)
    static let eye = Color(hex: 0x1E1E1E)
    static let glint = Color(hex: 0xFFFFFF)
    static let blush = Color(hex: 0xFF9FB0)
    static let shadow = Color(hex: 0x2A3A33)
    static let contact = Color(hex: 0x1D2A24)
    static let opening = Color(hex: 0x0F5A4A)
    /// Stage 1: one flat mid tone per part.
    enum Flat {
        static let midFoot = Color(hex: 0x1D7A64)
        static let body = Color(hex: 0x1A8770)
        static let backFoot = Color(hex: 0x2A8B71)
        static let shell = Color(hex: 0x84D8B7)
        static let neck = Color(hex: 0x36987B)
        static let head = Color(hex: 0xA5E3BA)
        static let frontFoot = Color(hex: 0x86D9AF)
    }
    /// Gradients run top to bottom; glows are soft lights and shades clipped to the part.
    enum Shade {
        static let midFoot = PartShade(span: nil, stops: [.init(color: Color(hex: 0x2A8C73), location: 0), .init(color: Color(hex: 0x1A6A58), location: 1)],
            glows: [], radial: Radial(relative: true, c: CGPoint(x: -0.3, y: -0.5), r: CGSize(width: 1.3, height: 1.5)))
        static let body = PartShade(span: (622.2, 737.8), stops: [.init(color: Color(hex: 0x1A8A74), location: 0), .init(color: Color(hex: 0x156A58), location: 1)],
            glows: [], radial: nil)
        static let backFoot = PartShade(span: nil, stops: [.init(color: Color(hex: 0x2F8F75), location: 0), .init(color: Color(hex: 0x23806A), location: 0.65), .init(color: Color(hex: 0x1B6A58), location: 1)],
            glows: [], radial: Radial(relative: true, c: CGPoint(x: 0, y: -0.4), r: CGSize(width: 1.2, height: 1.4)))
        static let frontFoot = PartShade(span: nil, stops: [.init(color: Color(hex: 0x8AD9B1), location: 0), .init(color: Color(hex: 0x72CAA4), location: 0.45), .init(color: Color(hex: 0x4BAE8C), location: 0.8), .init(color: Color(hex: 0x36977B), location: 1)],
            glows: [], radial: Radial(relative: true, c: CGPoint(x: 0.15, y: -0.45), r: CGSize(width: 1.25, height: 1.45)))
        static let shell = PartShade(span: (232.2, 683.3), stops: [.init(color: Color(hex: 0xC4F7D9), location: 0), .init(color: Color(hex: 0xA8EBC8), location: 0.3), .init(color: Color(hex: 0x84D8B7), location: 0.55), .init(color: Color(hex: 0x64C8A6), location: 0.72), .init(color: Color(hex: 0x35A88A), location: 0.88), .init(color: Color(hex: 0x1D8F78), location: 1)],
            glows: [Glow(c: CGPoint(x: 438.9, y: 522.2), r: CGSize(width: 66.7, height: 166.7), color: Color(hex: 0x1D8A70), opacity: 0.65), Glow(c: CGPoint(x: 486.7, y: 583.3), r: CGSize(width: 42.2, height: 105.6), color: Color(hex: 0x17836A), opacity: 0.55), Glow(c: CGPoint(x: 488.9, y: 627.8), r: CGSize(width: 94.4, height: 77.8), color: Color(hex: 0x1F8A70), opacity: 0.5), Glow(c: CGPoint(x: 666.7, y: 722.2), r: CGSize(width: 288.9, height: 83.3), color: Color(hex: 0x157A64), opacity: 0.45), Glow(c: CGPoint(x: 522.2, y: 305.6), r: CGSize(width: 233.3, height: 94.4), color: Color(hex: 0xFFFFFF), opacity: 0.22), Glow(c: CGPoint(x: 861.1, y: 522.2), r: CGSize(width: 44.4, height: 155.6), color: Color(hex: 0x2A9D80), opacity: 0.25)], radial: nil)
        static let neck = PartShade(span: (555.6, 700), stops: [.init(color: Color(hex: 0x3A9F80), location: 0), .init(color: Color(hex: 0x2C9076), location: 0.5), .init(color: Color(hex: 0x22826A), location: 1)],
            glows: [Glow(c: CGPoint(x: 366.7, y: 600), r: CGSize(width: 133.3, height: 44.4), color: Color(hex: 0x1D7A63), opacity: 0.35)], radial: nil)
        static let head = PartShade(span: nil, stops: [.init(color: Color(hex: 0xD0F8DA), location: 0), .init(color: Color(hex: 0xB9EFCB), location: 0.35), .init(color: Color(hex: 0x93D9B2), location: 0.6), .init(color: Color(hex: 0x5FB993), location: 0.8), .init(color: Color(hex: 0x3A9A7A), location: 1)],
            glows: [Glow(c: CGPoint(x: 277.8, y: 394.4), r: CGSize(width: 105.6, height: 44.4), color: Color(hex: 0xFFFFFF), opacity: 0.25)], radial: Radial(relative: false, c: CGPoint(x: 255.6, y: 400), r: CGSize(width: 277.8, height: 277.8)))
        static let plate = (color: Color(hex: 0xD6FAE6), fill: 0.13, core: 0.05, inset: CGFloat(0.9))
        static let rim = (color: Color(hex: 0x6CC29E), opacity: 0.8, at: CGPoint(x: 0.82, y: 0.05), r: CGSize(width: 0.32, height: 0.75))
    }
}
