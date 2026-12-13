import SwiftUI

/// The master image and the code rebuild side by side, both drawn through the one design-grid
/// transform (DesignSpace), so every part can be checked against the image, and numerically
/// with Tools/check.swift. The small sizes stay visible under them.
///
/// Panels are #f5f3ef on a plain white screen with no border: check.swift finds them by colour.
struct CompareView: View {
    @State private var rig = MossRig()
    @State private var expression: Expression = .idle
    @State private var cycling = false
    @State private var steps = 4
    @State private var walkSpeed = 1.0
    @State private var colors = MossColors()

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                VStack(spacing: 4) {
                    Text("Moss")
                        .font(.system(.largeTitle, design: .rounded).weight(.bold))
                    Text("image ↔ code, on one 1000-unit grid")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

                HStack(alignment: .top, spacing: 12) {
                    panel("Image") { MasterCanvas() }
                    panel("Code") { CodeCanvas() }
                }

                smallSizes

                live

                colorPickers
            }
            .padding()
            .mossColors(head: colors.head, shell: colors.shell, feet: colors.feet, scales: colors.scales)
        }
        .background(Color.white.ignoresSafeArea())
    }

    /// The live Moss on the rig's clock: breathing, blinks and glances; expressions as spring targets,
    /// hop, tuck, talk, drag to look. Cycle runs every expression on the rig's clock (the step 4 gate).
    /// The Code panel above stays the rest frame, so the numeric checks see a still.
    private var live: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Live").font(.headline)
            MossView(rig: rig)
                .aspectRatio(DesignSpace.aspect, contentMode: .fit)
                .frame(maxWidth: .infinity)
                .background(Palette.background.opacity(0.6))
                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            Text("Drag to make him look; tap his head to hop, his shell to tuck.")
                .font(.caption)
                .foregroundStyle(.secondary)
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(Expression.allCases) { e in
                        Button(e.rawValue.capitalized) {
                            expression = e
                            rig.express(e)
                        }
                        .buttonStyle(.bordered)
                        .tint(expression == e ? .accentColor : .secondary)
                    }
                }
            }
            HStack(spacing: 8) {
                Button("Hop") { rig.hop() }.buttonStyle(.borderedProminent)
                Button("Tuck") { rig.tuck() }.buttonStyle(.bordered)
                Button("Talk") { rig.talk() }.buttonStyle(.bordered)
                Spacer()
                Toggle("Cycle", isOn: $cycling)
                    .fixedSize()
                    .onChange(of: cycling) { _, on in rig.cyclesExpressions = on }
            }
            HStack(spacing: 8) {
                Button("Walk \(steps) steps") { rig.walk(steps: steps) }.buttonStyle(.bordered)
                Stepper("Steps", value: $steps, in: 1...20).labelsHidden()
            }
            HStack(spacing: 8) {
                Text("Speed \(walkSpeed, format: .number.precision(.fractionLength(2)))×")
                    .font(.callout.monospacedDigit())
                Slider(value: $walkSpeed, in: MossRig.walkSpeedRange)
                    .onChange(of: walkSpeed) { _, v in rig.walkSpeed = v }
            }
        }
    }

    /// Try colours on every Moss on this screen. Each picker sets its part's mid tone; a plate left
    /// alone follows the shell.
    private var colorPickers: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text("Colours").font(.headline)
                Spacer()
                Button("Reset") { colors = MossColors() }.buttonStyle(.bordered)
            }
            picker("Head", \.head, MossPalette.headMid)
            picker("Shell", \.shell, MossPalette.shellMid)
            picker("Feet", \.feet, MossPalette.feetMid)
            ForEach(0..<4, id: \.self) { i in
                ColorPicker("Scale \(i + 1)", selection: Binding(
                    get: { colors.scales.indices.contains(i) ? colors.scales[i] ?? shell : shell },
                    set: { c in
                        while colors.scales.count <= i { colors.scales.append(nil) }
                        colors.scales[i] = c
                    }))
            }
        }
    }

    private var shell: Color { colors.shell ?? MossPalette.shellMid }

    private func picker(_ title: String, _ key: WritableKeyPath<MossColors, Color?>, _ mid: Color) -> some View {
        ColorPicker(title, selection: Binding(get: { colors[keyPath: key] ?? mid },
                                              set: { colors[keyPath: key] = $0 }))
    }

    private var smallSizes: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Small sizes").font(.headline)
            ForEach([60, 40], id: \.self) { (w: CGFloat) in
                HStack(spacing: 16) {
                    Text("\(Int(w)) pt")
                        .font(.caption.monospacedDigit())
                        .foregroundStyle(.secondary)
                        .frame(width: 44, alignment: .leading)
                    MasterCanvas().frame(width: w, height: w / DesignSpace.aspect)
                    CodeCanvas().frame(width: w, height: w / DesignSpace.aspect)
                        .background(Palette.background)   // the image carries its paper; match it
                    Spacer()
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private func panel<Content: View>(_ title: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(spacing: 8) {
            content()
                .aspectRatio(DesignSpace.aspect, contentMode: .fit)
                .frame(maxWidth: .infinity)
                .background(Palette.background)
                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            Text(title)
                .font(.caption.weight(.semibold))
                .foregroundStyle(.secondary)
        }
    }
}

/// The master image, drawn through the same design-grid transform as the rebuild.
struct MasterCanvas: View {
    var body: some View {
        Canvas { ctx, size in
            var c = ctx
            c.concatenate(DesignSpace.transform(for: size))
            c.draw(Image("MossMaster"), in: CGRect(x: 0, y: 0, width: 1000, height: 1000))
        }
    }
}

/// The code rebuild: the painter drawing the rest frame.
struct CodeCanvas: View {
    var body: some View { MossStill() }
}

#Preview {
    CompareView()
}
