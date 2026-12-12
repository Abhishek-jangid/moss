import SwiftUI

/// The master image and the code rebuild side by side, on the same design grid,
/// so every part can be checked against the image at full size, 60 pt and 40 pt.
struct CompareView: View {
    enum PreviewSize: String, CaseIterable, Identifiable {
        case full = "Full", sixty = "60 pt", forty = "40 pt"
        var id: String { rawValue }
        var width: CGFloat? {
            switch self {
            case .full: return nil
            case .sixty: return 60
            case .forty: return 40
            }
        }
    }

    @State private var previewSize: PreviewSize = .full
    @State private var showGrid = false
    @State private var rig = MossRig()
    @State private var stills: [StillCard] = []
    @State private var cycling = false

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
                    panel("Image") { MasterCanvas(showGrid: showGrid) }
                    panel("Code") { MossView(rig: rig, showGrid: showGrid) }
                }

                Picker("Size", selection: $previewSize) {
                    ForEach(PreviewSize.allCases) { Text($0.rawValue).tag($0) }
                }
                .pickerStyle(.segmented)

                Toggle("Show the 1000-unit grid", isOn: $showGrid)
                    .disabled(previewSize != .full)

                expressionSection
                stillsSection
            }
            .padding()
        }
        .onAppear { renderStills() }
        .background(Palette.background.ignoresSafeArea())
    }

    /// Expressions are spring targets. The cycle switch is the step 4 gate:
    /// every expression back and forth, watching for any twitch or jump.
    private var expressionSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Expressions and behaviours").font(.headline)
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(Expression.allCases) { e in
                        Button(e.rawValue.capitalized) {
                            cycling = false
                            rig.express(e)
                        }
                        .buttonStyle(.bordered)
                        .tint(Color(hex: 0x1F927C))
                    }
                }
            }
            HStack(spacing: 8) {
                Button("Hop") { rig.hop() }
                Button("Tuck") { rig.tuck() }
                Button("Say hi") { rig.talk() }
            }
            .buttonStyle(.borderedProminent)
            .tint(Color(hex: 0x1F927C))
            Text("Tap his head to hop, his shell to tuck. Drag and his eyes follow.")
                .font(.caption)
                .foregroundStyle(.secondary)
            Toggle("Cycle every expression", isOn: $cycling)
                .onChange(of: cycling) { _, on in rig.cyclesExpressions = on }
            SpringReadout(rig: rig)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    /// Stills drawn by the painter from `Frame.still()` with no rig involved:
    /// the path a share card, a widget or the app icon takes.
    private var stillsSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Stills from Frame.still(), no rig")
                .font(.headline)
            HStack(spacing: 12) {
                ForEach(stills) { card in
                    VStack(spacing: 4) {
                        Image(uiImage: card.image)
                            .resizable()
                            .scaledToFit()
                            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                        Text(card.name).font(.caption2).foregroundStyle(.secondary)
                    }
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    @MainActor
    private func renderStills() {
        let cards: [(String, Frame)] = [
            ("share card", .still()),
            ("widget: asleep", .still { $0.eyeOpen = 0; $0.smile = 0.4; $0.headY = 12; $0.tilt = 0.05 }),
            ("icon: happy", .still { $0.eyeHappy = 1; $0.blush = 1; $0.smile = 1.3; $0.mouthOpen = 0.35 }),
        ]
        stills = cards.compactMap { card in
            MossStill.image(card.1, width: 240).map { StillCard(name: card.0, image: $0) }
        }
    }

    @ViewBuilder
    private func panel<Content: View>(_ title: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(spacing: 8) {
            Group {
                if let w = previewSize.width {
                    content()
                        .frame(width: w, height: w / DesignSpace.aspect)
                        .frame(maxWidth: .infinity, minHeight: 120)
                } else {
                    content()
                        .aspectRatio(DesignSpace.aspect, contentMode: .fit)
                        .frame(maxWidth: .infinity)
                }
            }
            .background(Palette.background)
            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: 16, style: .continuous)
                .strokeBorder(Color.black.opacity(0.06)))

            Text(title)
                .font(.caption.weight(.semibold))
                .foregroundStyle(.secondary)
        }
    }
}

/// Reads the rig's last frame (never advances it) a few times a second.
struct SpringReadout: View {
    let rig: MossRig

    var body: some View {
        TimelineView(.periodic(from: .now, by: 0.1)) { _ in
            let f = rig.lastFrame
            VStack(alignment: .leading, spacing: 2) {
                Text("now: \(rig.expression.rawValue)")
                    .font(.caption.weight(.semibold))
                Text(String(format: "eyes %.2f  happy %.2f  look %+.2f,%+.2f  smile %+.2f  mouth %.2f",
                            f.eyeOpen, f.eyeHappy, f.lookX, f.lookY, f.smile, f.mouthOpen))
                Text(String(format: "head %+.1f,%+.1f  tilt %+.3f  tuck %.2f  squash %+.3f  lift %.1f  breath %+.2f",
                            f.headX, f.headY, f.tilt, f.tuck, f.squash, f.lift, f.breath))
            }
            .font(.caption2.monospaced())
            .foregroundStyle(.secondary)
        }
    }
}

struct StillCard: Identifiable {
    let name: String
    let image: UIImage
    var id: String { name }
}

/// The master image, drawn through the same design-grid transform as the rebuild.
struct MasterCanvas: View {
    var showGrid = false

    var body: some View {
        Canvas { ctx, size in
            var c = ctx
            c.concatenate(DesignSpace.transform(for: size))
            c.draw(Image("MossMaster"), in: CGRect(x: 0, y: 0, width: 1000, height: 1000))
            if showGrid { GridOverlay.draw(in: ctx, size: size) }
        }
    }
}

/// Lines every 50 units, stronger every 100, over the designRect.
enum GridOverlay {
    static func draw(in ctx: GraphicsContext, size: CGSize) {
        let t = DesignSpace.transform(for: size)
        let d = Geometry.designRect
        var lines = Path()
        var major = Path()
        var x = (d.minX / 50).rounded(.up) * 50
        while x <= d.maxX {
            var p = Path()
            p.move(to: CGPoint(x: x, y: d.minY).applying(t))
            p.addLine(to: CGPoint(x: x, y: d.maxY).applying(t))
            if Int(x) % 100 == 0 { major.addPath(p) } else { lines.addPath(p) }
            x += 50
        }
        var y = (d.minY / 50).rounded(.up) * 50
        while y <= d.maxY {
            var p = Path()
            p.move(to: CGPoint(x: d.minX, y: y).applying(t))
            p.addLine(to: CGPoint(x: d.maxX, y: y).applying(t))
            if Int(y) % 100 == 0 { major.addPath(p) } else { lines.addPath(p) }
            y += 50
        }
        ctx.stroke(lines, with: .color(.red.opacity(0.18)), lineWidth: 0.5)
        ctx.stroke(major, with: .color(.red.opacity(0.4)), lineWidth: 0.75)
    }
}

#Preview {
    CompareView()
}
