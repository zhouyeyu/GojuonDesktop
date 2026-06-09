import XCTest
@testable import GojuonDesktop

final class KanaDataTests: XCTestCase {
    func testHasExpectedLayoutSize() {
        XCTAssertEqual(KanaData.columns, ["a", "i", "u", "e", "o"])
        XCTAssertEqual(KanaData.rows.count, 11)
        XCTAssertTrue(KanaData.rows.allSatisfy { $0.cells.count == 5 })
    }

    func testIncludesIrregularRomaji() throws {
        try expectEntry(romaji: "shi", hiragana: "し", katakana: "シ")
        try expectEntry(romaji: "chi", hiragana: "ち", katakana: "チ")
        try expectEntry(romaji: "tsu", hiragana: "つ", katakana: "ツ")
        try expectEntry(romaji: "fu", hiragana: "ふ", katakana: "フ")
        try expectEntry(romaji: "wo", hiragana: "を", katakana: "ヲ")
        try expectEntry(romaji: "n", hiragana: "ん", katakana: "ン")
    }

    func testKeepsTraditionalBlankCells() throws {
        let yaRow = try XCTUnwrap(KanaData.rows.first { $0.label == "や" })
        XCTAssertEqual(yaRow.cells.map { $0?.romaji }, ["ya", nil, "yu", nil, "yo"])

        let waRow = try XCTUnwrap(KanaData.rows.first { $0.label == "わ" })
        XCTAssertEqual(waRow.cells.map { $0?.romaji }, ["wa", nil, nil, nil, "wo"])

        let nRow = try XCTUnwrap(KanaData.rows.first { $0.label == "ん" })
        XCTAssertEqual(nRow.cells.map { $0?.romaji }, [nil, nil, "n", nil, nil])
    }

    private func expectEntry(romaji: String, hiragana: String, katakana: String) throws {
        let entry = try XCTUnwrap(KanaData.entries.first { $0.romaji == romaji })
        XCTAssertEqual(entry.hiragana, hiragana)
        XCTAssertEqual(entry.katakana, katakana)
    }
}
