import Foundation

enum PinMode: String, CaseIterable, Identifiable {
    case desktop
    case alwaysOnTop

    var id: String { rawValue }

    var title: String {
        switch self {
        case .desktop:
            "贴桌面"
        case .alwaysOnTop:
            "置顶"
        }
    }
}

enum KanaScript: String, Equatable {
    case hiragana
    case katakana

    mutating func toggle() {
        self = self == .hiragana ? .katakana : .hiragana
    }

    func text(for entry: KanaEntry) -> String {
        switch self {
        case .hiragana:
            entry.hiragana
        case .katakana:
            entry.katakana
        }
    }
}

enum KanaBoardMode: String, CaseIterable, Identifiable {
    case hiragana
    case katakana
    case custom

    var id: String { rawValue }

    var title: String {
        switch self {
        case .hiragana:
            "平假名"
        case .katakana:
            "片假名"
        case .custom:
            "自定义"
        }
    }

    var script: KanaScript? {
        switch self {
        case .hiragana:
            .hiragana
        case .katakana:
            .katakana
        case .custom:
            nil
        }
    }
}

@MainActor
final class AppState: ObservableObject {
    @Published var pinMode: PinMode {
        didSet {
            UserDefaults.standard.set(pinMode.rawValue, forKey: Self.pinModeKey)
            onPinModeChange?(pinMode)
        }
    }

    @Published var boardMode: KanaBoardMode {
        didSet {
            UserDefaults.standard.set(boardMode.rawValue, forKey: Self.boardModeKey)
            if boardMode.script != nil {
                tileResetID = UUID()
            }
        }
    }

    @Published var tileResetID = UUID()

    var onPinModeChange: ((PinMode) -> Void)?

    private static let pinModeKey = "pinMode"
    private static let boardModeKey = "boardMode"

    init() {
        let pinModeRawValue = UserDefaults.standard.string(forKey: Self.pinModeKey)
        pinMode = pinModeRawValue.flatMap(PinMode.init(rawValue:)) ?? .desktop

        let boardModeRawValue = UserDefaults.standard.string(forKey: Self.boardModeKey)
        boardMode = boardModeRawValue.flatMap(KanaBoardMode.init(rawValue:)) ?? .hiragana
    }

    func enterCustomMode() {
        guard boardMode != .custom else { return }
        boardMode = .custom
    }
}
