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
                    panel("Code") { MossCanvas(showGrid: showGrid) }
                }

                Picker("Size", selection: $previewSize) {
                    ForEach(PreviewSize.allCases) { Text($0.rawValue).tag($0) }
                }
                .pickerStyle(.segmented)

                Toggle("Show the 1000-unit grid", isOn: $showGrid)
                    .disabled(previewSize != .full)
            }
            .padding()
        }
        .background(Palette.background.ignoresSafeArea())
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

/// The rebuild.
struct MossCanvas: View {
    var showGrid = false

    var body: some View {
        Canvas { ctx, size in
            Painter.draw(in: ctx, size: size)
            if showGrid { GridOverlay.draw(in: ctx, size: size) }
        }
    }
}

/// Lines every 50 units, labelled every 100, over the designRect.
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
