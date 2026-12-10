public struct Counter: Sendable {
    public private(set) var value: Int

    public init(value: Int = 0) {
        self.value = max(0, value)
    }

    public mutating func increment() { value += 1 }

    /// Never goes below zero.
    public mutating func decrement() { value = max(0, value - 1) }
}
