// Generated from the measurements of moss-master.png (900 px), converted to a
// 1000-unit design grid. Edit geom.py and regenerate rather than hand-editing.

import SwiftUI

enum Geometry {
    static let shadow = Oval(c: CGPoint(x: 533.3, y: 766.7), r: CGSize(width: 355.6, height: 31.1))
    static let midFoot = Oval(c: CGPoint(x: 606.7, y: 724.4), r: CGSize(width: 35.6, height: 17.8))
    static let backFootL = Oval(c: CGPoint(x: 327.8, y: 715.6), r: CGSize(width: 57.8, height: 37.8))
    static let backFootR = Oval(c: CGPoint(x: 756.7, y: 716.7), r: CGSize(width: 60, height: 37.8))
    static let frontFoot = Oval(c: CGPoint(x: 507.8, y: 726.7), r: CGSize(width: 65.6, height: 52.2))
    static let shell: [CGPoint] = [
        CGPoint(x: 272.2, y: 372.2), CGPoint(x: 283.3, y: 350), CGPoint(x: 311.1, y: 317.8), CGPoint(x: 355.6, y: 281.1),
        CGPoint(x: 422.2, y: 247.8), CGPoint(x: 511.1, y: 232.2), CGPoint(x: 600, y: 244.4), CGPoint(x: 666.7, y: 274.4),
        CGPoint(x: 733.3, y: 331.1), CGPoint(x: 777.8, y: 391.1), CGPoint(x: 814.4, y: 466.7), CGPoint(x: 837.8, y: 533.3),
        CGPoint(x: 848.9, y: 600), CGPoint(x: 840, y: 644.4), CGPoint(x: 817.8, y: 673.3), CGPoint(x: 777.8, y: 697.8),
        CGPoint(x: 711.1, y: 716.7), CGPoint(x: 622.2, y: 724.4), CGPoint(x: 533.3, y: 722.2), CGPoint(x: 444.4, y: 688.9),
        CGPoint(x: 355.6, y: 600), CGPoint(x: 288.9, y: 466.7),
    ]
    static let neck: [CGPoint] = [
        CGPoint(x: 257.8, y: 622.2), CGPoint(x: 263.3, y: 655.6), CGPoint(x: 280, y: 686.7), CGPoint(x: 322.2, y: 713.3),
        CGPoint(x: 388.9, y: 724.4), CGPoint(x: 488.9, y: 727.8), CGPoint(x: 555.6, y: 720), CGPoint(x: 522.2, y: 666.7),
        CGPoint(x: 466.7, y: 600), CGPoint(x: 438.9, y: 555.6), CGPoint(x: 366.7, y: 600),
    ]
    static let head: [CGPoint] = [
        CGPoint(x: 151.1, y: 502.2), CGPoint(x: 164.4, y: 444.4), CGPoint(x: 197.8, y: 400), CGPoint(x: 230, y: 377.8),
        CGPoint(x: 266.7, y: 364.4), CGPoint(x: 322.2, y: 361.1), CGPoint(x: 372.2, y: 372.2), CGPoint(x: 411.1, y: 397.8),
        CGPoint(x: 435.6, y: 450), CGPoint(x: 443.3, y: 511.1), CGPoint(x: 435.6, y: 572.2), CGPoint(x: 400, y: 617.8),
        CGPoint(x: 333.3, y: 648.9), CGPoint(x: 266.7, y: 644.4), CGPoint(x: 227.8, y: 624.4), CGPoint(x: 193.3, y: 600),
        CGPoint(x: 162.2, y: 555.6),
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
        static let midFoot = Color(hex: 0x1A564A)
        static let backFoot = Color(hex: 0x258269)
        static let shell = Color(hex: 0x8ADCB9)
        static let neck = Color(hex: 0x319174)
        static let head = Color(hex: 0x9DDFB5)
        static let frontFoot = Color(hex: 0x83D8AD)
    }
}
