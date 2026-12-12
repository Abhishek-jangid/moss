# Moss, measured from moss-master.png (900 px square) on a grid, in master pixels.
# gen_swift.py converts every number to the 1000-unit design grid (x 10/9).
# Single source for the Swift Geometry enum and the cloud preview.

SHAPES = dict(
    shadow=('oval', (480, 690), (320, 28)),
    # Feet: centres and radii from the master's edges (outline rows and columns); tops are hidden.
    midFoot=('oval', (546, 652), (32, 16)),
    backFootL=('oval', (295, 644), (52, 34)),
    backFootR=('oval', (681, 645), (54, 34)),
    frontFoot=('oval', (457, 654), (59, 47)),
    # Shell: the dome's outline from the master's top and right edges; its base is the dark band
    # down to y 650 between the feet. The left part runs behind the head and neck.
    shell=('smooth', [(245, 335), (255, 315), (280, 286), (320, 253), (380, 223), (460, 209),
                      (540, 220), (600, 247), (660, 298), (700, 352), (733, 420), (754, 480),
                      (764, 540), (756, 580), (736, 606), (700, 628), (640, 645), (560, 652),
                      (480, 650), (400, 620), (320, 540), (260, 420)]),
    # The neck: a dark mass under the chin that merges into the shell's base (no lit neck shows).
    neck=('smooth', [(232, 560), (237, 590), (252, 618), (290, 642), (350, 652), (440, 655),
                     (500, 648), (470, 600), (420, 540), (395, 500), (330, 540)]),
    # Head: left and top edges from the outline; right edge where the shell's shadow starts.
    head=('smooth', [(136, 452), (148, 400), (178, 360), (207, 340), (240, 328), (290, 325),
                     (335, 335), (370, 358), (392, 405), (399, 460), (392, 515), (360, 556),
                     (300, 584), (240, 580), (205, 562), (174, 540), (146, 500)]),
    scute1=('rounded', [(330, 300), (380, 275), (470, 280), (497, 340), (465, 405), (345, 400)]),
    scute2=('rounded', [(520, 272), (585, 250), (645, 285), (660, 345), (615, 375), (525, 345)]),
    scute3=('rounded', [(470, 415), (530, 378), (615, 388), (642, 450), (615, 515), (495, 505)]),
    scute4=('rounded', [(660, 405), (712, 378), (748, 425), (755, 495), (712, 522), (662, 480)]),
    # The shell's front rim, extended into a region. The head layer is clipped to it once,
    # so the head can slide into the shell without a seam.
    rimMask=('poly', [(-200, -200), (300, -200), (312, 250), (355, 320), (402, 390), (416, 470),
                      (434, 535), (440, 590), (470, 620), (490, 1100), (-200, 1100)]),
    # The dark opening at the front of the shell, shown as the head goes in.
    shellOpening=('oval', (320, 480), (95, 120)),
    eyeL=('oval', (196, 452), (18, 30)),
    eyeR=('oval', (319, 434), (18, 28)),
    glintL=('oval', (201, 432), (5.5, 5.5)),
    glintR=('oval', (324, 413), (5.5, 5.5)),
    blushL=('oval', (178, 505), (26, 12)),
    blushR=('oval', (342, 488), (24, 11)),
)

POINTS = dict(
    smileA=(242, 479), smileB=(281, 471), smileCtrl=(259, 496),
    headPivot=(330, 560),     # head tilts around the base of the neck
    ground=(470, 700),        # squash anchor: where the feet meet the floor
    tuckShift=(300, 40),      # how far the head travels to hide fully behind the rim
    faceCentre=(258, 455),    # eyes look relative to here
    designOrigin=(105, 130),   # designRect: the part of the grid Moss uses, with hop headroom
    designSize=(690, 600),
)
SCALARS = dict(plateCorner=30, smileWidth=7.5, smileDepth=21, faceLookX=10, faceLookY=6)

# Sampled colours, named by role.
COLORS = dict(
    background='f5f3ef', eye='1e1e1e', glint='ffffff', blush='ff9fb0',
    shadow='2a3a33', contact='1d2a24', opening='0f5a4a',
)

# One flat colour per part (stage 1 silhouette): the part's mid tone, sampled.
FLAT = dict(midFoot='1a564a', backFoot='258269', shell='8adcb9', neck='319174', head='9ddfb5',
            frontFoot='83d8ad')
