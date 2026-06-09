import SwiftUI

struct KanaTileView: View {
    let entry: KanaEntry
    let boardMode: KanaBoardMode
    let resetID: UUID
    let scale: CGFloat
    let onCustomize: () -> Void
    @State private var customScript: KanaScript = .hiragana
    @State private var isHovering = false

    var body: some View {
        VStack(spacing: 1) {
            kanaText(currentScript.text(for: entry))
            romajiText(entry.romaji)
        }
        .frame(width: LayoutMetrics.scaled(96, by: scale), height: LayoutMetrics.scaled(40, by: scale))
        .background(
            RoundedRectangle(cornerRadius: LayoutMetrics.scaled(10, by: scale), style: .continuous)
                .fill(tileBackground)
        )
        .overlay(
            RoundedRectangle(cornerRadius: LayoutMetrics.scaled(10, by: scale), style: .continuous)
                .stroke(Color.white.opacity(isHovering ? 0.38 : 0.18), lineWidth: max(1, scale))
        )
        .contentShape(RoundedRectangle(cornerRadius: LayoutMetrics.scaled(10, by: scale), style: .continuous))
        .onTapGesture {
            var nextScript = currentScript
            nextScript.toggle()
            onCustomize()
            customScript = nextScript
        }
        .onChange(of: resetID) { _ in
            syncCustomScript()
        }
        .onChange(of: boardMode) { _ in
            syncCustomScript()
        }
        .onHover { hovering in
            isHovering = hovering
            if hovering {
                NSCursor.pointingHand.push()
            } else {
                NSCursor.pop()
            }
        }
    }

    private var currentScript: KanaScript {
        boardMode.script ?? customScript
    }

    private func syncCustomScript() {
        if let script = boardMode.script {
            customScript = script
        }
    }

    private var tileBackground: some ShapeStyle {
        LinearGradient(
            colors: [
                Color.white.opacity(isHovering ? 0.28 : 0.16),
                Color.white.opacity(isHovering ? 0.14 : 0.06)
            ],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }

    private func kanaText(_ text: String) -> some View {
        Text(text)
            .font(.system(size: LayoutMetrics.scaled(22, by: scale), weight: .semibold))
            .foregroundStyle(.primary)
            .minimumScaleFactor(0.8)
    }

    private func romajiText(_ text: String) -> some View {
        Text(text)
            .font(.system(size: LayoutMetrics.scaled(10, by: scale), weight: .medium, design: .rounded))
            .foregroundStyle(.secondary)
    }
}

struct EmptyKanaTileView: View {
    let scale: CGFloat

    var body: some View {
        RoundedRectangle(cornerRadius: LayoutMetrics.scaled(10, by: scale), style: .continuous)
            .fill(Color.white.opacity(0.035))
            .overlay(
                RoundedRectangle(cornerRadius: LayoutMetrics.scaled(10, by: scale), style: .continuous)
                    .stroke(Color.white.opacity(0.08), lineWidth: max(1, scale))
            )
            .frame(width: LayoutMetrics.scaled(96, by: scale), height: LayoutMetrics.scaled(40, by: scale))
    }
}
