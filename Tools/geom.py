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
    midFoot=('oval', (546, 652), (30, 15)),
    backFootL=('ball', (295, 644), (52, 35), 2.6),
    backFootR=('ball', (680, 646), (54, 34), 2.6),
    frontFoot=('ball', (457, 654), (59, 47), 2.6),
    # Shell: the dome's outline, measured every 20-40 px along the master's top and right edges and
    # set 2 px inside on the upper left, where sparser points made the curve bulge past the edge; its base is the dark band
    # down to y 650 between the feet. The left part runs behind the head and neck.
    shell=('smooth', [(248, 330), (260, 310), (281, 289), (301, 271), (321, 256), (341, 243),
                      (361, 233), (381, 226), (401, 219), (430, 212), (460, 210), (490, 211),
                      (520, 216), (560, 227), (600, 247), (640, 278), (670, 309), (700, 352),
                      (720, 389), (733, 420), (748, 460), (759, 500), (764, 540), (759, 570),
                      (748, 592), (730, 610), (700, 628), (640, 645), (560, 652), (480, 650),
                      (400, 620), (320, 540), (260, 420)]),
    # The neck: a dark mass under the chin that merges into the shell's base (no lit neck shows).
    neck=('smooth', [(232, 560), (246, 590), (268, 614), (295, 638), (350, 652), (440, 655),
                     (500, 648), (475, 598), (440, 548), (395, 500), (330, 540)]),
    # Head: left and top edges from the outline; right edge where the master drops into the
    # shell's shadow (a sharp step, measured per row), out to x 424 at y 535; below that it carries
    # on over the lit roll into the shell as one S-curve (a separate lit neck reads as an extra part).
    head=('smooth', [(136, 452), (148, 400), (178, 360), (207, 340), (240, 328), (300, 327),
                     (336, 339), (362, 360), (381, 388), (392, 418), (397, 450), (399, 485),
                     (405, 509), (415, 526), (427, 544), (431, 563), (420, 580), (385, 586),
                     (340, 582), (300, 584), (240, 580), (205, 562), (174, 540), (146, 500)]),
    # Plates: measured by Tools/plates.py (ray every 15 degrees from each plate's centre, edge where
    # luminance drops most), radii smoothed [1,2,1]. Plate 1's lower left is behind the head, so those points are a guess.
    scute1=('smooth', [(496, 333), (495, 355), (485, 374), (472, 390), (456, 405), (436, 415), (414, 416),
                        (393, 414), (372, 410), (349, 397), (332, 375), (324, 352), (322, 330), (326, 310),
                        (341, 290), (361, 280), (381, 276), (399, 274), (414, 275), (429, 277), (446, 278),
                        (464, 284), (479, 297), (489, 313)]),
    scute2=('smooth', [(650, 312), (656, 329), (653, 348), (643, 363), (626, 372), (607, 371), (592, 365),
                        (578, 361), (566, 356), (553, 351), (539, 342), (529, 329), (519, 312), (512, 291),
                        (517, 269), (534, 255), (556, 250), (576, 253), (592, 258), (604, 264), (616, 271),
                        (625, 278), (633, 288), (641, 299)]),
    scute3=('smooth', [(632, 442), (638, 462), (638, 487), (627, 508), (609, 524), (586, 535), (561, 536),
                        (538, 531), (515, 523), (495, 508), (481, 488), (471, 465), (468, 442), (476, 419),
                        (491, 401), (507, 388), (525, 378), (544, 376), (561, 380), (576, 385), (590, 391),
                        (605, 398), (617, 410), (625, 425)]),
    scute4=('smooth', [(740, 451), (744, 460), (747, 473), (747, 490), (741, 507), (727, 521), (708, 524),
                        (691, 516), (677, 504), (668, 491), (662, 477), (659, 464), (656, 451), (652, 436),
                        (651, 418), (658, 401), (672, 388), (690, 384), (708, 392), (720, 406), (728, 417),
                        (732, 427), (735, 436), (737, 443)]),
    # The shell's front rim, extended into a region. The head layer is clipped to it once,
    # so the head can slide into the shell without a seam.
    rimMask=('poly', [(-200, -200), (300, -200), (312, 250), (355, 320), (402, 390), (416, 470),
                      (434, 535), (440, 590), (470, 620), (490, 1100), (-200, 1100)]),
    # The dark opening at the front of the shell, shown as the head goes in.
    shellOpening=('oval', (320, 480), (95, 120)),
    eyeL=('oval', (196, 450), (18.5, 31.5)),   # measured: dark blob boxes, see measure.swift dark
    eyeR=('oval', (318.5, 431), (18, 31)),
    glintL=('oval', (201, 432.5), (6, 6.5)),
    glintR=('oval', (323.5, 413), (6, 6)),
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
SCALARS = dict(plateSoftness=2.5, smileWidth=7.5, smileDepth=21, faceLookX=10, faceLookY=6)

# Sampled colours, named by role.
COLORS = dict(
    background='f5f3ef', eye='242423', eyeTop='323131', eyeBottom='1b1b1b', glint='ffffff', blush='ff9fb0',
    shadow='2a3a33', contact='1d2a24', opening='0f5a4a',
)

# Soft lights and shades on top of the fitted sphere shading, clipped to the part:
# (centre, radii, hex, opacity) in master px. Placed from fit residuals and the panel check.
GLOWS = dict()

# Plate opacity gains, calibrated in the Simulator panel with `panel.py <shot> plates` until each
# plate's edge step in the code matches the image's (fit.py's opacity alone came out 44-92%).
# fit.py applies them before fitting the shell's glows, so the glows account for them.
PLATE_GAIN = [1.84, 1.16, 1.18, 1.25]

# Grain: the master's fine matte texture (high-pass std 0.6-1.8 levels). A 128 px noise tile made in
# code (seeded, no image asset), one master pixel per noise pixel, overlay-blended into every part.
# Opacity calibrated in the panel with `panel.py <shot> grain` against the image.
GRAIN = dict(size=128, opacity=0.065)

# The head's soft contact shadow on the shell, along its right side only: master profiles at y 360,
# 420 and 480 are 10-19 levels darker right at the head's edge, back to the shell by ~30-40 px.
# Drawn as stacked strokes of the head's outline, clipped to the shell, faded out toward the head's
# top left from `fade` (clear at the first point, full at the second): a clip box left a hard edge.
HEAD_SHADOW = dict(color='0e6a55', depth=36, opacity=0.24, fade=((330, 320), (385, 385)))
