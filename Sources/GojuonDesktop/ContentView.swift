import SwiftUI

struct ContentView: View {
    @ObservedObject var appState: AppState

    var body: some View {
        GeometryReader { proxy in
            boardContent(scale: scale(for: proxy.size))
                .frame(width: proxy.size.width, height: proxy.size.height, alignment: .topLeading)
        }
        .frame(minWidth: 420, minHeight: 461)
    }

    private func boardContent(scale: CGFloat) -> some View {
        VStack(alignment: .leading, spacing: LayoutMetrics.scaled(14, by: scale)) {
            HStack(alignment: .center) {
                VStack(alignment: .leading, spacing: LayoutMetrics.scaled(2, by: scale)) {
                    Text("五十音")
                        .font(.system(size: LayoutMetrics.scaled(28, by: scale), weight: .semibold))
                    Text("点击单个磁贴切换平/片假名，罗马音始终显示")
                        .font(.system(size: LayoutMetrics.scaled(12, by: scale)))
                        .foregroundStyle(.secondary)
                }

                Spacer()
                DisplayModeControls(appState: appState, scale: scale)
            }

            KanaGridView(appState: appState, rows: KanaData.rows, columns: KanaData.columns, scale: scale)
        }
        .padding(LayoutMetrics.scaled(18, by: scale))
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .background(
            GlassBackgroundView()
                .clipShape(RoundedRectangle(cornerRadius: LayoutMetrics.scaled(24, by: scale), style: .continuous))
        )
        .overlay(
            RoundedRectangle(cornerRadius: LayoutMetrics.scaled(24, by: scale), style: .continuous)
                .stroke(Color.white.opacity(0.22), lineWidth: max(1, scale))
        )
    }

    private func scale(for size: CGSize) -> CGFloat {
        min(size.width / LayoutMetrics.boardWidth, size.height / LayoutMetrics.boardHeight)
    }
}
