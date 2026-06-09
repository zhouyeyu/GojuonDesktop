import SwiftUI

struct KanaGridView: View {
    @ObservedObject var appState: AppState
    let rows: [KanaGridRow]
    let columns: [String]
    let scale: CGFloat

    var body: some View {
        Grid(horizontalSpacing: LayoutMetrics.scaled(7, by: scale), verticalSpacing: LayoutMetrics.scaled(7, by: scale)) {
            GridRow {
                Text("")
                    .frame(width: LayoutMetrics.scaled(32, by: scale), height: LayoutMetrics.scaled(18, by: scale))

                ForEach(columns, id: \.self) { column in
                    Text(column)
                        .font(.system(size: LayoutMetrics.scaled(11, by: scale), weight: .medium))
                        .foregroundStyle(.secondary)
                        .frame(width: LayoutMetrics.scaled(96, by: scale))
                }
            }

            ForEach(rows) { row in
                GridRow {
                    Text(row.label)
                        .font(.system(size: LayoutMetrics.scaled(13, by: scale), weight: .semibold))
                        .foregroundStyle(.secondary)
                        .frame(width: LayoutMetrics.scaled(32, by: scale), height: LayoutMetrics.scaled(40, by: scale))

                    ForEach(row.cells.indices, id: \.self) { index in
                        if let entry = row.cells[index] {
                            KanaTileView(
                                entry: entry,
                                boardMode: appState.boardMode,
                                resetID: appState.tileResetID,
                                scale: scale,
                                onCustomize: { appState.enterCustomMode() }
                            )
                        } else {
                            EmptyKanaTileView(scale: scale)
                        }
                    }
                }
            }
        }
    }
}
