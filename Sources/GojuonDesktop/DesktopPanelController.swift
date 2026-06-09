import AppKit
import SwiftUI

@MainActor
final class DesktopPanelController {
    private let appState: AppState
    private let window: NSWindow

    init(appState: AppState) {
        self.appState = appState

        window = NSWindow(
            contentRect: NSRect(x: 80, y: 120, width: 620, height: 680),
            styleMask: [.titled, .resizable, .fullSizeContentView],
            backing: .buffered,
            defer: false
        )

        configurePanel()
    }

    func show() {
        window.orderFrontRegardless()
    }

    func applyPinMode(_ mode: PinMode) {
        switch mode {
        case .desktop:
            window.level = NSWindow.Level(rawValue: Int(CGWindowLevelForKey(.desktopIconWindow)) + 1)
        case .alwaysOnTop:
            window.level = .floating
        }
    }

    private func configurePanel() {
        window.isOpaque = false
        window.backgroundColor = .clear
        window.hasShadow = false
        window.hidesOnDeactivate = false
        window.titleVisibility = .hidden
        window.titlebarAppearsTransparent = true
        window.standardWindowButton(.closeButton)?.isHidden = true
        window.standardWindowButton(.miniaturizeButton)?.isHidden = true
        window.standardWindowButton(.zoomButton)?.isHidden = true
        window.minSize = NSSize(width: 420, height: 461)
        window.maxSize = NSSize(width: 960, height: 1053)
        window.contentAspectRatio = NSSize(width: 620, height: 680)
        window.isMovableByWindowBackground = true
        window.ignoresMouseEvents = false
        window.collectionBehavior = [
            .canJoinAllSpaces,
            .stationary,
            .ignoresCycle,
            .fullScreenAuxiliary
        ]
        window.contentView = NSHostingView(rootView: ContentView(appState: appState))
        applyPinMode(appState.pinMode)
    }
}
