# Known Gaps — Evidence-Based Intake Review

**Review scope:** files present on `main` at commit `cf7e29b8f54d7c01455b17b6a7f78d8d8c8d114f`, before this branch organization change.  
**Execution status:** NOT RUN — this is a source-structure review, not a build or test report.

## Blocking build/integration gaps

1. `Package.swift` declares source path `Sources/EveryCloudForEveryone` and test path `Tests/EveryCloudForEveryoneTests`. The imported Swift files were at repository root. This organization commit moves them to the declared paths.
2. `QResistTests.swift` references `QResist`, but no corresponding implementation file exists in the imported main-branch tree.
3. `UniversalSealerTests.swift` references `UniversalCloudSealer`, but no corresponding implementation file exists in the imported main-branch tree.
4. The package manifest declares macOS 13 as its platform. iOS support is not declared in the imported manifest.

## Cryptographic naming/algorithm discrepancies

1. `Argon2Wrapper.swift` calls CryptoSwift's Scrypt implementation. It is not an Argon2id implementation. `KeyManager.swift` comments describing Argon2/Argon2id therefore overstate the actual KDF.
2. `Blake3Hasher.swift` explicitly computes SHA-256. It is not BLAKE3 despite the type name.
3. `ledger_append.py` uses SHA-256 for its event chain, not SHA3-512. Its in-process threading lock is not a cross-process file lock, and append does not first verify the existing chain.
4. This repository's own Swift/Python source tree does not vendor the wider Sovereignty stack's ML-DSA and ML-KEM adapters. This is a repository packaging/integration boundary, not evidence that those capabilities are absent from the wider stack. See [Sovereignty PQC and dashboard integration map](integrations/SOVEREIGNTY-PQC-AND-DASHBOARD.md).

## PQC integration boundary

The wider Sovereignty stack contains ML-DSA and ML-KEM components in separate repositories. This repository's own source tree does not vendor those components; that is a packaging/integration boundary, not a statement that the wider stack lacks PQC. The current source locations, provider dependencies, and native-build/test gates are recorded in [Sovereignty PQC and dashboard integration map](integrations/SOVEREIGNTY-PQC-AND-DASHBOARD.md).

The ML-DSA adapters call a locally installed liboqs provider and fail closed when it is unavailable. The GateOne ML-KEM-768 Python adapter and C ABI shim exist, and the upstream `mlkem-native` source is present in a separate repository. GateOne's own integration status still records native materialization/build/link and cryptographic tests as NOT RUN, with production DENY. Do not upgrade these states based on source presence alone.

## Compliance-scanner limitations

`tools/compliance_scan.py` is a heuristic text scanner. It detects selected strings and patterns; it does not establish cryptographic correctness, complete dependency provenance, policy compliance, or regulatory certification. Its numeric score must not be treated as a compliance attestation.

## Imported audit artifact

`docs/audits/Compliance_Audit.md` is preserved unchanged. Its content begins with Python source despite the Markdown extension and includes mixed code/document content. It is therefore retained as an imported audit artifact, not treated as an executable module or verified audit result.

## License and provenance gates

- The complete imported Sovereignty License 2.2.2 text is preserved without paraphrase.
- The SHA3-512 document digest remains `NOT_COMPUTED`; the Git blob SHA is not substituted for it.
- `authority_verified` remains `false`; no chain-of-title evidence was supplied by repository contents alone.
- The third-party materials inventory remains incomplete.
- Schedule A remains unexecuted; commercial authorization is disabled.

## Validation

No Swift build, XCTest run, Python test run, dependency audit, or production integration test is claimed by this organization change. These must be run independently after the missing implementation files and discrepancies are resolved.
