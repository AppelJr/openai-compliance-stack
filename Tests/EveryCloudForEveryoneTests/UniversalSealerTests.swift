import XCTest
@testable import EveryCloudForEveryone

final class UniversalSealerTests: XCTestCase {
    override func setUp() {
        super.setUp()
        UniversalCloudSealer.shared.reset()
    }

    func testSealAllFailsClosedWithoutProviderAdapters() {
        let results = UniversalCloudSealer.shared.sealAll(passphrase: "test-passphrase")
        XCTAssertEqual(results.count, CloudProvider.allCases.count)
        XCTAssertTrue(results.allSatisfy { !$0.isSuccess })
        XCTAssertEqual(UniversalCloudSealer.shared.sealedCount, 0)
    }

    func testSingleProviderFailsClosedWithoutAdapter() {
        let result = UniversalCloudSealer.shared.seal(
            provider: .iCloud,
            mode: .signalFull,
            passphrase: "test-passphrase"
        )
        XCTAssertFalse(result.isSuccess)
        XCTAssertEqual(UniversalCloudSealer.shared.sealedCount, 0)
    }

    func testLocalAESGCMSealRoundTrips() throws {
        let plaintext = Data("private local payload".utf8)
        let payload = try UniversalCloudSealer.shared.sealLocally(
            plaintext: plaintext,
            passphrase: "correct horse battery staple"
        )
        XCTAssertEqual(payload.encryption, "AES-256-GCM")
        XCTAssertEqual(payload.keyDerivation, "Scrypt")
        XCTAssertEqual(try UniversalCloudSealer.shared.openLocally(
            payload: payload,
            passphrase: "correct horse battery staple"
        ), plaintext)
        XCTAssertEqual(UniversalCloudSealer.shared.sealedCount, 1)
    }

    func testLocalSealRejectsTamperedCiphertext() throws {
        let payload = try UniversalCloudSealer.shared.sealLocally(
            plaintext: Data("tamper detection".utf8),
            passphrase: "test-passphrase"
        )
        var tampered = payload.sealedData
        tampered[0] ^= 0x01
        let modified = SealedPayload(
            sealedData: tampered,
            salt: payload.salt,
            integritySHA256: payload.integritySHA256
        )
        XCTAssertThrowsError(try UniversalCloudSealer.shared.openLocally(
            payload: modified,
            passphrase: "test-passphrase"
        ))
    }

    func testResetClearsLocalArtifacts() throws {
        _ = try UniversalCloudSealer.shared.sealLocally(
            plaintext: Data("payload".utf8),
            passphrase: "test-passphrase"
        )
        XCTAssertEqual(UniversalCloudSealer.shared.sealedCount, 1)
        UniversalCloudSealer.shared.reset()
        XCTAssertEqual(UniversalCloudSealer.shared.sealedCount, 0)
    }
}
