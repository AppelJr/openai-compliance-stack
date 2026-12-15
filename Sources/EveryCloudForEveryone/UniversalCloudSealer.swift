import Foundation

/// A locally encrypted payload. This is not a cloud upload receipt.
public struct SealedPayload: Equatable, Sendable {
    public let sealedData: Data
    public let salt: Data
    public let integritySHA256: String
    public let encryption: String
    public let keyDerivation: String

    public init(
        sealedData: Data,
        salt: Data,
        integritySHA256: String,
        encryption: String = "AES-256-GCM",
        keyDerivation: String = "Scrypt"
    ) {
        self.sealedData = sealedData
        self.salt = salt
        self.integritySHA256 = integritySHA256
        self.encryption = encryption
        self.keyDerivation = keyDerivation
    }
}

public enum UniversalCloudSealerError: Error, Equatable, Sendable {
    case integrityMismatch
}

/// Local sealing plus a fail-closed cloud-provider boundary.
///
/// No provider adapters are registered in this package. Provider-specific
/// operations therefore return failures and never claim that a cloud account
/// or remote object was sealed. Local AES-GCM sealing is available separately.
public final class UniversalCloudSealer: @unchecked Sendable {
    public static let shared = UniversalCloudSealer()

    private let lock = NSLock()
    private var localArtifacts: [SealedPayload] = []

    private init() {}

    public var sealedCount: Int {
        lock.lock()
        defer { lock.unlock() }
        return localArtifacts.count
    }

    public var sealedArtifacts: [SealedPayload] {
        lock.lock()
        defer { lock.unlock() }
        return localArtifacts
    }

    /// Provider adapters are absent; this method reports one failure per
    /// declared provider and performs no network operation.
    public func sealAll(passphrase _: String) -> [EnforcementResult] {
        CloudProvider.allCases.map { provider in
            .failure(
                provider: provider.rawValue,
                reason: "No provider adapter is registered; no cloud operation was attempted."
            )
        }
    }

    /// Provider adapters are absent; the requested mode is included in the
    /// reason so callers can distinguish the requested operation.
    public func seal(
        provider: CloudProvider,
        mode: EncryptionMode,
        passphrase _: String
    ) -> EnforcementResult {
        .failure(
            provider: provider.rawValue,
            reason: "No provider adapter is registered for mode \(mode.rawValue); no cloud operation was attempted."
        )
    }

    /// Encrypts bytes locally with AES-256-GCM and the package's Scrypt KDF.
    /// The SHA-256 field is a corruption check, not a signature or BLAKE3 hash.
    @discardableResult
    public func sealLocally(plaintext: Data, passphrase: String) throws -> SealedPayload {
        let result = try ContractEnforcer.shared.seal(plaintext: plaintext, passphrase: passphrase)
        let payload = SealedPayload(
            sealedData: result.sealed,
            salt: result.salt,
            integritySHA256: SHA256Hasher.hash(result.sealed)
        )

        lock.lock()
        localArtifacts.append(payload)
        lock.unlock()
        return payload
    }

    /// Verifies the local SHA-256 corruption check, then authenticates and
    /// decrypts the AES-GCM sealed box.
    public func openLocally(payload: SealedPayload, passphrase: String) throws -> Data {
        guard Self.constantTimeHexEqual(
            SHA256Hasher.hash(payload.sealedData),
            payload.integritySHA256
        ) else {
            throw UniversalCloudSealerError.integrityMismatch
        }
        return try ContractEnforcer.shared.open(
            sealedData: payload.sealedData,
            salt: payload.salt,
            passphrase: passphrase
        )
    }

    public func reset() {
        lock.lock()
        localArtifacts.removeAll(keepingCapacity: false)
        lock.unlock()
    }

    private static func constantTimeHexEqual(_ lhs: String, _ rhs: String) -> Bool {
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
