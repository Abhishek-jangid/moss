// Generated from the measurements of moss-master.png (900 px), converted to a
// 1000-unit design grid. Edit geom.py and regenerate rather than hand-editing.

import SwiftUI

enum Geometry {
    static let shadow = Oval(c: CGPoint(x: 533.3, y: 766.7), r: CGSize(width: 355.6, height: 31.1))
    static let midFoot = Oval(c: CGPoint(x: 606.7, y: 724.4), r: CGSize(width: 35.6, height: 17.8))
    static let backFootL: [CGPoint] = [
        CGPoint(x: 327.8, y: 677.8), CGPoint(x: 366.7, y: 682.2), CGPoint(x: 385.6, y: 700), CGPoint(x: 388.9, y: 724.4),
        CGPoint(x: 380, y: 738.9), CGPoint(x: 361.1, y: 750), CGPoint(x: 327.8, y: 754.4), CGPoint(x: 294.4, y: 751.1),
        CGPoint(x: 277.8, y: 741.1), CGPoint(x: 270, y: 722.2), CGPoint(x: 273.3, y: 697.8), CGPoint(x: 291.1, y: 682.2),
    ]
    static let backFootR: [CGPoint] = [
        CGPoint(x: 756.7, y: 678.9), CGPoint(x: 794.4, y: 683.3), CGPoint(x: 813.3, y: 697.8), CGPoint(x: 816.7, y: 716.7),
        CGPoint(x: 812.2, y: 735.6), CGPoint(x: 800, y: 747.8), CGPoint(x: 766.7, y: 755.6), CGPoint(x: 733.3, y: 753.3),
        CGPoint(x: 711.1, y: 745.6), CGPoint(x: 698.9, y: 731.1), CGPoint(x: 697.8, y: 711.1), CGPoint(x: 716.7, y: 685.6),
    ]
    static let frontFoot: [CGPoint] = [
        CGPoint(x: 507.8, y: 674.4), CGPoint(x: 546.7, y: 681.1), CGPoint(x: 567.8, y: 700), CGPoint(x: 574.4, y: 726.7),
        CGPoint(x: 568.9, y: 755.6), CGPoint(x: 558.9, y: 767.8), CGPoint(x: 531.1, y: 777.8), CGPoint(x: 484.4, y: 777.8),
        CGPoint(x: 454.4, y: 767.8), CGPoint(x: 445.6, y: 755.6), CGPoint(x: 442.2, y: 726.7), CGPoint(x: 448.9, y: 700),
        CGPoint(x: 470, y: 681.1),
    ]
    static let shell: [CGPoint] = [
        CGPoint(x: 275.6, y: 366.7), CGPoint(x: 288.9, y: 344.4), CGPoint(x: 312.2, y: 321.1), CGPoint(x: 334.4, y: 301.1),
        CGPoint(x: 356.7, y: 284.4), CGPoint(x: 378.9, y: 270), CGPoint(x: 401.1, y: 258.9), CGPoint(x: 423.3, y: 251.1),
        CGPoint(x: 445.6, y: 243.3), CGPoint(x: 477.8, y: 235.6), CGPoint(x: 511.1, y: 233.3), CGPoint(x: 544.4, y: 234.4),
        CGPoint(x: 577.8, y: 240), CGPoint(x: 622.2, y: 252.2), CGPoint(x: 666.7, y: 274.4), CGPoint(x: 711.1, y: 308.9),
        CGPoint(x: 744.4, y: 343.3), CGPoint(x: 777.8, y: 391.1), CGPoint(x: 800, y: 432.2), CGPoint(x: 814.4, y: 466.7),
        CGPoint(x: 831.1, y: 511.1), CGPoint(x: 843.3, y: 555.6), CGPoint(x: 848.9, y: 600), CGPoint(x: 843.3, y: 633.3),
        CGPoint(x: 831.1, y: 657.8), CGPoint(x: 811.1, y: 677.8), CGPoint(x: 777.8, y: 697.8), CGPoint(x: 711.1, y: 716.7),
        CGPoint(x: 622.2, y: 724.4), CGPoint(x: 533.3, y: 722.2), CGPoint(x: 444.4, y: 688.9), CGPoint(x: 355.6, y: 600),
        CGPoint(x: 288.9, y: 466.7),
    ]
    static let neck: [CGPoint] = [
        CGPoint(x: 257.8, y: 622.2), CGPoint(x: 273.3, y: 655.6), CGPoint(x: 297.8, y: 682.2), CGPoint(x: 327.8, y: 708.9),
        CGPoint(x: 388.9, y: 724.4), CGPoint(x: 488.9, y: 727.8), CGPoint(x: 555.6, y: 720), CGPoint(x: 527.8, y: 664.4),
        CGPoint(x: 488.9, y: 608.9), CGPoint(x: 438.9, y: 555.6), CGPoint(x: 366.7, y: 600),
    ]
    static let head: [CGPoint] = [
        CGPoint(x: 151.1, y: 502.2), CGPoint(x: 164.4, y: 444.4), CGPoint(x: 197.8, y: 400), CGPoint(x: 230, y: 377.8),
        CGPoint(x: 266.7, y: 364.4), CGPoint(x: 333.3, y: 363.3), CGPoint(x: 373.3, y: 376.7), CGPoint(x: 402.2, y: 400),
        CGPoint(x: 423.3, y: 431.1), CGPoint(x: 435.6, y: 464.4), CGPoint(x: 441.1, y: 500), CGPoint(x: 443.3, y: 538.9),
        CGPoint(x: 450, y: 568.9), CGPoint(x: 460, y: 591.1), CGPoint(x: 444.4, y: 613.3), CGPoint(x: 400, y: 630),
        CGPoint(x: 333.3, y: 648.9), CGPoint(x: 266.7, y: 644.4), CGPoint(x: 227.8, y: 624.4), CGPoint(x: 193.3, y: 600),
        CGPoint(x: 162.2, y: 555.6),
    ]
    static let scute1: [CGPoint] = [
        CGPoint(x: 551.1, y: 370), CGPoint(x: 550, y: 394.4), CGPoint(x: 538.9, y: 415.6), CGPoint(x: 524.4, y: 433.3),
        CGPoint(x: 506.7, y: 450), CGPoint(x: 484.4, y: 461.1), CGPoint(x: 460, y: 462.2), CGPoint(x: 436.7, y: 460),
        CGPoint(x: 413.3, y: 455.6), CGPoint(x: 387.8, y: 441.1), CGPoint(x: 368.9, y: 416.7), CGPoint(x: 360, y: 391.1),
        CGPoint(x: 357.8, y: 366.7), CGPoint(x: 362.2, y: 344.4), CGPoint(x: 378.9, y: 322.2), CGPoint(x: 401.1, y: 311.1),
        CGPoint(x: 423.3, y: 306.7), CGPoint(x: 443.3, y: 304.4), CGPoint(x: 460, y: 305.6), CGPoint(x: 476.7, y: 307.8),
        CGPoint(x: 495.6, y: 308.9), CGPoint(x: 515.6, y: 315.6), CGPoint(x: 532.2, y: 330), CGPoint(x: 543.3, y: 347.8),
    ]
    static let scute2: [CGPoint] = [
        CGPoint(x: 722.2, y: 346.7), CGPoint(x: 728.9, y: 365.6), CGPoint(x: 725.6, y: 386.7), CGPoint(x: 714.4, y: 403.3),
        CGPoint(x: 695.6, y: 413.3), CGPoint(x: 674.4, y: 412.2), CGPoint(x: 657.8, y: 405.6), CGPoint(x: 642.2, y: 401.1),
        CGPoint(x: 628.9, y: 395.6), CGPoint(x: 614.4, y: 390), CGPoint(x: 598.9, y: 380), CGPoint(x: 587.8, y: 365.6),
        CGPoint(x: 576.7, y: 346.7), CGPoint(x: 568.9, y: 323.3), CGPoint(x: 574.4, y: 298.9), CGPoint(x: 593.3, y: 283.3),
        CGPoint(x: 617.8, y: 277.8), CGPoint(x: 640, y: 281.1), CGPoint(x: 657.8, y: 286.7), CGPoint(x: 671.1, y: 293.3),
        CGPoint(x: 684.4, y: 301.1), CGPoint(x: 694.4, y: 308.9), CGPoint(x: 703.3, y: 320), CGPoint(x: 712.2, y: 332.2),
    ]
    static let scute3: [CGPoint] = [
        CGPoint(x: 702.2, y: 491.1), CGPoint(x: 708.9, y: 513.3), CGPoint(x: 708.9, y: 541.1), CGPoint(x: 696.7, y: 564.4),
        CGPoint(x: 676.7, y: 582.2), CGPoint(x: 651.1, y: 594.4), CGPoint(x: 623.3, y: 595.6), CGPoint(x: 597.8, y: 590),
        CGPoint(x: 572.2, y: 581.1), CGPoint(x: 550, y: 564.4), CGPoint(x: 534.4, y: 542.2), CGPoint(x: 523.3, y: 516.7),
        CGPoint(x: 520, y: 491.1), CGPoint(x: 528.9, y: 465.6), CGPoint(x: 545.6, y: 445.6), CGPoint(x: 563.3, y: 431.1),
        CGPoint(x: 583.3, y: 420), CGPoint(x: 604.4, y: 417.8), CGPoint(x: 623.3, y: 422.2), CGPoint(x: 640, y: 427.8),
        CGPoint(x: 655.6, y: 434.4), CGPoint(x: 672.2, y: 442.2), CGPoint(x: 685.6, y: 455.6), CGPoint(x: 694.4, y: 472.2),
    ]
    static let scute4: [CGPoint] = [
        CGPoint(x: 822.2, y: 501.1), CGPoint(x: 826.7, y: 511.1), CGPoint(x: 830, y: 525.6), CGPoint(x: 830, y: 544.4),
        CGPoint(x: 823.3, y: 563.3), CGPoint(x: 807.8, y: 578.9), CGPoint(x: 786.7, y: 582.2), CGPoint(x: 767.8, y: 573.3),
        CGPoint(x: 752.2, y: 560), CGPoint(x: 742.2, y: 545.6), CGPoint(x: 735.6, y: 530), CGPoint(x: 732.2, y: 515.6),
        CGPoint(x: 728.9, y: 501.1), CGPoint(x: 724.4, y: 484.4), CGPoint(x: 723.3, y: 464.4), CGPoint(x: 731.1, y: 445.6),
        CGPoint(x: 746.7, y: 431.1), CGPoint(x: 766.7, y: 426.7), CGPoint(x: 786.7, y: 435.6), CGPoint(x: 800, y: 451.1),
        CGPoint(x: 808.9, y: 463.3), CGPoint(x: 813.3, y: 474.4), CGPoint(x: 816.7, y: 484.4), CGPoint(x: 818.9, y: 492.2),
    ]
    static let rimMask: [CGPoint] = [
        CGPoint(x: -222.2, y: -222.2), CGPoint(x: 333.3, y: -222.2), CGPoint(x: 346.7, y: 277.8), CGPoint(x: 394.4, y: 355.6),
        CGPoint(x: 446.7, y: 433.3), CGPoint(x: 462.2, y: 522.2), CGPoint(x: 482.2, y: 594.4), CGPoint(x: 488.9, y: 655.6),
        CGPoint(x: 522.2, y: 688.9), CGPoint(x: 544.4, y: 1222.2), CGPoint(x: -222.2, y: 1222.2),
    ]
    static let shellOpening = Oval(c: CGPoint(x: 355.6, y: 533.3), r: CGSize(width: 105.6, height: 133.3))
    static let eyeL = Oval(c: CGPoint(x: 217.8, y: 500), r: CGSize(width: 20.6, height: 35))
    static let eyeR = Oval(c: CGPoint(x: 353.9, y: 478.9), r: CGSize(width: 20, height: 34.4))
    static let glintL = Oval(c: CGPoint(x: 223.3, y: 480.6), r: CGSize(width: 6.7, height: 7.2))
    static let glintR = Oval(c: CGPoint(x: 359.4, y: 458.9), r: CGSize(width: 6.7, height: 6.7))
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
    static let plateSoftness: CGFloat = 2.8
    static let smileWidth: CGFloat = 8.3
    static let smileDepth: CGFloat = 23.3
    static let faceLookX: CGFloat = 11.1
    static let faceLookY: CGFloat = 6.7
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
        static let midFoot = PartShade(c: CGPoint(x: 566.7, y: 724.4), r: CGSize(width: 53.1, height: 26.6), stops: [], glows: [])
        static let backFootL = PartShade(c: CGPoint(x: 232.3, y: 701.8), r: CGSize(width: 147.7, height: 94.8), stops: [.init(color: Color(hex: 0x76C4A2), location: 0.32142857142857145), .init(color: Color(hex: 0x63B996), location: 0.39285714285714285), .init(color: Color(hex: 0x4EAB89), location: 0.4642857142857143), .init(color: Color(hex: 0x3E9E7E), location: 0.5357142857142857), .init(color: Color(hex: 0x329174), location: 0.6071428571428571), .init(color: Color(hex: 0x29866C), location: 0.6785714285714286), .init(color: Color(hex: 0x217963), location: 0.75), .init(color: Color(hex: 0x1D6F5C), location: 0.8214285714285714), .init(color: Color(hex: 0x1C6958), location: 0.8928571428571429), .init(color: Color(hex: 0x1F6656), location: 0.9642857142857143)], glows: [Glow(c: CGPoint(x: 254.4, y: 747.8), r: CGSize(width: 55.6, height: 55.6), color: Color(hex: 0xC0EED8), opacity: 0.15)])
        static let backFootR = PartShade(c: CGPoint(x: 636, y: 717.3), r: CGSize(width: 175.3, height: 112.1), stops: [.init(color: Color(hex: 0x1C6253), location: 0.4642857142857143), .init(color: Color(hex: 0x1B6656), location: 0.5357142857142857), .init(color: Color(hex: 0x1E705E), location: 0.6071428571428571), .init(color: Color(hex: 0x237E67), location: 0.6785714285714286), .init(color: Color(hex: 0x2E8F74), location: 0.75), .init(color: Color(hex: 0x3C9E81), location: 0.8214285714285714), .init(color: Color(hex: 0x56B392), location: 0.8928571428571429), .init(color: Color(hex: 0x77C7A5), location: 0.9642857142857143)], glows: [Glow(c: CGPoint(x: 764.4, y: 751.1), r: CGSize(width: 55.6, height: 27.8), color: Color(hex: 0x156B5B), opacity: 0.488)])
        static let shell = PartShade(c: CGPoint(x: 562.2, y: 17.8), r: CGSize(width: 826.8, height: 710.3), stops: [.init(color: Color(hex: 0xC2F8D8), location: 0.32142857142857145), .init(color: Color(hex: 0xB6F4D0), location: 0.39285714285714285), .init(color: Color(hex: 0xA6EDC6), location: 0.4642857142857143), .init(color: Color(hex: 0x94E4BD), location: 0.5357142857142857), .init(color: Color(hex: 0x83DBB5), location: 0.6071428571428571), .init(color: Color(hex: 0x5CC2A0), location: 0.6785714285714286), .init(color: Color(hex: 0x46B494), location: 0.75), .init(color: Color(hex: 0x3DAF90), location: 0.8214285714285714), .init(color: Color(hex: 0x2B9F85), location: 0.8928571428571429), .init(color: Color(hex: 0x218B75), location: 0.9642857142857143)], glows: [Glow(c: CGPoint(x: 831.1, y: 377.8), r: CGSize(width: 200, height: 360), color: Color(hex: 0xADF5CF), opacity: 0.578), Glow(c: CGPoint(x: 404.4, y: 564.4), r: CGSize(width: 133.3, height: 240), color: Color(hex: 0x0D8A6D), opacity: 0.626), Glow(c: CGPoint(x: 591.1, y: 724.4), r: CGSize(width: 133.3, height: 133.3), color: Color(hex: 0x006357), opacity: 0.458), Glow(c: CGPoint(x: 617.8, y: 484.4), r: CGSize(width: 200, height: 100), color: Color(hex: 0x91E6BD), opacity: 0.325)])
        static let neck = PartShade(c: CGPoint(x: 385.7, y: 490.9), r: CGSize(width: 406.7, height: 230.7), stops: [.init(color: Color(hex: 0x2A987E), location: 0.4642857142857143), .init(color: Color(hex: 0x56BA99), location: 0.5357142857142857), .init(color: Color(hex: 0x4FB392), location: 0.6071428571428571), .init(color: Color(hex: 0x3BA182), location: 0.6785714285714286), .init(color: Color(hex: 0x319579), location: 0.75), .init(color: Color(hex: 0x2A8D73), location: 0.8214285714285714), .init(color: Color(hex: 0x26826B), location: 0.8928571428571429), .init(color: Color(hex: 0x217560), location: 0.9642857142857143)], glows: [Glow(c: CGPoint(x: 364.4, y: 657.8), r: CGSize(width: 88.9, height: 44.4), color: Color(hex: 0x339072), opacity: 0.862), Glow(c: CGPoint(x: 257.8, y: 737.8), r: CGSize(width: 88.9, height: 88.9), color: Color(hex: 0xB6FFE1), opacity: 0.389), Glow(c: CGPoint(x: 457.8, y: 611.1), r: CGSize(width: 40, height: 31.1), color: Color(hex: 0x70C8A4), opacity: 0.85)])
        static let head = PartShade(c: CGPoint(x: 305.6, y: 236.3), r: CGSize(width: 442.4, height: 411.9), stops: [.init(color: Color(hex: 0xCEF9DA), location: 0.32142857142857145), .init(color: Color(hex: 0xC4F5D2), location: 0.39285714285714285), .init(color: Color(hex: 0xBAEFC9), location: 0.4642857142857143), .init(color: Color(hex: 0xAFE9C1), location: 0.5357142857142857), .init(color: Color(hex: 0xA5E3BA), location: 0.6071428571428571), .init(color: Color(hex: 0x9BDDB4), location: 0.6785714285714286), .init(color: Color(hex: 0x88D2A8), location: 0.75), .init(color: Color(hex: 0x6FC39A), location: 0.8214285714285714), .init(color: Color(hex: 0x59B38D), location: 0.8928571428571429), .init(color: Color(hex: 0x46A381), location: 0.9642857142857143)], glows: [Glow(c: CGPoint(x: 454.4, y: 581.1), r: CGSize(width: 55.6, height: 100), color: Color(hex: 0x85D8B5), opacity: 0.792), Glow(c: CGPoint(x: 347.8, y: 661.1), r: CGSize(width: 133.3, height: 133.3), color: Color(hex: 0x047459), opacity: 0.287), Glow(c: CGPoint(x: 161.1, y: 634.4), r: CGSize(width: 88.9, height: 160), color: Color(hex: 0xBCE5BD), opacity: 0.61)])
        static let frontFoot = PartShade(c: CGPoint(x: 508.3, y: 720.2), r: CGSize(width: 72, height: 56.9), stops: [.init(color: Color(hex: 0x84D8AF), location: 0.03571428571428571), .init(color: Color(hex: 0x83D8AF), location: 0.10714285714285714), .init(color: Color(hex: 0x81D7AE), location: 0.17857142857142858), .init(color: Color(hex: 0x7DD5AC), location: 0.25), .init(color: Color(hex: 0x7BD3AA), location: 0.32142857142857145), .init(color: Color(hex: 0x78D1A9), location: 0.39285714285714285), .init(color: Color(hex: 0x74CDA6), location: 0.4642857142857143), .init(color: Color(hex: 0x6FCAA4), location: 0.5357142857142857), .init(color: Color(hex: 0x67C49F), location: 0.6071428571428571), .init(color: Color(hex: 0x5FBE9A), location: 0.6785714285714286), .init(color: Color(hex: 0x57B795), location: 0.75), .init(color: Color(hex: 0x46A98A), location: 0.8214285714285714), .init(color: Color(hex: 0x3A9B7F), location: 0.8928571428571429), .init(color: Color(hex: 0x399A7E), location: 0.9642857142857143)], glows: [Glow(c: CGPoint(x: 554.4, y: 734.4), r: CGSize(width: 33.3, height: 33.3), color: Color(hex: 0xA4EBC1), opacity: 0.569)])
        /// The plates: one light overlay, each plate evenly, at the opacity its edge step in the
        /// master gives (scute1…4).
        static let plateColor = Color(hex: 0xD6FAE6)
        static let plateOpacity: [Double] = [0.176, 0.274, 0.168, 0.139]
    }
}
