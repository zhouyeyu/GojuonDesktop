import Foundation

struct KanaEntry: Identifiable, Equatable, Sendable {
    let hiragana: String
    let katakana: String
    let romaji: String

    var id: String { romaji }
}

struct KanaGridRow: Identifiable, Equatable, Sendable {
    let label: String
    let cells: [KanaEntry?]

    var id: String { label }
}

enum KanaData {
    static let columns = ["a", "i", "u", "e", "o"]

    static let rows: [KanaGridRow] = [
        row("あ", [
            entry("あ", "ア", "a"),
            entry("い", "イ", "i"),
            entry("う", "ウ", "u"),
            entry("え", "エ", "e"),
            entry("お", "オ", "o")
        ]),
        row("か", [
            entry("か", "カ", "ka"),
            entry("き", "キ", "ki"),
            entry("く", "ク", "ku"),
            entry("け", "ケ", "ke"),
            entry("こ", "コ", "ko")
        ]),
        row("さ", [
            entry("さ", "サ", "sa"),
            entry("し", "シ", "shi"),
            entry("す", "ス", "su"),
            entry("せ", "セ", "se"),
            entry("そ", "ソ", "so")
        ]),
        row("た", [
            entry("た", "タ", "ta"),
            entry("ち", "チ", "chi"),
            entry("つ", "ツ", "tsu"),
            entry("て", "テ", "te"),
            entry("と", "ト", "to")
        ]),
        row("な", [
            entry("な", "ナ", "na"),
            entry("に", "ニ", "ni"),
            entry("ぬ", "ヌ", "nu"),
            entry("ね", "ネ", "ne"),
            entry("の", "ノ", "no")
        ]),
        row("は", [
            entry("は", "ハ", "ha"),
            entry("ひ", "ヒ", "hi"),
            entry("ふ", "フ", "fu"),
            entry("へ", "ヘ", "he"),
            entry("ほ", "ホ", "ho")
        ]),
        row("ま", [
            entry("ま", "マ", "ma"),
            entry("み", "ミ", "mi"),
            entry("む", "ム", "mu"),
            entry("め", "メ", "me"),
            entry("も", "モ", "mo")
        ]),
        row("や", [
            entry("や", "ヤ", "ya"),
            nil,
            entry("ゆ", "ユ", "yu"),
            nil,
            entry("よ", "ヨ", "yo")
        ]),
        row("ら", [
            entry("ら", "ラ", "ra"),
            entry("り", "リ", "ri"),
            entry("る", "ル", "ru"),
            entry("れ", "レ", "re"),
            entry("ろ", "ロ", "ro")
        ]),
        row("わ", [
            entry("わ", "ワ", "wa"),
            nil,
            nil,
            nil,
            entry("を", "ヲ", "wo")
        ]),
        row("ん", [
            nil,
            nil,
            entry("ん", "ン", "n"),
            nil,
            nil
        ])
    ]

    static var entries: [KanaEntry] {
        rows.flatMap { $0.cells.compactMap { $0 } }
    }

    private static func row(_ label: String, _ cells: [KanaEntry?]) -> KanaGridRow {
        KanaGridRow(label: label, cells: cells)
    }

    private static func entry(_ hiragana: String, _ katakana: String, _ romaji: String) -> KanaEntry {
        KanaEntry(hiragana: hiragana, katakana: katakana, romaji: romaji)
    }
}
