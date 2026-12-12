import SwiftUI

/// The master image and the code rebuild side by side, both drawn through the one design-grid
/// transform (DesignSpace), so every part can be checked against the image, and numerically
/// with Tools/check.swift. The small sizes stay visible under them.
///
/// Panels are #f5f3ef on a plain white screen with no border: check.swift finds them by colour.
struct CompareView: View {
    @State private var rig = MossRig()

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
            }
            .padding()
        }
        .background(Color.white.ignoresSafeArea())
    }

    /// The live Moss on the rig's clock: breathing, blinks and glances. The Code panel above stays the
    /// rest frame, so the numeric checks see a still.
    private var live: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Live").font(.headline)
            MossView(rig: rig)
                .aspectRatio(DesignSpace.aspect, contentMode: .fit)
                .frame(maxWidth: .infinity)
                .background(Palette.background.opacity(0.6))
                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        }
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
    var body: some View {
        Canvas { ctx, size in
            Painter.draw(.rest, in: ctx, size: size)
        }
    }
}

#Preview {
    CompareView()
}
