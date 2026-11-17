[![CI](https://github.com/AppelJr/openai-compliance-stack/actions/workflows/ci.yml/badge.svg)](https://github.com/AppelJr/openai-compliance-stack/actions/workflows/ci.yml)

# OpenAI Compliance Stack

Sovereignty-compatible integration and compliance workspace.

**Repository:** `AppelJr/openai-compliance-stack`  
**Status reviewed:** 2026-11-16  
**Repository release status:** `NOT_APPROVED`  
**Production status:** `NOT_APPROVED`  
**Current review PR:** [#3 — OpenAI provider compliance and royalty agreement review](https://github.com/AppelJr/openai-compliance-stack/pull/3)  
**PR state:** `OPEN` · **Mergeability:** `CLEAN` · **Base:** `OpenAI/GPT`  
**Review branch:** `codex/openai-royalty-compliance-review`

> **Current disposition:** The OpenAI provider compatibility and deal-specific royalty agreement documentation is prepared in PR #3 for owner review. It is not merged, legally executed, or a production approval. The repository remains a work in progress.

## Current status at a glance

| Area | Current state | Evidence / boundary |
|---|---|---|
| OpenAI provider compatibility review | **DOCUMENTED — PR REVIEW** | `docs/licensing/OPENAI-PROVIDER-COMPATIBILITY.md` |
| Commercial royalty agreement | **TEMPLATE — NOT EXECUTED** | `LICENSES/COMMERCIAL-ROYALTY-AGREEMENT-TEMPLATE.md` |
| Sovereignty License 2.2.2 | **PRESERVED — RELEASE NOT APPROVED** | Exact license text retained; companion docs do not amend it |
| Licensor ownership authority | **UNVERIFIED** | `provenance/ownership-manifest.json`: `authority_verified: false` |
| License SHA3-512 integrity digest | **NOT COMPUTED** | `provenance/license-integrity.json`: `status: NOT_COMPUTED` |
| Commercial Schedule A | **NOT EXECUTED** | No rate or commercial grant is active |
| Swift build / XCTest | **NOT RUN** | No build or test result is asserted by this documentation PR |
| Python tests / security validation | **NOT RUN** | No test or security certification is asserted |
| OpenAI approval / legal opinion | **NOT ASSERTED** | No provider approval or legal opinion is represented |
| Production release | **NOT APPROVED** | Requires separate owner authorization and validation evidence |

## PR #3 — current change under review

The review branch is based on `OpenAI/GPT` and is currently seven commits ahead and zero commits behind that base. The pull request contains six changed files: 475 additions and three deletions.

### Included changes

- `docs/licensing/OPENAI-PROVIDER-COMPATIBILITY.md` — provider agreement selection, Input/Output ownership boundaries, model-development restrictions, the announced 2026-11-20 Usage Policy change, model-access intermediary approval, API retention, Codex third-party licensing, GPT sharing, Licensed Materials, feedback, indemnity, and royalty boundaries.
- `LICENSES/COMMERCIAL-ROYALTY-AGREEMENT-TEMPLATE.md` — deal-specific negotiation template with no default rate and no implied commercial grant.
- Updated `README.md`, `LICENSES/README.md`, `LICENSES/COMMERCIAL-ROYALTY-SCHEDULE.md`, and `docs/REPOSITORY_MAP.md` to link and classify the new material.

**PR review URL:** https://github.com/AppelJr/openai-compliance-stack/pull/3

The pull request is open and GitHub currently reports it as mergeable with a clean merge state. No workflow runs or commit status checks were returned for the current PR head at the time of this status update. A clean mergeability result is not a CI pass.

## Repository lanes

### Swift package — cloud sealing and enforcement

- Sources: `Sources/EveryCloudForEveryone/`
- Tests: `Tests/EveryCloudForEveryoneTests/`
- Manifest: `Package.swift`
- The imported package manifest targets macOS 13 and uses swift-crypto and CryptoSwift.

The Swift package is not represented as a validated OpenAI adapter. Its source and tests require a build/test pass, and the gaps below remain open.

### Python utilities — compliance scan and evidence ledger

- `tools/compliance_scan.py`
- `tools/ledger_append.py`

These are standalone utilities. They are not yet integrated into the Swift package or a complete OpenAI provider adapter. The compliance scanner is heuristic and must not be treated as a compliance attestation.

### Governance, audit, and reference material

- `docs/audits/` — imported audit artifact
- `docs/handbook/` — memory/SCAR governance handbook
- `docs/integrations/nids/` — NIDS/SIEM integration notes
- `docs/references/` — imported standards workbooks
- `docs/licensing/` — provider compatibility and compliance references
- `LICENSES/` — versioned license and commercial agreement templates
- `provenance/` — ownership and integrity status records
- `scar/license-events/` — license event evidence contract

## Security and authority boundaries

- Human owner authorization is separate from provider execution.
- Provider output is not authorization.
- Repository or account administration does not prove intellectual-property ownership.
- Third-party materials remain subject to their original licenses and notices.
- Missing, invalid, stale, or unverifiable authorization evidence must fail closed.
- OpenAI's agreement with its customer is separate from the Sovereignty Licensor-Licensee agreement. The Sovereignty License does not amend OpenAI's terms or bind OpenAI as a non-party.
- OpenAI Output is not automatically Sovereignty-owned or royalty-bearing material.
- Ordinary application integration must be distinguished from a service that gives third parties direct access to OpenAI models.
- No OpenAI provider approval, zero-retention configuration, or universal local-only processing claim is made here.

## Known implementation and validation gaps

The source-structure review is recorded in [docs/KNOWN_GAPS.md](docs/KNOWN_GAPS.md). The following remain material:

1. The Swift test tree references `QResist` and `UniversalCloudSealer`, but corresponding implementation files were not present in the reviewed source tree.
2. `Argon2Wrapper.swift` calls CryptoSwift Scrypt; it is not an Argon2id implementation.
3. `Blake3Hasher.swift` computes SHA-256; it is not BLAKE3.
4. `ledger_append.py` uses SHA-256 rather than SHA3-512, uses an in-process threading lock rather than a cross-process file lock, and does not verify the existing chain before append.
5. The imported material does not establish an ML-DSA, ML-KEM, or other post-quantum cryptographic implementation.
6. `tools/compliance_scan.py` is a heuristic text scanner; its score is not proof of cryptographic correctness, complete dependency provenance, policy compliance, or certification.
7. The imported audit artifact is preserved as received and is not treated as a verified audit result.

No Swift build, XCTest run, Python test run, dependency audit, or production integration test is claimed by this status update.

## License and commercial authorization

The Sovereignty License 2.2.2 text is preserved at:

- [Root license](LICENSE)
- [Versioned license](LICENSES/SOVEREIGNTY-LICENSE-2.2.2.md)
- [License package status](LICENSES/README.md)
- [Commercial Royalty Schedule — Schedule A](LICENSES/COMMERCIAL-ROYALTY-SCHEDULE.md)
- [Commercial Royalty Agreement Template](LICENSES/COMMERCIAL-ROYALTY-AGREEMENT-TEMPLATE.md)

Current legal/provenance controls:

- Ownership authority remains **UNVERIFIED**. The ownership manifest has `authority_verified: false` and no ownership assertions.
- The third-party materials inventory remains incomplete.
- The license SHA3-512 digest remains **NOT_COMPUTED**. A Git blob SHA is not substituted for the required digest.
- Schedule A remains **NOT EXECUTED**.
- Commercial authorization remains **DISABLED**. No royalty rate, minimum, fee, or commercial right is inferred.
- The royalty template is for deal-specific negotiation only; it does not establish authority or grant commercial rights.

## Change, merge, and release discipline

- Review and integrate this work on the `OpenAI/GPT` lane through the dedicated PR branch.
- PR merge is an owner decision and is not the same as legal execution or production approval.
- Do not treat repository organization, documentation completion, test presence, or mergeability as a successful build, security validation, legal opinion, or release authorization.
- Re-run the applicable checks after implementation changes and record actual evidence.
- Keep `NOT RUN`, `UNVERIFIED`, `NOT COMPUTED`, and `NOT EXECUTED` states explicit until supported evidence changes them.
