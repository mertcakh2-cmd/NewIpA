import XCTest
@testable import AppCore

final class CounterTests: XCTestCase {
    func testIncrement() {
        var c = Counter()
        c.increment()
        XCTAssertEqual(c.value, 1)
    }

    func testDecrementStopsAtZero() {
        var c = Counter()
        c.decrement()
        XCTAssertEqual(c.value, 0)
    }

    func testNegativeStartIsClamped() {
        XCTAssertEqual(Counter(value: -5).value, 0)
    }
}
