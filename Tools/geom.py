# Moss, measured from moss-master.png (900 px square) on a grid, in master pixels.
# gen_swift.py converts every number to the 1000-unit design grid (x 10/9).
# Single source for the Swift Geometry enum and the cloud preview.

SHAPES = dict(
    shadow=('oval', (480, 690), (320, 28)),
    # Feet: round balls, domed on top and a little fuller near the floor than ellipses: the bottom
    # half is a superellipse ('ball', exponent 2.6). Widths measured row by row in the master (front
    # foot 110/95/48 px at y 680/690/700; 2.6 gives 108/90/38; 3 matched better but looked boxy).
    # Not traced from dark pixels: that picks up the contact shadow and
    # makes them flat-bottomed. Their tops are hidden.
    # Mid foot, at the person's call: 10% bigger and flat-bottomed like the master's. The master's is flat
    # along y 668 from x 518 to 550, then turns up in a round corner (radius ~16) to its right end at
    # (578, 652); here the corner is ~18 and the base y 670. Its top is behind the shell, its left behind
    # the front foot.
    midFoot=('smooth', [(505, 640), (545, 637), (570, 640), (579, 645), (581, 652), (577, 660),
                        (569, 666), (556, 670), (535, 670.5), (515, 670), (505, 662)]),
    # Leg 1 (back left), matched to the master row by row: a tall round top (left edge x 258 at y 612,
    # 247 at 628, 243 at 644-652: an ellipse 52 x 50 about (295, 648)) on a flatter base (superellipse
    # 52 x 32, exponent 2.6: x 254-336 at y 672, bottom y 680; lower corners then
    # tucked 2-3 px in to the panel check). Most of the top is behind the shell.
    backFootL=('smooth', [(347, 648), (344, 659), (339, 666), (332, 672), (326, 677), (313, 679),
                          (295, 680), (279, 679), (266, 677), (257, 673), (250, 667), (245, 659),
                          (243, 648), (245, 635), (250, 623), (258, 613), (269, 605), (282, 600),
                          (295, 598), (308, 600), (321, 605), (332, 613), (340, 623), (345, 635)]),
    # Leg 4 (back right), traced from the master's edge row by row and checked against the person's
    # blue outline (a couple of px inside it): flat at y 680 from x 660 to 702, full round lower
    # corners ((631, 659), (641, 673); (723, 671)), and a near-vertical right side (x 735 at y 636-644) rising to
    # (728, 612) where it meets the shell. Its top is behind the shell.
    backFootR=('smooth', [(627, 648), (630, 659), (635, 667), (641, 673), (649, 677), (662, 679.5),
                          (696, 680), (710, 678.5), (717, 676), (723, 671.5), (727, 666), (730, 660),
                          (733, 652), (734, 644), (734, 636), (733, 628), (731, 620), (727, 612),
                          (715, 600), (680, 598), (645, 606), (628, 628)]),
    # Leg 2 (front), matched to the master's edges row by row and the person's blue outline: 2 px
    # narrower on the left and its top 1-2 px lower than first measured; bottom y 701.5. (A broader,
    # flatter dome read closer by eye but measured 16-31 levels off along its upper rim.)
    # Flatter base at the person's call (exponent 3.2): x 418-499 at y 696 and 430-486 at y 700, against
    # the master's 418-494 and 431-479 (2.6 gave 422-495 and 438-479).
    frontFoot=('ball', (458.5, 655), (57.5, 46.5), 3.2),
    # Shell: the dome's outline, measured every 20-40 px along the master's top and right edges and
    # set 2 px inside on the upper left, where sparser points made the curve bulge past the edge; its base is the dark band
    # down to y 650 between the feet. Its lower left, between the head and the back foot, follows the
    # person's second red outline (traced every 14-16 px): a round corner under the chin, then along
    # the top of the back foot to the neck. Behind the head its left side bulges out in a round front
    # (x 218 at y 480), hidden at rest; it shows when the head tucks in.
    shell=('smooth', [(260, 310), (281, 289), (301, 271), (321, 256), (341, 243),
                      (361, 233), (381, 226), (401, 219), (430, 212), (460, 210), (490, 211),
                      (520, 216), (560, 227), (600, 247), (640, 278), (670, 309), (700, 352),
                      (720, 389), (733, 420), (748, 460), (759, 500), (764, 540), (759, 570),
                      (748, 592), (730, 610), (700, 628), (640, 645), (560, 652), (480, 650),
                      (400, 648), (345, 644), (325, 636),
                      (313, 631), (297, 623), (281, 616), (265, 611), (252, 603), (241, 590), (235, 578),
                      (228, 545), (218, 480), (222, 410), (236, 355)]),
    # Head and neck: one part, from the person's hand-drawn outline over the master (black line,
    # traced at its centre every 14 px). The head's right edge runs down and ends inside the body at
    # (445, 547); its bottom continues as the neck's underside to the front foot. Closed behind the
    # front foot, and faded out right of neckFadeFrom so the neck merges into the shell's base.
    head=('smooth', [
                     (445, 547), (429, 538), (417, 526), (407, 513), (400, 497), (396, 481), (396, 466), (395, 449),
                     (394, 433), (391, 417), (385, 401), (378, 385), (371, 373), (361, 361), (350, 349), (337, 340),
                     (321, 333), (305, 328), (290, 325), (273, 323), (258, 324), (242, 327), (226, 331), (210, 338),
                     (194, 347), (181, 357), (169, 369), (159, 382), (151, 394), (144, 410), (138, 426), (135, 442),
                     (134, 457), (136, 473), (141, 489), (147, 505), (155, 517), (165, 530), (177, 542), (189, 552),
                     (201, 560), (217, 568), (233, 573), (249, 577), (265, 583), (277, 591), (288, 603), (300, 615),
                     (313, 625), (325, 633), (341, 641), (357, 648), (373, 652), (387, 653), (420, 656), (452, 652),
                     (474, 632), (480, 600), (472, 572), (458, 556)]),
    # Plates: rounded hexagons, corners rounded by plateCorner. Started from a 2x gridded zoom of the
    # master, then fitted by `plates.py hex`: each edge moved to the strongest step along its normal
    # (most moved out 4-9 px), corners re-intersected. Plate 1's left edge is behind the head (a guess).
    scute1=('rounded', [(322, 279), (473, 275), (499, 344), (479, 396), (432, 415), (318, 393)]),
    scute2=('rounded', [(508, 277), (536, 247), (610, 262), (663, 331), (639, 377), (533, 345)]),
    scute3=('rounded', [(518, 371), (614, 394), (647, 487), (599, 541), (505, 524), (460, 441)]),
    scute4=('rounded', [(686, 374), (730, 414), (750, 490), (725, 531), (672, 510), (647, 414)]),
    # The shell's front rim, extended into a region. The head layer is clipped to it once,
    # so the head can slide into the shell without a seam.
    rimMask=('poly', [(-200, -200), (300, -200), (312, 250), (355, 320), (402, 390), (416, 470), (424, 520),
                      (470, 545), (480, 600), (490, 1100), (-200, 1100)]),
    # Tucking, the leaned shell is drawn again over the head inside this oval, which slides down
    # from hunkerLipFrom (up and right, clear of the head) as he tucks. Its lower left arc is the
    # shell's front lip: at tuck 0.5 over his forehead, at tuck 1 just above the left eye.
    hunkerLip=('oval', (520, 250), (330, 351)),
    eyeL=('oval', (196, 450), (18.5, 31.5)),   # measured: dark blob boxes, see measure.swift dark
    eyeR=('oval', (318.5, 431), (18, 31)),
    glintL=('oval', (201, 432.5), (6, 6.5)),
    glintR=('oval', (323.5, 413), (6, 6)),
    blushL=('oval', (178, 505), (26, 12)),
    blushR=('oval', (342, 488), (24, 11)),
)

POINTS = dict(
    # Smile: a cubic through the master's measured centreline (y 479 at x 239, 484.5 flat from x 254 to
    # 263, 474 at x 281): shallow and flat-bottomed. Then, at the person's gate call, a little shorter
    # and thicker (10.5 px): matched to the master's dark area and extent in the panel (panel.py face).
    # The neck fades into the shell across the line from the neck's top edge at x 420.5 (here) to where
    # leg 1 meets the head (346.3, 643.3): 69 px, at right angles to that line.
    neckFadeFrom=(420.5, 529.5), neckFadeTo=(478.3, 567.2),
    smileA=(244, 480), smileB=(277.5, 475), smileC1=(252, 488), smileC2=(270, 488),
    headPivot=(330, 560),     # head tilts around the base of the neck
    ground=(470, 700),        # squash anchor: where the feet meet the floor
    # Tucked (tuck 1): the shell leans forward and down over the head, which pulls back a little.
    tuckShift=(40, 10),       # the head moves back this far and shrinks to 80% about headPivot
    lean=(734, 680),          # the shell tips forward and down about its back-right foot (0.03 rad; 0.05 hid the back-left foot)...
    leanShift=(0, 4),         # ...and sinks a little; no forward slide, which lifted its back off the feet
    hunkerLipFrom=(60, -260), # where the lip oval starts, relative to hunkerLip: clear of the head
    faceCentre=(258, 455),    # eyes look relative to here
    designOrigin=(105, 130),   # designRect: the part of the grid Moss uses, with hop headroom
    designSize=(690, 600),
)
SCALARS = dict(plateSoftness=2.5, plateCorner=14, smileWidth=10.5, faceLookX=10, faceLookY=6)

# Sampled colours, named by role.
COLORS = dict(
    background='f5f3ef', eye='242423', eyeTop='323131', eyeBottom='1b1b1b', glint='ffffff', blush='ff9fb0',
    shadow='2a3a33', contact='1d2a24',
)

# Soft lights and shades on top of the fitted sphere shading, clipped to the part:
# (centre, radii, hex, opacity) in master px. Placed from fit residuals and the panel check.
GLOWS = dict(
    # The shell's lit lower left, between the chin and the back foot (#52ae93 at (248, 595)).
    shell=[((246, 594), (38, 34), '62b89c', 1.0)],
    # The neck's underside darkens toward the front foot (#19725e at (395, 640)): panel 10-40 levels light.
    # Leg 4's lit right rim (#7dcca8 at (726, 640)): panel 5-17 dark down its right side.
    backFootR=[((724, 640), (16, 30), '7fcea9', 0.55)],
    # Leg 2: the master's foot is brightest at its upper right (#90ddb5 at (480, 636)) and darker
    # along its base (#2d8a72 at (456, 698)): panel 8-16 dark and 6-14 light there.
    frontFoot=[((482, 636), (34, 28), '93dfb8', 0.5), ((448, 692), (52, 16), '2d8a72', 0.6),
               ((412, 690), (22, 16), '2a8670', 0.5)],
    head=[((390, 632), (105, 32), '1d775f', 0.6),
          # The front foot's shadow on the body just left of it (L 84-90 at (390-402, 624-654)).
          ((397, 638), (20, 30), '1d7a62', 1.0),
          # The chin's lower left stays lit to its edge (L 145-149 at (238-250, 574-580)): panel 20-30 dark.
          ((244, 578), (42, 16), '7cc4a3', 0.7)],
)


# Grain: the master's fine matte texture (high-pass std 0.6-1.8 levels). A 128 px noise tile made in
# code (seeded, no image asset), one master pixel per noise pixel, overlay-blended into every part.
# Opacity calibrated in the panel with `panel.py <shot> grain` against the image.
# Extra floor shadows on top of the fitted floor glows: the front foot's contact shadow, darker in
# the master right under the foot (panel 25-38 levels light at y 702).
FLOOR = [((457, 701.5), (58, 4), '1d2a24', 0.4), ((417, 697), (12, 6), '1d2a24', 0.3), ((400, 688), (16, 14), '1d2a24', 0.12)]

GRAIN = dict(size=128, opacity=0.065)

# The head's soft contact shadow on the shell, along its right side only: master profiles at y 360,
# 420 and 480 are 10-19 levels darker right at the head's edge, back to the shell by ~30-40 px.
# Drawn as stacked strokes of the head's outline, clipped to the shell, faded out toward the head's
# top left from `fade` (clear at the first point, full at the second): a clip box left a hard edge.
HEAD_SHADOW = dict(color='0e6a55', depth=36, opacity=0.24, fade=((330, 320), (385, 385)))

# The shell's rim light along its right side: master profiles at y 350, 450 and 550 brighten over the
# last 12-15 px inside the edge (+8 to +17 levels against the plain fit). Stacked strokes of the shell
# outline, clipped to the shell, faded in from the left between the two `fade` points.
RIM = dict(color='c4f4dc', depth=16, opacity=0.22, fade=((640, 400), (720, 430)))


# Plate opacity gains, calibrated in the Simulator panel with `panel.py <shot> plates` until each
# plate's edge step in the code matches the image's (fit.py's opacity alone came out 44-92%).
# fit.py applies them before fitting the shell's glows, so the glows account for them.
PLATE_GAIN = [1.84, 1.16, 1.18, 1.25]

# Plate opacities: fit.py's edge-step opacity x PLATE_GAIN, copied here so they can be calibrated in the
# panel without a refit. Checked with `panel.py <shot> inner` (plate interiors within +4 levels) and
# `panel.py <shot> plates` (edge steps 0.7-1.35x the master's).
PLATE_OPACITY = [0.19, 0.313, 0.188, 0.166]
