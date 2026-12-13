# Moss: redo with the mascot-in-code skill, Simulator panel attached

Moss is a soft mint tortoise. The person designed him: the master image is
`Moss/Assets.xcassets/MossMaster.imageset/moss-master.png` (900 px square). The job is to rebuild
him in SwiftUI drawing code with the **mascot-in-code** skill, steps 1 to 4, and to make the
code version indistinguishable from the image side by side.

The first build (commits `db65f1d` to `b95aa60`) was written in a session that could not run the
app, so every check was against an offline preview. It took three rounds to get the neck, feet
and shading close. This redo should work the way the skill's tutorial does: **run the app in
the attached Simulator panel after every stage, look at it next to the master, then commit.**

## How to run it

1. Attach the Simulator panel and run the `Moss` scheme (iOS 17+). Keep it running throughout.
2. Work on a new branch: `git switch -c redo`. Leave `main` as the first build.
3. Follow the skill one step at a time and show the person the evidence each gate asks for.
   Step 1 is only its gate: the master is final.
4. After each stage below, run the app, look at the panel, fix what's off, then commit.
   Commit messages say what the stage added and what the check showed.

## Stages (the tutorial's order)

0. **Compare screen first, then commit it:** the image on the left and an empty slot for the code
   version on the right, drawn through one design-grid transform. Under them, a **Small sizes**
   block that is always visible: rows for 60 pt and 40 pt, image and code side by side.
1. **Measured silhouette:** flat mid tones per part, back to front. Check: the outlines line up
   with the image in the panel.
2. **Shading:** sphere shading in the master's light direction (upper left). Check it
   *numerically*: sample the master and a panel screenshot at the same grid points, colour by
   colour, and iterate until most points are within a few luminance levels.
3. **Shell plates and face:** check that image and code read the same at 60 and 40 pt.
4. **The rig:** breathing (accumulated phase), blinks, glances, all on the rig's clock.
5. **Expressions and touch:** expressions as spring targets; hop with squash; tuck; drag to look.

## What the first build got wrong (check these first)

Sampled from the master (master pixels, 900 px image):

- **Neck:** no lit neck is visible. Under the chin it's dark teal, #2e8f72 at (330, 600), the
  same as the shell's base (#178c77 at (560, 600)). The head darkens toward its lower right
  (#99deb7 at (390, 450), #62bd98 at (380, 520), #389978 at (330, 560)). Just right of the
  head, the shell is in shadow (#55bb9a at (410, 420), #2d9f84 at (440, 520)). A separate chest
  or lit neck reads as an extra part. The skill's fix is a darker neck that merges into the body.
- **Feet:** round balls, not flat-bottomed. The front foot is lit at the top centre (#86d7af
  at (458, 630)) and darker at the edges and bottom (#3a997e at (415, 690)). The back feet are
  dark (#227e64) with a light rim on their outer edge (#65ba97 left foot, #7dcca8 right foot).
- **Blending:** each part shades like a sphere lit from the upper left. Straight top-to-bottom
  gradients looked flat. Where two parts meet, use a wide soft shadow, never a colour step.
- **Plates:** four rounded hexagons, evenly a little lighter than the shell, with soft but
  definite edges. Radial blobs read wrong; so do plates that are too bright.
- **Head:** the bottom reaches about y 585 at x 240, lower than it first looks.

## What can be reused

- `Tools/geom.py` holds every measurement, and `Tools/gen_swift.py` generates
  `Moss/Mascot/Geometry.swift` from it. Measurements may be redone; keep the single-source idea.
- `Spring.swift`, `Frame.swift`, `Expression.swift` and the rig/frame/painter split follow the
  skill's steps 3 and 4, and the build compiles. Reuse them or rewrite; either is fine.
- The project uses Xcode's synchronized folders, so new files under `Moss/` are picked up
  without editing the project file.

The person chose and designed the character; the agent rebuilds and animates it.

## Changelog

### 2026-12-13: colour configuration (branch `tint`, merged into `main`)

Moss can be recoloured per part, for apps whose brand colours differ from the master's mint.

```swift
MossView(rig: rig)
    .mossColors(head: Color("MossHead"), shell: Color("MossShell"),
                feet: Color("MossFeet"), scales: [Color("Scale1"), nil, nil, nil])
```

- **API:** the `.mossColors(head:shell:feet:scales:)` view modifier recolours every Moss inside the
  view (`MossView` and `MossStill`). `MossStill.image(_:width:background:colors:)` takes a
  `MossColors` directly, because the image renderer has no surrounding environment.
- **One colour per part, used as its mid tone.** Highlights and shadows are worked out from it by
  moving the master's shading in OKLCH: lightness shifts by the same amount, chroma scales, hue
  rotates. The light and dark pattern stays the same as the master's.
- **Parts:** `head` (includes the neck), `shell`, `feet` (all four feet, one colour; the back feet
  keep their darker offset from the front foot), `scales` (the four shell plates, in order top
  left behind the head, top right, lower middle, right edge; each can differ).
- **Defaults:** a nil or missing colour keeps the master's mint. A nil scale follows the shell. The
  shell's rim light, the head's shadow on the shell and the lip rim follow the shell.
- **Not recoloured:** eyes, mouth, glints, blush, ground shadow, background.
- **Behaviour:** colours switch instantly (no animation). Colours from the app's asset catalog are
  resolved in the view's environment, so light and dark variants follow the system.
- **Limit:** very light or very dark mid tones clip at white or black, so they lose some highlight
  or shadow.
- **Code:** `Moss/Mascot/Tint.swift` (`MossColors`, the modifier, `MossPalette`, the OKLCH
  recolour). `Painter.draw` takes a `palette:`; `Geometry.swift` is unchanged apart from the neck.
- **Compare screen:** a Colours section with pickers for head, shell, feet and each scale, and Reset.
- **Neck blend:** where the head meets the shell, the neck fades out over a band 50% wider than
  measured (69 master px, centred at x 455), squared ((1 - t)², `Painter.neckFade`) so its rounded
  end doesn't show when the head and shell colours differ. A slanted blend across the line from
  the neck's top edge to leg 1 was tried and reverted.
