import SwiftUI

struct DisplayModeControls: View {
    @ObservedObject var appState: AppState
    let scale: CGFloat

    var body: some View {
        VStack(alignment: .trailing, spacing: LayoutMetrics.scaled(8, by: scale)) {
            boardModeControl
            pinModeControl
        }
    }

    private var boardModeControl: some View {
        controlContainer {
            ForEach(KanaBoardMode.allCases) { mode in
                controlButton(
                    title: mode.title,
                    selected: appState.boardMode == mode,
                    action: { appState.boardMode = mode }
                )
            }
        }
    }

    private var pinModeControl: some View {
        controlContainer {
            ForEach(PinMode.allCases) { mode in
                controlButton(
                    title: mode.title,
                    selected: appState.pinMode == mode,
                    action: { appState.pinMode = mode }
                )
            }
        }
    }

    private func controlContainer<Content: View>(@ViewBuilder content: () -> Content) -> some View {
        HStack(spacing: LayoutMetrics.scaled(3, by: scale)) {
            content()
        }
        .padding(LayoutMetrics.scaled(3, by: scale))
        .background(
            RoundedRectangle(cornerRadius: LayoutMetrics.scaled(10, by: scale), style: .continuous)
                .fill(Color.white.opacity(0.08))
        )
        .overlay(
            RoundedRectangle(cornerRadius: LayoutMetrics.scaled(10, by: scale), style: .continuous)
                .stroke(Color.white.opacity(0.14), lineWidth: max(1, scale))
        )
    }

    private func controlButton(title: String, selected: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: LayoutMetrics.scaled(12, by: scale), weight: selected ? .semibold : .medium))
                .foregroundStyle(selected ? .primary : .secondary)
                .frame(minWidth: LayoutMetrics.scaled(68, by: scale))
                .frame(height: LayoutMetrics.scaled(26, by: scale))
                .padding(.horizontal, LayoutMetrics.scaled(6, by: scale))
                .background(
                    RoundedRectangle(cornerRadius: LayoutMetrics.scaled(8, by: scale), style: .continuous)
                        .fill(selected ? Color.white.opacity(0.24) : Color.clear)
                )
        }
        .buttonStyle(.plain)
    }
}
