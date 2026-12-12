# Moss, measured from moss-master.png (900 px square) on a grid, in master pixels.
# gen_swift.py converts every number to the 1000-unit design grid (x 10/9).
# Single source for the Swift Geometry enum and the cloud preview.

SHAPES = dict(
    shadow=('oval', (470, 690), (330, 30)),
    midFoot=('oval', (548, 652), (36, 22)),
    body=('oval', (520, 615), (205, 46)),
    backFootL=('oval', (295, 643), (52, 36)),
    backFootR=('oval', (682, 643), (54, 37)),
    frontFoot=('oval', (458, 654), (58, 46)),
    shell=('smooth', [(262, 330), (305, 268), (372, 226), (455, 209), (545, 214), (625, 243),
                      (690, 300), (735, 380), (760, 460), (766, 525), (755, 572), (722, 600),
                      (655, 614), (570, 610), (492, 594), (440, 580), (380, 565), (310, 530),
                      (258, 470), (240, 400)]),
    neck=('smooth', [(190, 530), (232, 582), (275, 607), (340, 622), (418, 630), (452, 600),
                     (440, 548), (380, 505), (250, 500)]),
    head=('smooth', [(135, 452), (150, 390), (195, 343), (255, 323), (320, 330), (370, 358),
                     (398, 405), (403, 460), (392, 510), (355, 545), (290, 563), (225, 560),
                     (170, 530), (142, 494)]),
    scute1=('smooth', [(338, 300), (398, 277), (470, 283), (497, 332), (472, 390), (402, 402), (348, 368)]),
    scute2=('smooth', [(515, 270), (567, 250), (627, 262), (656, 306), (640, 356), (585, 374), (530, 345)]),
    scute3=('smooth', [(470, 418), (522, 379), (602, 381), (642, 432), (626, 500), (560, 522), (490, 497)]),
    scute4=('smooth', [(656, 396), (706, 384), (741, 430), (746, 490), (722, 522), (672, 506), (651, 452)]),
    # The shell's front rim, extended into a region. The head layer is clipped to it once,
    # so the head can slide into the shell without a seam.
    rimMask=('poly', [(-200, -200), (300, -200), (312, 250), (357, 320), (410, 390), (424, 470),
                      (430, 532), (458, 578), (515, 612), (535, 1100), (-200, 1100)]),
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
SCALARS = dict(smileWidth=7.5, smileDepth=21, faceLookX=10, faceLookY=6)

# Sampled colours, named by role.
COLORS = dict(
    background='f5f3ef', eye='1e1e1e', glint='ffffff', blush='ff9fb0',
    shadow='2a3a33', contact='1d2a24', opening='0f5a4a',
)

# One flat colour per part (stage 1 silhouette): the part's mid tone.
FLAT = dict(midFoot='1d7a64', body='1a8770', backFoot='2a8b71', shell='84d8b7',
            neck='36987b', head='a5e3ba', frontFoot='86d9af')

# Gradient: (y0, y1) in master px or None for the part's own top/bottom, [(location, hex)].
# Glow: (centre, radii, hex, opacity), a soft elliptical light or shade clipped to the part.
SHADING = dict(
    midFoot=((630, 674), [(0, '1f8a71'), (1, '196a58')], []),
    body=((560, 664), [(0, '1e9b80'), (1, '165f50')], []),
    backFoot=(None, [(0, '36a084'), (0.5, '2a8b71'), (1, '20765f')], []),
    shell=((209, 615), [(0, 'c4f7d9'), (0.3, 'a8ebc8'), (0.55, '84d8b7'), (0.72, '64c8a6'),
                        (0.88, '35a88a'), (1, '1d8f78')],
           [((395, 470), (60, 150), '1d8a70', 0.65), ((440, 565), (85, 70), '1f8a70', 0.5),
            ((600, 650), (260, 75), '157a64', 0.45), ((470, 275), (210, 85), 'ffffff', 0.30),
            ((775, 470), (40, 140), '2a9d80', 0.25)]),
    neck=((500, 630), [(0, '5aae8a'), (0.45, '36987b'), (1, '1f8068')],
          [((300, 552), (150, 38), '1f7f66', 0.40), ((440, 600), (60, 50), '1b8068', 0.4)]),
    head=((323, 563), [(0, 'cff8da'), (0.35, 'b2ecc4'), (0.6, '9ddeb5'), (0.82, '77c9a0'), (1, '55ad86')],
          [((240, 365), (115, 55), 'ffffff', 0.35), ((410, 470), (55, 120), '3ea584', 0.35),
           ((230, 580), (170, 60), '3f9f7c', 0.45)]),
    frontFoot=(None, [(0, '6ec7a2'), (0.2, '88d9b1'), (0.45, '86d9af'), (0.7, '62c49d'),
                      (0.9, '3ea686'), (1, '2d8c72')], []),
)
SCUTE_GLOW = ((150, 120), 'e9fff2', 0.22)   # centred on each plate
BACKFOOT_GLOW = ((-0.3, -0.35), (0.6, 0.4), '5fbf9c', 0.35)  # relative to the foot's radii
