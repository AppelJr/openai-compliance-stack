# Known Gaps — Evidence-Based Status

**Source review base:** `main` at `39f9bbaae8a7db145096d9f81dd64d00d9452178`, before this remediation branch.
**Execution status:** source review only; the new Swift workflow must run on this repository's PR before a PASS is recorded.

## Implemented in this branch

1. `QResist.swift` is a thread-safe, latched digest-mismatch circuit breaker. It compares supplied digests; it does not calculate BLAKE3 or provide device/provider attestation.
2. `UniversalCloudSealer.swift` provides local AES-256-GCM sealing/opening through the existing Scrypt KDF. Provider-specific operations fail closed because no cloud adapters are registered.
3. `SHA256Hasher.swift` names the actual SHA-256 algorithm. A deprecated `Blake3Hasher` alias remains for source compatibility only and computes SHA-256.
4. `ScryptWrapper.swift` names the actual CryptoSwift Scrypt KDF. It is not Argon2id.
5. `.github/workflows/swift.yml` runs `swift test --parallel` on macOS 15 for pushes and pull requests to main.

## Remaining implementation gaps

1. BLAKE3 is not implemented in this Swift package.
2. Argon2id is not implemented; the current KDF is Scrypt.
3. No cloud provider adapters, credential exchange, remote uploads, or remote sealing operations are implemented.
4. ML-DSA, ML-KEM, SLH-DSA, and other post-quantum signing/key exchange are not established by this repository.
5. `ledger_append.py` uses SHA-256 rather than SHA3-512, uses an in-process threading lock rather than a cross-process file lock, and does not verify the existing chain before append.
6. `tools/compliance_scan.py` is a heuristic text scanner, not a compliance attestation or security certification.
7. The imported audit artifact is preserved as received and is not treated as a verified audit result.

## Provenance and legal authority gaps

- `provenance/ownership-manifest.json` records `status: UNVERIFIED`, `authority_verified: false`, and empty ownership/third-party inventories.
- `provenance/license-integrity.json` records the license SHA3-512 digest as computed and a GitHub-verified OpenPGP commit signature. It explicitly leaves ownership authority UNVERIFIED and commercial authorization DISABLED.
- `scar/license-events/` contains only an evidence-contract README. No signed SCAR event record or independent SCAR verification receipt is present in the repository.
- Schedule A is not executed. Commercial authorization is not established.
- No independent legal opinion is present in the repository.

## Validation

The historical main CI run cited by the README is not evidence for the current main HEAD. The new Swift workflow is configured in this branch; actual build/test status must be taken from this repository's own PR run and inspected logs.
