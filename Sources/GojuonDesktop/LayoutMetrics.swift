import Foundation

enum LayoutMetrics {
    static let boardWidth: CGFloat = 620
    static let boardHeight: CGFloat = 680

    static func scaled(_ value: CGFloat, by scale: CGFloat) -> CGFloat {
        value * scale
    }
}
