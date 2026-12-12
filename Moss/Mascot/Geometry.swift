// Generated from the measurements of moss-master.png (900 px), converted to a
// 1000-unit design grid. Edit geom.py and regenerate rather than hand-editing.

import SwiftUI

enum Geometry {
    static let shadow = Oval(c: CGPoint(x: 533.3, y: 766.7), r: CGSize(width: 355.6, height: 31.1))
    static let midFoot = Oval(c: CGPoint(x: 606.7, y: 724.4), r: CGSize(width: 33.3, height: 16.7))
    static let backFootL = Oval(c: CGPoint(x: 327.8, y: 715.6), r: CGSize(width: 57.8, height: 38.9), exponent: 2.6)
    static let backFootR = Oval(c: CGPoint(x: 755.6, y: 717.8), r: CGSize(width: 60, height: 37.8), exponent: 2.6)
    static let frontFoot = Oval(c: CGPoint(x: 507.8, y: 726.7), r: CGSize(width: 65.6, height: 52.2), exponent: 2.6)
    static let shell: [CGPoint] = [
        CGPoint(x: 288.9, y: 344.4), CGPoint(x: 312.2, y: 321.1), CGPoint(x: 334.4, y: 301.1), CGPoint(x: 356.7, y: 284.4),
        CGPoint(x: 378.9, y: 270), CGPoint(x: 401.1, y: 258.9), CGPoint(x: 423.3, y: 251.1), CGPoint(x: 445.6, y: 243.3),
        CGPoint(x: 477.8, y: 235.6), CGPoint(x: 511.1, y: 233.3), CGPoint(x: 544.4, y: 234.4), CGPoint(x: 577.8, y: 240),
        CGPoint(x: 622.2, y: 252.2), CGPoint(x: 666.7, y: 274.4), CGPoint(x: 711.1, y: 308.9), CGPoint(x: 744.4, y: 343.3),
        CGPoint(x: 777.8, y: 391.1), CGPoint(x: 800, y: 432.2), CGPoint(x: 814.4, y: 466.7), CGPoint(x: 831.1, y: 511.1),
        CGPoint(x: 843.3, y: 555.6), CGPoint(x: 848.9, y: 600), CGPoint(x: 843.3, y: 633.3), CGPoint(x: 831.1, y: 657.8),
        CGPoint(x: 811.1, y: 677.8), CGPoint(x: 777.8, y: 697.8), CGPoint(x: 711.1, y: 716.7), CGPoint(x: 622.2, y: 724.4),
        CGPoint(x: 533.3, y: 722.2), CGPoint(x: 444.4, y: 688.9), CGPoint(x: 355.6, y: 600), CGPoint(x: 288.9, y: 466.7),
        CGPoint(x: 274.4, y: 400), CGPoint(x: 271.1, y: 375.6), CGPoint(x: 277.8, y: 357.8),
    ]
    static let neck: [CGPoint] = [
        CGPoint(x: 251.1, y: 624.4), CGPoint(x: 264.4, y: 652.2), CGPoint(x: 274.4, y: 666.7), CGPoint(x: 286.7, y: 676.7),
        CGPoint(x: 311.1, y: 680), CGPoint(x: 333.3, y: 685.6), CGPoint(x: 366.7, y: 706.7), CGPoint(x: 391.1, y: 715.6),
        CGPoint(x: 488.9, y: 722.2), CGPoint(x: 555.6, y: 720), CGPoint(x: 535.6, y: 686.7), CGPoint(x: 511.1, y: 653.3),
        CGPoint(x: 498.9, y: 628.9), CGPoint(x: 492.2, y: 612.2), CGPoint(x: 481.1, y: 602.2), CGPoint(x: 471.1, y: 596.7),
        CGPoint(x: 462.2, y: 588.9), CGPoint(x: 456.7, y: 580), CGPoint(x: 451.1, y: 571.1), CGPoint(x: 442.2, y: 558.9),
        CGPoint(x: 388.9, y: 594.4), CGPoint(x: 333.3, y: 608.9),
    ]
    static let head: [CGPoint] = [
        CGPoint(x: 151.1, y: 502.2), CGPoint(x: 164.4, y: 444.4), CGPoint(x: 197.8, y: 400), CGPoint(x: 230, y: 377.8),
        CGPoint(x: 266.7, y: 364.4), CGPoint(x: 333.3, y: 363.3), CGPoint(x: 373.3, y: 376.7), CGPoint(x: 402.2, y: 400),
        CGPoint(x: 423.3, y: 431.1), CGPoint(x: 435.6, y: 464.4), CGPoint(x: 441.1, y: 500), CGPoint(x: 443.3, y: 538.9),
        CGPoint(x: 444.4, y: 564.4), CGPoint(x: 450, y: 573.3), CGPoint(x: 454.4, y: 582.2), CGPoint(x: 460, y: 588.9),
        CGPoint(x: 467.8, y: 594.4), CGPoint(x: 474.4, y: 600), CGPoint(x: 466.7, y: 608.9), CGPoint(x: 444.4, y: 618.9),
        CGPoint(x: 413.3, y: 628.9), CGPoint(x: 377.8, y: 638.9), CGPoint(x: 333.3, y: 645.6), CGPoint(x: 266.7, y: 644.4),
        CGPoint(x: 227.8, y: 624.4), CGPoint(x: 193.3, y: 600), CGPoint(x: 162.2, y: 555.6),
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
    static let shellOpening = Oval(c: CGPoint(x: 355.6, y: 533.3), r: CGSize(width: 105.6, height: 133.3))
    static let eyeL = Oval(c: CGPoint(x: 217.8, y: 500), r: CGSize(width: 20.6, height: 35))
    static let eyeR = Oval(c: CGPoint(x: 353.9, y: 478.9), r: CGSize(width: 20, height: 34.4))
    static let glintL = Oval(c: CGPoint(x: 223.3, y: 480.6), r: CGSize(width: 6.7, height: 7.2))
    static let glintR = Oval(c: CGPoint(x: 359.4, y: 458.9), r: CGSize(width: 6.7, height: 6.7))
    static let blushL = Oval(c: CGPoint(x: 197.8, y: 561.1), r: CGSize(width: 28.9, height: 13.3))
    static let blushR = Oval(c: CGPoint(x: 380, y: 542.2), r: CGSize(width: 26.7, height: 12.2))
    static let scutes = [scute1, scute2, scute3, scute4]
    static let headFadeFrom = CGPoint(x: 0, y: 608.9)
    static let headFadeTo = CGPoint(x: 0, y: 657.8)
    static let smileA = CGPoint(x: 271.1, y: 533.3)
    static let smileB = CGPoint(x: 308.3, y: 527.8)
    static let smileC1 = CGPoint(x: 280, y: 542.2)
    static let smileC2 = CGPoint(x: 300, y: 542.2)
    static let headPivot = CGPoint(x: 366.7, y: 622.2)
    static let ground = CGPoint(x: 522.2, y: 777.8)
    static let tuckShift = CGPoint(x: 333.3, y: 44.4)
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
    static let roll = Glow(c: CGPoint(x: 475.6, y: 616.7), r: CGSize(width: 57.8, height: 44.4), color: Color(hex: 0x6DC4A2), opacity: 0.2)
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
    static let opening = Color(hex: 0x0F5A4A)
    /// Sphere shading fitted to the master by fit.py: an elliptical radial gradient per part.
    enum Shade {
        static let midFoot = PartShade(c: CGPoint(x: 560.9, y: 724.4), r: CGSize(width: 68.2, height: 34.1), stops: [.init(color: Color(hex: 0x174F45), location: 0.39285714285714285), .init(color: Color(hex: 0x175046), location: 0.4642857142857143), .init(color: Color(hex: 0x164F44), location: 0.5357142857142857), .init(color: Color(hex: 0x185247), location: 0.6071428571428571), .init(color: Color(hex: 0x1A5448), location: 0.6785714285714286), .init(color: Color(hex: 0x1A564A), location: 0.75), .init(color: Color(hex: 0x1E5B4F), location: 0.8214285714285714), .init(color: Color(hex: 0x226153), location: 0.8928571428571429), .init(color: Color(hex: 0x296A5A), location: 0.9642857142857143)], glows: [Glow(c: CGPoint(x: 561.1, y: 737.8), r: CGSize(width: 55.6, height: 27.8), color: Color(hex: 0x164E45), opacity: 0.266)])
        static let backFootL = PartShade(c: CGPoint(x: 226.7, y: 705.8), r: CGSize(width: 155.4, height: 104.7), stops: [.init(color: Color(hex: 0x7FCAA8), location: 0.32142857142857145), .init(color: Color(hex: 0x68BC99), location: 0.39285714285714285), .init(color: Color(hex: 0x4FAC89), location: 0.4642857142857143), .init(color: Color(hex: 0x3D9B7C), location: 0.5357142857142857), .init(color: Color(hex: 0x308E72), location: 0.6071428571428571), .init(color: Color(hex: 0x268168), location: 0.6785714285714286), .init(color: Color(hex: 0x1F7560), location: 0.75), .init(color: Color(hex: 0x1C6B59), location: 0.8214285714285714), .init(color: Color(hex: 0x1D6655), location: 0.8928571428571429), .init(color: Color(hex: 0x246859), location: 0.9642857142857143)], glows: [Glow(c: CGPoint(x: 251.1, y: 667.8), r: CGSize(width: 55.6, height: 55.6), color: Color(hex: 0xE0FFE2), opacity: 0.393)])
        static let backFootR = PartShade(c: CGPoint(x: 643.1, y: 717.8), r: CGSize(width: 170.8, height: 107.4), stops: [.init(color: Color(hex: 0x1D6153), location: 0.39285714285714285), .init(color: Color(hex: 0x1C6254), location: 0.4642857142857143), .init(color: Color(hex: 0x1C6A59), location: 0.5357142857142857), .init(color: Color(hex: 0x1E715E), location: 0.6071428571428571), .init(color: Color(hex: 0x25816A), location: 0.6785714285714286), .init(color: Color(hex: 0x309176), location: 0.75), .init(color: Color(hex: 0x40A183), location: 0.8214285714285714), .init(color: Color(hex: 0x5AB594), location: 0.8928571428571429), .init(color: Color(hex: 0x7BC8A8), location: 0.9642857142857143)], glows: [Glow(c: CGPoint(x: 761.1, y: 754.4), r: CGSize(width: 55.6, height: 27.8), color: Color(hex: 0x186859), opacity: 0.64)])
        static let shell = PartShade(c: CGPoint(x: 562.2, y: 17.8), r: CGSize(width: 826.8, height: 710.3), stops: [.init(color: Color(hex: 0xC2F8D8), location: 0.32142857142857145), .init(color: Color(hex: 0xB6F4D0), location: 0.39285714285714285), .init(color: Color(hex: 0xA7EDC7), location: 0.4642857142857143), .init(color: Color(hex: 0x94E4BD), location: 0.5357142857142857), .init(color: Color(hex: 0x81DAB4), location: 0.6071428571428571), .init(color: Color(hex: 0x5CC29F), location: 0.6785714285714286), .init(color: Color(hex: 0x46B494), location: 0.75), .init(color: Color(hex: 0x3CAE90), location: 0.8214285714285714), .init(color: Color(hex: 0x2B9F85), location: 0.8928571428571429), .init(color: Color(hex: 0x218A75), location: 0.9642857142857143)], glows: [Glow(c: CGPoint(x: 827.8, y: 351.1), r: CGSize(width: 200, height: 360), color: Color(hex: 0xA3EEC9), opacity: 0.746), Glow(c: CGPoint(x: 401.1, y: 564.4), r: CGSize(width: 133.3, height: 240), color: Color(hex: 0x0C886C), opacity: 0.632), Glow(c: CGPoint(x: 587.8, y: 724.4), r: CGSize(width: 133.3, height: 133.3), color: Color(hex: 0x005F53), opacity: 0.408), Glow(c: CGPoint(x: 614.4, y: 457.8), r: CGSize(width: 200, height: 100), color: Color(hex: 0x8ADFB8), opacity: 0.529), Glow(c: CGPoint(x: 774.4, y: 617.8), r: CGSize(width: 55.6, height: 100), color: Color(hex: 0x28A888), opacity: 0.558), Glow(c: CGPoint(x: 854.4, y: 617.8), r: CGSize(width: 55.6, height: 100), color: Color(hex: 0x6DCDAD), opacity: 0.64)])
        static let neck = PartShade(c: CGPoint(x: 385.7, y: 480.1), r: CGSize(width: 425.6, height: 241.4), stops: [.init(color: Color(hex: 0x219178), location: 0.4642857142857143), .init(color: Color(hex: 0x51B596), location: 0.5357142857142857), .init(color: Color(hex: 0x52B897), location: 0.6071428571428571), .init(color: Color(hex: 0x40A788), location: 0.6785714285714286), .init(color: Color(hex: 0x32977A), location: 0.75), .init(color: Color(hex: 0x2A8D73), location: 0.8214285714285714), .init(color: Color(hex: 0x27836B), location: 0.8928571428571429), .init(color: Color(hex: 0x217560), location: 0.9642857142857143)], glows: [Glow(c: CGPoint(x: 334.4, y: 664.4), r: CGSize(width: 88.9, height: 44.4), color: Color(hex: 0x359175), opacity: 0.952), Glow(c: CGPoint(x: 521.1, y: 717.8), r: CGSize(width: 133.3, height: 66.7), color: Color(hex: 0x007A69), opacity: 0.989), Glow(c: CGPoint(x: 333.3, y: 642.2), r: CGSize(width: 83.3, height: 31.1), color: Color(hex: 0x399576), opacity: 0.7), Glow(c: CGPoint(x: 327.8, y: 676.7), r: CGSize(width: 44.4, height: 8.9), color: Color(hex: 0x439E80), opacity: 0.6)])
        static let head = PartShade(c: CGPoint(x: 305.6, y: 219.3), r: CGSize(width: 464.7, height: 429.6), stops: [.init(color: Color(hex: 0xCFFADC), location: 0.32142857142857145), .init(color: Color(hex: 0xC8F6D5), location: 0.39285714285714285), .init(color: Color(hex: 0xBCF1CC), location: 0.4642857142857143), .init(color: Color(hex: 0xB1EBC3), location: 0.5357142857142857), .init(color: Color(hex: 0xA7E4BB), location: 0.6071428571428571), .init(color: Color(hex: 0x9DDEB5), location: 0.6785714285714286), .init(color: Color(hex: 0x8AD3AA), location: 0.75), .init(color: Color(hex: 0x70C49B), location: 0.8214285714285714), .init(color: Color(hex: 0x5AB38E), location: 0.8928571428571429), .init(color: Color(hex: 0x46A381), location: 0.9642857142857143)], glows: [Glow(c: CGPoint(x: 454.4, y: 581.1), r: CGSize(width: 55.6, height: 100), color: Color(hex: 0x8ADEBA), opacity: 0.695), Glow(c: CGPoint(x: 347.8, y: 634.4), r: CGSize(width: 88.9, height: 88.9), color: Color(hex: 0x0D7A5D), opacity: 0.362), Glow(c: CGPoint(x: 161.1, y: 634.4), r: CGSize(width: 88.9, height: 160), color: Color(hex: 0xBCE6BB), opacity: 0.602)])
        static let frontFoot = PartShade(c: CGPoint(x: 507.8, y: 713.6), r: CGSize(width: 83.6, height: 66.6), stops: [.init(color: Color(hex: 0x86D9B0), location: 0.03571428571428571), .init(color: Color(hex: 0x87DAB1), location: 0.10714285714285714), .init(color: Color(hex: 0x84D8AF), location: 0.17857142857142858), .init(color: Color(hex: 0x80D6AD), location: 0.25), .init(color: Color(hex: 0x7AD2AA), location: 0.32142857142857145), .init(color: Color(hex: 0x75CEA7), location: 0.39285714285714285), .init(color: Color(hex: 0x6EC9A3), location: 0.4642857142857143), .init(color: Color(hex: 0x65C29E), location: 0.5357142857142857), .init(color: Color(hex: 0x59BA97), location: 0.6071428571428571), .init(color: Color(hex: 0x54B593), location: 0.6785714285714286), .init(color: Color(hex: 0x4FB18F), location: 0.75), .init(color: Color(hex: 0x45A889), location: 0.8214285714285714), .init(color: Color(hex: 0x40A184), location: 0.8928571428571429), .init(color: Color(hex: 0x38967B), location: 0.9642857142857143)], glows: [Glow(c: CGPoint(x: 554.4, y: 734.4), r: CGSize(width: 33.3, height: 33.3), color: Color(hex: 0xE5FFE8), opacity: 0.338), Glow(c: CGPoint(x: 447.8, y: 787.8), r: CGSize(width: 88.9, height: 160), color: Color(hex: 0x008162), opacity: 0.226)])
        /// The floor shadow and contact shadows, fitted to the master's paper below Moss.
        static let floor: [Glow] = [Glow(c: CGPoint(x: 566.7, y: 744.4), r: CGSize(width: 377.8, height: 45.3), color: Color(hex: 0x000000), opacity: 0.503), Glow(c: CGPoint(x: 433.3, y: 766.7), r: CGSize(width: 288.9, height: 34.7), color: Color(hex: 0x1C2304), opacity: 0.17), Glow(c: CGPoint(x: 900, y: 722.2), r: CGSize(width: 288.9, height: 57.8), color: Color(hex: 0xF8F6F1), opacity: 0.979), Glow(c: CGPoint(x: 544.4, y: 677.8), r: CGSize(width: 377.8, height: 75.6), color: Color(hex: 0xFFFFF3), opacity: 0.931), Glow(c: CGPoint(x: 188.9, y: 744.4), r: CGSize(width: 177.8, height: 35.6), color: Color(hex: 0x8B8D81), opacity: 0.115), Glow(c: CGPoint(x: 677.8, y: 744.4), r: CGSize(width: 88.9, height: 17.8), color: Color(hex: 0x30390B), opacity: 0.131)]
        /// The plates: one light overlay, each plate evenly, at the opacity in geom.PLATE_OPACITY
        /// (scute1…4), calibrated in the panel.
        static let plateColor = Color(hex: 0xD6FAE6)
        static let plateOpacity: [Double] = [0.19, 0.313, 0.188, 0.166]
    }
}
