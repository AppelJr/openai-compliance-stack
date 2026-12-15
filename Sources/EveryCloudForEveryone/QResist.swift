import Foundation

/// A latched digest-mismatch circuit breaker.
///
/// QResist compares caller-supplied digests; it does not calculate BLAKE3,
/// authenticate a provider, attest a device, or authorize a cloud operation.
public final class QResist: @unchecked Sendable {
    public enum State: Equatable, Sendable {
        case disarmed
        case armed
        case triggered(provider: String, reason: String)
    }

    public static let shared = QResist()

    private let lock = NSLock()
    private var currentState: State = .disarmed

    private init() {}

    public var state: State {
        lock.lock()
        defer { lock.unlock() }
        return currentState
    }

    public var isTriggered: Bool {
        if case .triggered = state { return true }
        return false
    }

    public func arm() {
        lock.lock()
        defer { lock.unlock() }
        if case .triggered = currentState { return }
        currentState = .armed
    }

    public func disarm() {
        lock.lock()
        defer { lock.unlock() }
        if case .triggered = currentState { return }
        currentState = .disarmed
    }

    public func trigger(provider: String, reason: String) {
        lock.lock()
        defer { lock.unlock() }
        currentState = .triggered(provider: provider, reason: reason)
    }

    /// Returns false and latches the circuit breaker when the digests differ.
    /// The comparison does not disclose the first differing byte.
    @discardableResult
    public func validate(digest: String, expectedDigest: String, provider: String) -> Bool {
        let matches = Self.constantTimeEqual(digest, expectedDigest)
        if !matches {
            trigger(provider: provider, reason: "Digest mismatch")
        }
        return matches
    }

    /// Explicit test/session reset. A triggered state is otherwise latched.
    public func reset() {
        lock.lock()
        defer { lock.unlock() }
        currentState = .disarmed
    }

    private static func constantTimeEqual(_ lhs: String, _ rhs: String) -> Bool {
        let left = Array(lhs.utf8)
        let right = Array(rhs.utf8)
        guard left.count == right.count else { return false }

        var difference: UInt8 = 0
        for index in left.indices {
            difference |= left[index] ^ right[index]
        }
        return difference == 0
    }
}
