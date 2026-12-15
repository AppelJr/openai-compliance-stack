import Foundation
import Crypto

/// Computes SHA-256 integrity digests.
///
/// This type does not implement BLAKE3. Callers that require BLAKE3 must use
/// a separately verified BLAKE3 implementation; SHA-256 is never substituted
/// silently.
public struct SHA256Hasher: Sendable {
    public static func hash(_ data: Data) -> String {
        let digest = SHA256.hash(data: data)
        return digest.map { String(format: "%02x", $0) }.joined()
    }

    public static func hash(_ string: String) -> String {
        hash(Data(string.utf8))
    }

    public static func verify(data: Data, expectedHex: String) -> Bool {
        constantTimeEqual(hash(data), expectedHex.lowercased())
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

/// Deprecated compatibility alias. This computes SHA-256, not BLAKE3.
@available(*, deprecated, message: "This is SHA-256, not BLAKE3. Use SHA256Hasher.")
public typealias Blake3Hasher = SHA256Hasher
