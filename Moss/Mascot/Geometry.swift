// Generated from the measurements of moss-master.png (900 px), converted to a
// 1000-unit design grid. Edit geom.py and regenerate rather than hand-editing.

import SwiftUI

enum Geometry {
    static let shadow = Oval(c: CGPoint(x: 533.3, y: 766.7), r: CGSize(width: 355.6, height: 31.1))
    static let midFoot: [CGPoint] = [
        CGPoint(x: 561.1, y: 711.1), CGPoint(x: 605.6, y: 707.8), CGPoint(x: 633.3, y: 711.1), CGPoint(x: 643.3, y: 716.7),
        CGPoint(x: 645.6, y: 724.4), CGPoint(x: 641.1, y: 733.3), CGPoint(x: 632.2, y: 740), CGPoint(x: 617.8, y: 744.4),
        CGPoint(x: 594.4, y: 745), CGPoint(x: 572.2, y: 744.4), CGPoint(x: 561.1, y: 735.6),
    ]
    static let backFootL: [CGPoint] = [
        CGPoint(x: 385.6, y: 720), CGPoint(x: 382.2, y: 732.2), CGPoint(x: 376.7, y: 740), CGPoint(x: 368.9, y: 746.7),
        CGPoint(x: 362.2, y: 752.2), CGPoint(x: 347.8, y: 754.4), CGPoint(x: 327.8, y: 755.6), CGPoint(x: 310, y: 754.4),
        CGPoint(x: 295.6, y: 752.2), CGPoint(x: 285.6, y: 747.8), CGPoint(x: 277.8, y: 741.1), CGPoint(x: 272.2, y: 732.2),
        CGPoint(x: 270, y: 720), CGPoint(x: 272.2, y: 705.6), CGPoint(x: 277.8, y: 692.2), CGPoint(x: 286.7, y: 681.1),
        CGPoint(x: 298.9, y: 672.2), CGPoint(x: 313.3, y: 666.7), CGPoint(x: 327.8, y: 664.4), CGPoint(x: 342.2, y: 666.7),
        CGPoint(x: 356.7, y: 672.2), CGPoint(x: 368.9, y: 681.1), CGPoint(x: 377.8, y: 692.2), CGPoint(x: 383.3, y: 705.6),
    ]
    static let backFootR: [CGPoint] = [
        CGPoint(x: 696.7, y: 720), CGPoint(x: 700, y: 732.2), CGPoint(x: 705.6, y: 741.1), CGPoint(x: 712.2, y: 747.8),
        CGPoint(x: 721.1, y: 752.2), CGPoint(x: 735.6, y: 755), CGPoint(x: 773.3, y: 755.6), CGPoint(x: 788.9, y: 753.9),
        CGPoint(x: 796.7, y: 751.1), CGPoint(x: 803.3, y: 746.1), CGPoint(x: 807.8, y: 740), CGPoint(x: 811.1, y: 733.3),
        CGPoint(x: 814.4, y: 724.4), CGPoint(x: 815.6, y: 715.6), CGPoint(x: 815.6, y: 706.7), CGPoint(x: 814.4, y: 697.8),
        CGPoint(x: 812.2, y: 688.9), CGPoint(x: 807.8, y: 680), CGPoint(x: 794.4, y: 666.7), CGPoint(x: 755.6, y: 664.4),
        CGPoint(x: 716.7, y: 673.3), CGPoint(x: 697.8, y: 697.8),
    ]
    static let frontFoot = Oval(c: CGPoint(x: 509.4, y: 727.8), r: CGSize(width: 63.9, height: 51.7), exponent: 3.2)
    static let shell: [CGPoint] = [
        CGPoint(x: 288.9, y: 344.4), CGPoint(x: 312.2, y: 321.1), CGPoint(x: 334.4, y: 301.1), CGPoint(x: 356.7, y: 284.4),
        CGPoint(x: 378.9, y: 270), CGPoint(x: 401.1, y: 258.9), CGPoint(x: 423.3, y: 251.1), CGPoint(x: 445.6, y: 243.3),
        CGPoint(x: 477.8, y: 235.6), CGPoint(x: 511.1, y: 233.3), CGPoint(x: 544.4, y: 234.4), CGPoint(x: 577.8, y: 240),
        CGPoint(x: 622.2, y: 252.2), CGPoint(x: 666.7, y: 274.4), CGPoint(x: 711.1, y: 308.9), CGPoint(x: 744.4, y: 343.3),
        CGPoint(x: 777.8, y: 391.1), CGPoint(x: 800, y: 432.2), CGPoint(x: 814.4, y: 466.7), CGPoint(x: 831.1, y: 511.1),
        CGPoint(x: 843.3, y: 555.6), CGPoint(x: 848.9, y: 600), CGPoint(x: 843.3, y: 633.3), CGPoint(x: 831.1, y: 657.8),
        CGPoint(x: 811.1, y: 677.8), CGPoint(x: 777.8, y: 697.8), CGPoint(x: 711.1, y: 716.7), CGPoint(x: 622.2, y: 724.4),
        CGPoint(x: 533.3, y: 722.2), CGPoint(x: 444.4, y: 720), CGPoint(x: 383.3, y: 715.6), CGPoint(x: 361.1, y: 706.7),
        CGPoint(x: 347.8, y: 701.1), CGPoint(x: 330, y: 692.2), CGPoint(x: 312.2, y: 684.4), CGPoint(x: 294.4, y: 678.9),
        CGPoint(x: 280, y: 670), CGPoint(x: 267.8, y: 655.6), CGPoint(x: 261.1, y: 642.2), CGPoint(x: 253.3, y: 605.6),
        CGPoint(x: 242.2, y: 533.3), CGPoint(x: 246.7, y: 455.6), CGPoint(x: 262.2, y: 394.4),
    ]
    static let head: [CGPoint] = [
        CGPoint(x: 494.4, y: 607.8), CGPoint(x: 476.7, y: 597.8), CGPoint(x: 463.3, y: 584.4), CGPoint(x: 452.2, y: 570),
        CGPoint(x: 444.4, y: 552.2), CGPoint(x: 440, y: 534.4), CGPoint(x: 440, y: 517.8), CGPoint(x: 438.9, y: 498.9),
        CGPoint(x: 437.8, y: 481.1), CGPoint(x: 434.4, y: 463.3), CGPoint(x: 427.8, y: 445.6), CGPoint(x: 420, y: 427.8),
        CGPoint(x: 412.2, y: 414.4), CGPoint(x: 401.1, y: 401.1), CGPoint(x: 388.9, y: 387.8), CGPoint(x: 374.4, y: 377.8),
        CGPoint(x: 356.7, y: 370), CGPoint(x: 338.9, y: 364.4), CGPoint(x: 322.2, y: 361.1), CGPoint(x: 303.3, y: 358.9),
        CGPoint(x: 286.7, y: 360), CGPoint(x: 268.9, y: 363.3), CGPoint(x: 251.1, y: 367.8), CGPoint(x: 233.3, y: 375.6),
        CGPoint(x: 215.6, y: 385.6), CGPoint(x: 201.1, y: 396.7), CGPoint(x: 187.8, y: 410), CGPoint(x: 176.7, y: 424.4),
        CGPoint(x: 167.8, y: 437.8), CGPoint(x: 160, y: 455.6), CGPoint(x: 153.3, y: 473.3), CGPoint(x: 150, y: 491.1),
        CGPoint(x: 148.9, y: 507.8), CGPoint(x: 151.1, y: 525.6), CGPoint(x: 156.7, y: 543.3), CGPoint(x: 163.3, y: 561.1),
        CGPoint(x: 172.2, y: 574.4), CGPoint(x: 183.3, y: 588.9), CGPoint(x: 196.7, y: 602.2), CGPoint(x: 210, y: 613.3),
        CGPoint(x: 223.3, y: 622.2), CGPoint(x: 241.1, y: 631.1), CGPoint(x: 258.9, y: 636.7), CGPoint(x: 276.7, y: 641.1),
        CGPoint(x: 294.4, y: 647.8), CGPoint(x: 307.8, y: 656.7), CGPoint(x: 320, y: 670), CGPoint(x: 333.3, y: 683.3),
        CGPoint(x: 347.8, y: 694.4), CGPoint(x: 361.1, y: 703.3), CGPoint(x: 378.9, y: 712.2), CGPoint(x: 396.7, y: 720),
        CGPoint(x: 414.4, y: 724.4), CGPoint(x: 430, y: 725.6), CGPoint(x: 466.7, y: 728.9), CGPoint(x: 502.2, y: 724.4),
        CGPoint(x: 526.7, y: 702.2), CGPoint(x: 533.3, y: 666.7), CGPoint(x: 524.4, y: 635.6), CGPoint(x: 508.9, y: 617.8),
    ]
    static let scute1: [CGPoint] = [
        CGPoint(x: 357.8, y: 310), CGPoint(x: 525.6, y: 305.6), CGPoint(x: 554.4, y: 382.2), CGPoint(x: 532.2, y: 440),
        CGPoint(x: 480, y: 461.1), CGPoint(x: 353.3, y: 436.7),
    ]
    static let scute2: [CGPoint] = [
        CGPoint(x: 564.4, y: 307.8), CGPoint(x: 595.6, y: 274.4), CGPoint(x: 677.8, y: 291.1), CGPoint(x: 736.7, y: 367.8),
        CGPoint(x: 710, y: 418.9), CGPoint(x: 592.2, y: 383.3),
    ]
    static let scute3: [CGPoint] = [
        CGPoint(x: 575.6, y: 412.2), CGPoint(x: 682.2, y: 437.8), CGPoint(x: 718.9, y: 541.1), CGPoint(x: 665.6, y: 601.1),
        CGPoint(x: 561.1, y: 582.2), CGPoint(x: 511.1, y: 490),
    ]
    static let scute4: [CGPoint] = [
        CGPoint(x: 762.2, y: 415.6), CGPoint(x: 811.1, y: 460), CGPoint(x: 833.3, y: 544.4), CGPoint(x: 805.6, y: 590),
        CGPoint(x: 746.7, y: 566.7), CGPoint(x: 718.9, y: 460),
    ]
    static let rimMask: [CGPoint] = [
        CGPoint(x: -222.2, y: -222.2), CGPoint(x: 333.3, y: -222.2), CGPoint(x: 346.7, y: 277.8), CGPoint(x: 394.4, y: 355.6),
        CGPoint(x: 446.7, y: 433.3), CGPoint(x: 462.2, y: 522.2), CGPoint(x: 471.1, y: 577.8), CGPoint(x: 522.2, y: 605.6),
        CGPoint(x: 533.3, y: 666.7), CGPoint(x: 544.4, y: 1222.2), CGPoint(x: -222.2, y: 1222.2),
    ]
    static let hunkerLip = Oval(c: CGPoint(x: 577.8, y: 277.8), r: CGSize(width: 366.7, height: 390))
    static let eyeL = Oval(c: CGPoint(x: 217.8, y: 500), r: CGSize(width: 20.6, height: 35))
    static let eyeR = Oval(c: CGPoint(x: 353.9, y: 478.9), r: CGSize(width: 20, height: 34.4))
    static let glintL = Oval(c: CGPoint(x: 223.3, y: 480.6), r: CGSize(width: 6.7, height: 7.2))
    static let glintR = Oval(c: CGPoint(x: 359.4, y: 458.9), r: CGSize(width: 6.7, height: 6.7))
    static let blushL = Oval(c: CGPoint(x: 197.8, y: 561.1), r: CGSize(width: 28.9, height: 13.3))
    static let blushR = Oval(c: CGPoint(x: 380, y: 542.2), r: CGSize(width: 26.7, height: 12.2))
    static let scutes = [scute1, scute2, scute3, scute4]
    static let neckFadeFrom = CGPoint(x: 480, y: 622.2)
    static let neckFadeTo = CGPoint(x: 531.1, y: 622.2)
    static let smileA = CGPoint(x: 271.1, y: 533.3)
    static let smileB = CGPoint(x: 308.3, y: 527.8)
    static let smileC1 = CGPoint(x: 280, y: 542.2)
    static let smileC2 = CGPoint(x: 300, y: 542.2)
    static let headPivot = CGPoint(x: 366.7, y: 622.2)
    static let ground = CGPoint(x: 522.2, y: 777.8)
    static let tuckNeck = CGPoint(x: 16.7, y: 0)
    static let tuckHunker = CGPoint(x: 44.4, y: 11.1)
    static let lean = CGPoint(x: 815.6, y: 755.6)
    static let leanShift = CGPoint(x: -22.2, y: 8.9)
    static let faceCentre = CGPoint(x: 286.7, y: 505.6)
    static let designOrigin = CGPoint(x: 116.7, y: 144.4)
    static let designSize = CGPoint(x: 766.7, y: 666.7)
    static let designRect = CGRect(origin: designOrigin, size: CGSize(width: designSize.x, height: designSize.y))
    static let plateSoftness: CGFloat = 2.8
    static let plateCorner: CGFloat = 15.6
    static let smileWidth: CGFloat = 11.7
    static let faceLookX: CGFloat = 11.1
    static let faceLookY: CGFloat = 6.7
    static let rim = (color: Color(hex: 0xC4F4DC), depth: CGFloat(17.8), opacity: 0.22, fadeFrom: CGPoint(x: 711.1, y: 444.4), fadeTo: CGPoint(x: 800, y: 477.8))
    static let headShadow = (color: Color(hex: 0x0E6A55), depth: CGFloat(40), opacity: 0.24, fadeFrom: CGPoint(x: 366.7, y: 355.6), fadeTo: CGPoint(x: 427.8, y: 427.8))
    static let grainSize = 128
    static let grainOpacity: Double = 0.065
}

/// Colours sampled from the master, named by role.
enum Palette {
    static let background = Color(hex: 0xF5F3EF)
    static let eye = Color(hex: 0x242423)
    static let eyeTop = Color(hex: 0x323131)
    static let eyeBottom = Color(hex: 0x1B1B1B)
    static let glint = Color(hex: 0xFFFFFF)
    static let blush = Color(hex: 0xFF9FB0)
    static let shadow = Color(hex: 0x2A3A33)
    static let contact = Color(hex: 0x1D2A24)
    static let blendShell = Color(hex: 0x2D9F84)
    /// Sphere shading fitted to the master by fit.py: an elliptical radial gradient per part.
    enum Shade {
        static let midFoot = PartShade(c: CGPoint(x: 540.8, y: 726.4), r: CGSize(width: 87.3, height: 37.3), stops: [.init(color: Color(hex: 0x185046), location: 0.5357142857142857), .init(color: Color(hex: 0x174F44), location: 0.6071428571428571), .init(color: Color(hex: 0x175146), location: 0.6785714285714286), .init(color: Color(hex: 0x1A5448), location: 0.75), .init(color: Color(hex: 0x1C594D), location: 0.8214285714285714), .init(color: Color(hex: 0x216052), location: 0.8928571428571429), .init(color: Color(hex: 0x296A5A), location: 0.9642857142857143)], glows: [Glow(c: CGPoint(x: 584.4, y: 737.8), r: CGSize(width: 33.3, height: 16.7), color: Color(hex: 0x164E45), opacity: 0.402)])
        static let backFootL = PartShade(c: CGPoint(x: 226.7, y: 705.8), r: CGSize(width: 155.4, height: 104.7), stops: [.init(color: Color(hex: 0x7FCAA8), location: 0.32142857142857145), .init(color: Color(hex: 0x68BC99), location: 0.39285714285714285), .init(color: Color(hex: 0x4FAC89), location: 0.4642857142857143), .init(color: Color(hex: 0x3D9B7C), location: 0.5357142857142857), .init(color: Color(hex: 0x308E72), location: 0.6071428571428571), .init(color: Color(hex: 0x268168), location: 0.6785714285714286), .init(color: Color(hex: 0x1F7560), location: 0.75), .init(color: Color(hex: 0x1C6B59), location: 0.8214285714285714), .init(color: Color(hex: 0x1D6655), location: 0.8928571428571429), .init(color: Color(hex: 0x246859), location: 0.9642857142857143)], glows: [Glow(c: CGPoint(x: 251.1, y: 667.8), r: CGSize(width: 55.6, height: 55.6), color: Color(hex: 0xE0FFE2), opacity: 0.393)])
        static let backFootR = PartShade(c: CGPoint(x: 643.1, y: 717.8), r: CGSize(width: 170.8, height: 107.4), stops: [.init(color: Color(hex: 0x1D6153), location: 0.39285714285714285), .init(color: Color(hex: 0x1C6254), location: 0.4642857142857143), .init(color: Color(hex: 0x1C6A59), location: 0.5357142857142857), .init(color: Color(hex: 0x1E715E), location: 0.6071428571428571), .init(color: Color(hex: 0x25816A), location: 0.6785714285714286), .init(color: Color(hex: 0x309176), location: 0.75), .init(color: Color(hex: 0x40A183), location: 0.8214285714285714), .init(color: Color(hex: 0x5AB594), location: 0.8928571428571429), .init(color: Color(hex: 0x7BC8A8), location: 0.9642857142857143)], glows: [Glow(c: CGPoint(x: 761.1, y: 754.4), r: CGSize(width: 55.6, height: 27.8), color: Color(hex: 0x186859), opacity: 0.64), Glow(c: CGPoint(x: 804.4, y: 711.1), r: CGSize(width: 17.8, height: 33.3), color: Color(hex: 0x7FCEA9), opacity: 0.55)])
        static let shell = PartShade(c: CGPoint(x: 562.2, y: 17.8), r: CGSize(width: 826.8, height: 710.3), stops: [.init(color: Color(hex: 0xC2F8D8), location: 0.32142857142857145), .init(color: Color(hex: 0xB6F4D0), location: 0.39285714285714285), .init(color: Color(hex: 0xA7EDC7), location: 0.4642857142857143), .init(color: Color(hex: 0x94E4BD), location: 0.5357142857142857), .init(color: Color(hex: 0x81DAB4), location: 0.6071428571428571), .init(color: Color(hex: 0x5CC29F), location: 0.6785714285714286), .init(color: Color(hex: 0x46B494), location: 0.75), .init(color: Color(hex: 0x3CAE90), location: 0.8214285714285714), .init(color: Color(hex: 0x2B9F85), location: 0.8928571428571429), .init(color: Color(hex: 0x218A75), location: 0.9642857142857143)], glows: [Glow(c: CGPoint(x: 827.8, y: 351.1), r: CGSize(width: 200, height: 360), color: Color(hex: 0xA3EEC9), opacity: 0.746), Glow(c: CGPoint(x: 401.1, y: 564.4), r: CGSize(width: 133.3, height: 240), color: Color(hex: 0x0C886C), opacity: 0.632), Glow(c: CGPoint(x: 587.8, y: 724.4), r: CGSize(width: 133.3, height: 133.3), color: Color(hex: 0x005F53), opacity: 0.408), Glow(c: CGPoint(x: 614.4, y: 457.8), r: CGSize(width: 200, height: 100), color: Color(hex: 0x8ADFB8), opacity: 0.529), Glow(c: CGPoint(x: 774.4, y: 617.8), r: CGSize(width: 55.6, height: 100), color: Color(hex: 0x28A888), opacity: 0.558), Glow(c: CGPoint(x: 854.4, y: 617.8), r: CGSize(width: 55.6, height: 100), color: Color(hex: 0x6DCDAD), opacity: 0.64), Glow(c: CGPoint(x: 273.3, y: 660), r: CGSize(width: 42.2, height: 37.8), color: Color(hex: 0x62B89C), opacity: 1.0)])
        static let head = PartShade(c: CGPoint(x: 317.1, y: 197), r: CGSize(width: 536.8, height: 516.6), stops: [.init(color: Color(hex: 0xCEF9DA), location: 0.32142857142857145), .init(color: Color(hex: 0xC3F5D1), location: 0.39285714285714285), .init(color: Color(hex: 0xB6EEC7), location: 0.4642857142857143), .init(color: Color(hex: 0xA9E6BD), location: 0.5357142857142857), .init(color: Color(hex: 0x9DDEB5), location: 0.6071428571428571), .init(color: Color(hex: 0x85D0A7), location: 0.6785714285714286), .init(color: Color(hex: 0x67BD96), location: 0.75), .init(color: Color(hex: 0x4FAB88), location: 0.8214285714285714), .init(color: Color(hex: 0x3B9F80), location: 0.8928571428571429), .init(color: Color(hex: 0x2B987D), location: 0.9642857142857143)], glows: [Glow(c: CGPoint(x: 347.8, y: 631.1), r: CGSize(width: 88.9, height: 88.9), color: Color(hex: 0x1C7C5D), opacity: 0.422), Glow(c: CGPoint(x: 454.4, y: 577.8), r: CGSize(width: 55.6, height: 100), color: Color(hex: 0x96F5D3), opacity: 0.421), Glow(c: CGPoint(x: 134.4, y: 684.4), r: CGSize(width: 133.3, height: 240), color: Color(hex: 0xE6FECF), opacity: 0.519), Glow(c: CGPoint(x: 401.1, y: 391.1), r: CGSize(width: 88.9, height: 160), color: Color(hex: 0xE2FFE9), opacity: 0.263), Glow(c: CGPoint(x: 433.3, y: 702.2), r: CGSize(width: 116.7, height: 35.6), color: Color(hex: 0x1D775F), opacity: 0.6), Glow(c: CGPoint(x: 441.1, y: 708.9), r: CGSize(width: 22.2, height: 33.3), color: Color(hex: 0x1D7A62), opacity: 1.0), Glow(c: CGPoint(x: 271.1, y: 642.2), r: CGSize(width: 46.7, height: 17.8), color: Color(hex: 0x7CC4A3), opacity: 0.7)])
        static let frontFoot = PartShade(c: CGPoint(x: 507.8, y: 713.6), r: CGSize(width: 83.6, height: 66.6), stops: [.init(color: Color(hex: 0x86D9B0), location: 0.03571428571428571), .init(color: Color(hex: 0x87DAB1), location: 0.10714285714285714), .init(color: Color(hex: 0x84D8AF), location: 0.17857142857142858), .init(color: Color(hex: 0x80D6AD), location: 0.25), .init(color: Color(hex: 0x7AD2AA), location: 0.32142857142857145), .init(color: Color(hex: 0x75CEA7), location: 0.39285714285714285), .init(color: Color(hex: 0x6EC9A3), location: 0.4642857142857143), .init(color: Color(hex: 0x65C29E), location: 0.5357142857142857), .init(color: Color(hex: 0x59BA97), location: 0.6071428571428571), .init(color: Color(hex: 0x54B593), location: 0.6785714285714286), .init(color: Color(hex: 0x4FB18F), location: 0.75), .init(color: Color(hex: 0x45A889), location: 0.8214285714285714), .init(color: Color(hex: 0x40A184), location: 0.8928571428571429), .init(color: Color(hex: 0x38967B), location: 0.9642857142857143)], glows: [Glow(c: CGPoint(x: 554.4, y: 734.4), r: CGSize(width: 33.3, height: 33.3), color: Color(hex: 0xE5FFE8), opacity: 0.338), Glow(c: CGPoint(x: 447.8, y: 787.8), r: CGSize(width: 88.9, height: 160), color: Color(hex: 0x008162), opacity: 0.226), Glow(c: CGPoint(x: 535.6, y: 706.7), r: CGSize(width: 37.8, height: 31.1), color: Color(hex: 0x93DFB8), opacity: 0.5), Glow(c: CGPoint(x: 497.8, y: 768.9), r: CGSize(width: 57.8, height: 17.8), color: Color(hex: 0x2D8A72), opacity: 0.6), Glow(c: CGPoint(x: 457.8, y: 766.7), r: CGSize(width: 24.4, height: 17.8), color: Color(hex: 0x2A8670), opacity: 0.5)])
        /// The floor shadow and contact shadows, fitted to the master's paper below Moss.
        static let floor: [Glow] = [Glow(c: CGPoint(x: 566.7, y: 744.4), r: CGSize(width: 377.8, height: 45.3), color: Color(hex: 0x000000), opacity: 0.503), Glow(c: CGPoint(x: 433.3, y: 766.7), r: CGSize(width: 288.9, height: 34.7), color: Color(hex: 0x1C2304), opacity: 0.17), Glow(c: CGPoint(x: 900, y: 722.2), r: CGSize(width: 288.9, height: 57.8), color: Color(hex: 0xF8F6F1), opacity: 0.979), Glow(c: CGPoint(x: 544.4, y: 677.8), r: CGSize(width: 377.8, height: 75.6), color: Color(hex: 0xFFFFF3), opacity: 0.931), Glow(c: CGPoint(x: 188.9, y: 744.4), r: CGSize(width: 177.8, height: 35.6), color: Color(hex: 0x8B8D81), opacity: 0.115), Glow(c: CGPoint(x: 677.8, y: 744.4), r: CGSize(width: 88.9, height: 17.8), color: Color(hex: 0x30390B), opacity: 0.131), Glow(c: CGPoint(x: 507.8, y: 779.4), r: CGSize(width: 64.4, height: 4.4), color: Color(hex: 0x1D2A24), opacity: 0.4), Glow(c: CGPoint(x: 463.3, y: 774.4), r: CGSize(width: 13.3, height: 6.7), color: Color(hex: 0x1D2A24), opacity: 0.3), Glow(c: CGPoint(x: 444.4, y: 764.4), r: CGSize(width: 17.8, height: 15.6), color: Color(hex: 0x1D2A24), opacity: 0.12)]
        /// The plates: one light overlay, each plate evenly, at the opacity in geom.PLATE_OPACITY
        /// (scute1…4), calibrated in the panel.
        static let plateColor = Color(hex: 0xD6FAE6)
        static let plateOpacity: [Double] = [0.19, 0.313, 0.188, 0.166]
    }
}
