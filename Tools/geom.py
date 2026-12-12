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
    shell=('smooth', [(260, 310), (281, 289), (301, 271), (321, 256), (341, 243),
                      (361, 233), (381, 226), (401, 219), (430, 212), (460, 210), (490, 211),
                      (520, 216), (560, 227), (600, 247), (640, 278), (670, 309), (700, 352),
                      (720, 389), (733, 420), (748, 460), (759, 500), (764, 540), (759, 570),
                      (748, 592), (730, 610), (700, 628), (640, 645), (560, 652), (480, 650),
                      (400, 620), (320, 540), (260, 420), (247, 360), (244, 338), (250, 322)]),
    # The neck: a dark mass under the chin that merges into the shell's base (no lit neck shows).
    # Neck, reshaped at the gate (it read thick): its bottom edge is the master's outline at the
    # lower left (x 238-254: y 587-607) and its traced step against the back foot ((300,617),
    # (330,638)); its right edge is the lit sweep traced earlier ((433,541), (443,550)). The head's
    # lower right is rounded off in front of it, so the head narrows before the neck.
    neck=('smooth', [(226, 562), (238, 587), (247, 600), (258, 609), (280, 612), (300, 617),
                     (330, 636), (352, 644), (440, 650), (500, 648), (482, 618), (460, 588),
                     (449, 566), (443, 551), (433, 542),
                     (424, 537), (416, 530), (411, 522), (406, 514), (398, 503), (350, 535), (300, 548)]),
    # Head: left and top edges from the outline; right edge where the master drops into the
    # shell's shadow (a sharp step, measured per row), out to x 417 at y 531. Below that the master's
    # edge sweeps out and right (433,541), (443,550) into the lit roll (traced per row: strongest drop).
    head=('smooth', [(136, 452), (148, 400), (178, 360), (207, 340), (240, 328), (300, 327),
                     (336, 339), (362, 360), (381, 388), (392, 418), (397, 450), (399, 485),
                     (400, 508), (405, 516), (409, 524), (414, 530), (421, 535), (427, 540), (420, 548),
                     (400, 557), (372, 566), (340, 575), (300, 581), (240, 580),
                     (205, 562), (174, 540), (146, 500)]),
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
    # Smile: a cubic through the master's measured centreline (y 479 at x 239, 484.5 flat from x 254 to
    # 263, 474 at x 281): shallow and flat-bottomed. Then, at the person's gate call, a little shorter
    # and thicker (10.5 px): matched to the master's dark area and extent in the panel (panel.py face).
    # The head's lower edge fades out over the neck between these heights: in the master the head
    # blends into the neck under its right half (profiles at x 300-420 show no edge), while its
    # lower left stays a hard edge against the back foot.
    headFadeFrom=(0, 548), headFadeTo=(0, 592),
    smileA=(244, 480), smileB=(277.5, 475), smileC1=(252, 488), smileC2=(270, 488),
    headPivot=(330, 560),     # head tilts around the base of the neck
    ground=(470, 700),        # squash anchor: where the feet meet the floor
    tuckShift=(300, 40),      # how far the head travels to hide fully behind the rim
    faceCentre=(258, 455),    # eyes look relative to here
    designOrigin=(105, 130),   # designRect: the part of the grid Moss uses, with hop headroom
    designSize=(690, 600),
)
SCALARS = dict(plateSoftness=2.5, plateCorner=14, smileWidth=10.5, faceLookX=10, faceLookY=6)

# Sampled colours, named by role.
COLORS = dict(
    background='f5f3ef', eye='242423', eyeTop='323131', eyeBottom='1b1b1b', glint='ffffff', blush='ff9fb0',
    shadow='2a3a33', contact='1d2a24', opening='0f5a4a',
)

# Soft lights and shades on top of the fitted sphere shading, clipped to the part:
# (centre, radii, hex, opacity) in master px. Placed from fit residuals and the panel check.
GLOWS = dict()


# Grain: the master's fine matte texture (high-pass std 0.6-1.8 levels). A 128 px noise tile made in
# code (seeded, no image asset), one master pixel per noise pixel, overlay-blended into every part.
# Opacity calibrated in the panel with `panel.py <shot> grain` against the image.
GRAIN = dict(size=128, opacity=0.065)

# The head's soft contact shadow on the shell, along its right side only: master profiles at y 360,
# 420 and 480 are 10-19 levels darker right at the head's edge, back to the shell by ~30-40 px.
# Drawn as stacked strokes of the head's outline, clipped to the shell, faded out toward the head's
# top left from `fade` (clear at the first point, full at the second): a clip box left a hard edge.
HEAD_SHADOW = dict(color='0e6a55', depth=36, opacity=0.24, fade=((330, 320), (385, 385)))

# The lit roll under the head's lower right (#6dc4a2 at (410, 545)): no outline in the master, so it is
# one soft glow on the neck, under the head (on the shell too it showed as a halo past the head's
# curve; a hard outline read as an extra part).
ROLL = ((428, 555), (52, 40), '6dc4a2', 0.2)

# The shell's rim light along its right side: master profiles at y 350, 450 and 550 brighten over the
# last 12-15 px inside the edge (+8 to +17 levels against the plain fit). Stacked strokes of the shell
# outline, clipped to the shell, faded in from the left between the two `fade` points.
RIM = dict(color='c4f4dc', depth=16, opacity=0.22, fade=((640, 400), (720, 430)))

# (centre, radii, hex, opacity) in master px. Placed from fit residuals and the panel check.
GLOWS = dict(neck=[
    # The neck under the head's left half reads darker in the master (#399576 at (300, 575)), with a
    # light lower rim (y 604-614) just above its edge against the back foot.
    ((300, 578), (75, 28), '399576', 0.7),
    ((295, 609), (40, 8), '439e80', 0.6),
])

# Plate opacity gains, calibrated in the Simulator panel with `panel.py <shot> plates` until each
# plate's edge step in the code matches the image's (fit.py's opacity alone came out 44-92%).
# fit.py applies them before fitting the shell's glows, so the glows account for them.
PLATE_GAIN = [1.84, 1.16, 1.18, 1.25]

# Plate opacities: fit.py's edge-step opacity x PLATE_GAIN, copied here so they can be calibrated in the
# panel without a refit. Checked with `panel.py <shot> inner` (plate interiors within +4 levels) and
# `panel.py <shot> plates` (edge steps 0.7-1.35x the master's).
PLATE_OPACITY = [0.19, 0.313, 0.188, 0.166]
