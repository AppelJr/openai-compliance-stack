[![CI](https://github.com/AppelJr/openai-compliance-stack/actions/workflows/ci.yml/badge.svg)](https://github.com/AppelJr/openai-compliance-stack/actions/workflows/ci.yml)

# OpenAI Compliance Stack

Sovereignty-compatible OpenAI integration, provider-compliance documentation, licensing controls, and cryptographic provenance workspace.

**Repository:** `AppelJr/openai-compliance-stack`  
**Default branch:** `main`  
**Release:** [OpenAI-ChatGPT-Compliance-v1.0.0](https://github.com/AppelJr/openai-compliance-stack/releases/tag/OpenAI-ChatGPT-Compliance-v1.0.0) — **PUBLISHED**  
**Release tag target:** `07d79e151fede6760c9a87f7f6d1e671889dec96`  
**Current main CI:** **NOT_VERIFIED** — cited run #9 is not evidence for the current main HEAD  
**Owner internal operation:** **OWNER-DECLARED; NOT REPOSITORY-VERIFIED**  
**Commercial deployment of Covered Materials:** **NOT AUTHORIZED** (executed Schedule A and required counsel approval pending)

> **Current disposition:** The v1.0.0 GitHub release is published. `license-integrity.json` records a SHA3-512 digest and reports a GitHub API OpenPGP signature-verification result; this review did not independently recompute the digest or re-query the signature-verification object. The repository does **not** establish ownership or chain of title: the ownership manifest is `UNVERIFIED`, `authority_verified` is `false`, and its ownership/third-party inventories are empty. No signed SCAR license-event record is present in `scar/license-events/`; that directory contains only its evidence-contract README. Commercial authorization remains disabled and Schedule A is not executed. Amendment 2.2.3 remains a counsel-review draft and is not effective.

## Release and repository state

| Item | Verified state | Evidence |
|---|---|---|
| GitHub release | **PUBLISHED**; | [v1.0.0 release](https://github.com/AppelJr/openai-compliance-stack/releases/tag/OpenAI-ChatGPT-Compliance-v1.0.0) |
| Release tag | `OpenAI-ChatGPT-Compliance-v1.0.0` | Tag resolves to commit `07d79e1` |
| Release commit signature | **MANIFEST-REPORTED VERIFIED; NOT RECHECKED** | `license-integrity.json` reports GitHub API OpenPGP verification; independent recheck not performed in this review | [Signed commit](https://github.com/AppelJr/openai-compliance-stack/commit/07d79e151fede6760c9a87f7f6d1e671889dec96) |
| Main CI | **NOT_VERIFIED for current main HEAD** | Cited run #9 is stale relative to current main; this PR adds an actual Swift test workflow |
| Pull requests #1–#4 | **MERGED** | [Pull requests](https://github.com/AppelJr/openai-compliance-stack/pulls?q=is%3Apr) |
| Release assets | **None attached** | GitHub provides source archives for the tag |
| Owner internal operation | **OWNER-DECLARED; NOT REPOSITORY-VERIFIED** | No owner authorization artifact is present in the provenance manifest |
| Commercial deployment of Covered Materials | **NOT AUTHORIZED** | Requires counsel sign-off and a valid, fully executed Schedule A |

The release commit is a signed repository snapshot. The signature authenticates the commit object and its referenced tree, including the license blob; it is not represented as a detached signature over the license file alone. The GitHub verification result is the evidence cited here. Do not infer a public-key fingerprint or detached-signature artifact that is not published in this repository.

## Sovereignty License 2.2.2 — integrity and authority

**Canonical artifact:** [`LICENSES/SOVEREIGNTY-LICENSE-2.2.2.md`](LICENSES/SOVEREIGNTY-LICENSE-2.2.2.md)  
**Root copy:** [`LICENSE`](LICENSE)  
**Git blob SHA-1 (Git object identifier, not the document digest):** `1a25c6eb951658adb5ce1d931001d7ed101762ca`  
**SHA3-512 digest (manifest-reported for the 30,584-byte artifact; not recomputed in this review):**

```text
233285d9d4563dcd298b985624926e34207b2b296e24ae715fc4c10bb81b947ac49287a4bf9f206f6054d5f7e92b1a57a1062bb8398aa2fbfd905dd96301adcb
```

**Signature evidence:** The release tag points to commit `07d79e151fede6760c9a87f7f6d1e671889dec96`. GitHub's commit verification reports the PGP signature as valid. That signed commit tree contains the license artifact identified by the blob SHA above.

### Legal and commercial boundaries

| Control | Current state |
|---|---|
| Commit-level cryptographic signature | **MANIFEST-REPORTED VERIFIED; NOT RECHECKED** | Manifest reports GitHub API verification; connector did not expose the verification object for independent recheck |
| License SHA3-512 integrity digest | **MANIFEST-RECORDED; NOT RECOMPUTED** | `license-integrity.json` contains a digest; exact-byte recomputation not performed in this review |
| Ownership / chain of title | **UNVERIFIED** | `authority_verified: false`; no ownership assertions supplied |
| Third-party materials inventory | **INCOMPLETE** | Manifest inventory is empty; third-party rights remain unverified |
| Commercial Schedule A | **NOT EXECUTED** |
| Commercial authorization for Covered Materials | **NOT AUTHORIZED** | Requires verified authority over the identified materials, counsel sign-off, and a valid, fully executed Schedule A |
| Owner internal operation | **OWNER-DECLARED; NOT REPOSITORY-VERIFIED** | No signed owner authorization artifact is present in this repository |
| OpenAI endorsement, certification, or partnership | **NOT ASSERTED** |
| Independent legal opinion | **NOT PROVIDED / UNVERIFIED** | No opinion artifact is present in this repository |


A valid commit signature and matching digest establish cryptographic provenance and byte integrity within their stated scope. They do not prove that the signer owns every repository component or has authority to license third-party materials. The ownership manifest records `status: UNVERIFIED` and `authority_verified: false`. A signed commit authenticates the manifest bytes; it does not prove the truth of ownership assertions or chain of title. 

**Immutable-version note:** The published 2.2.2 license text still contains release-candidate / pre-publication wording in its body. That wording is stale relative to the published GitHub release and computed digest. The versioned license has not been silently rewritten. Correcting the instrument's own status language requires a separately versioned revision or explicit erratum, preserving 2.2.2 byte-for-byte.

## OpenAI provider compliance scope

[`docs/licensing/OPENAI-PROVIDER-COMPATIBILITY.md`](docs/licensing/OPENAI-PROVIDER-COMPATIBILITY.md) documents the boundary between:

1. OpenAI and its customer under the applicable consumer, business/API, service, and usage terms.
2. The Sovereignty Licensor and Licensee under Sovereignty License 2.2.2 and any separately executed commercial agreement.
3. Third-party rights holders and users/distributors under their original licenses and notices.

The document covers Input/Output allocation, provider-specific model-use restrictions, API data handling and retention, Codex-generated code and third-party licensing, GPT sharing, OpenAI Licensed Materials, feedback, indemnity boundaries, and model-access intermediary review.

This is a provider-compatibility reference, not an OpenAI-issued approval, legal opinion, or runtime compliance attestation. OpenAI's terms are not amended by the Sovereignty License. OpenAI models, services, APIs, trademarks, and other provider-owned materials are not claimed as Sovereignty-owned property. OpenAI Output is not automatically a Sovereignty Contribution or royalty-bearing Covered Material.

## Verification

- **Release snapshot:** GitHub reports the PGP signature on the v1.0.0 release commit as valid. This is commit-level verification, not a detached signature over the license file.
- **SCAR license event:** **NOT PRESENT IN THIS REPOSITORY.** `scar/license-events/README.md` defines the required event fields and explicitly says no event record is fabricated by the placeholder. No event JSON, signature sidecar, signer trust bundle, or independent verification receipt is present here. Any separately held owner-side signature must be independently supplied and verified before this repository can claim a SCAR seal.
- **Evidence-chain scope:** No owner-side SCAR event or signature is present in this repository. `scar/license-events/` contains only the evidence-contract README. The previous README claim that an owner-side signature attested a SCAR event is withdrawn; no signed provenance chain is claimed here.
- **Authority boundary:** The provenance manifest reports a GitHub API OpenPGP commit-signature verification result and records a license digest; this review did not independently re-query the signature object or recompute the digest. It does not contain a SCAR event or SCAR verification receipt. Repository CI is separate and is not a legal or ownership attestation.
- **Amendment 2.2.3:** A separate counsel-review draft, **NOT EFFECTIVE**, pending counsel review and Key two execution.
- **Internal owner operation:** Any owner-declared internal operation is separate from repository-verifiable ownership and commercial rights. This repository does not contain a signed owner authorization artifact for that operational scope.
- **Commercial rights:** Commercial use, distribution, sublicensing, or deployment of Covered Materials for third parties requires verified authority over the identified materials, counsel sign-off, and a completed, valid, executed Schedule A. Repository access, publication, passage of time, payment alone, or an incomplete Schedule A grants no such rights.

## Commercial licensing

- [SOVEREIGNTY LICENSE 2.2.3 — Revenue Trigger Amendment](LICENSES/SOVEREIGNTY-LICENSE-2.2.3-AMENDMENT.md) is a counsel-review draft. It preserves 2.2.2 unchanged; it is not effective, and no commercial rights or royalty rate are created by the draft.
- [Commercial Royalty Agreement Template](LICENSES/COMMERCIAL-ROYALTY-AGREEMENT-TEMPLATE.md) is a negotiation template, not an executed agreement.
- [Commercial Royalty Schedule — Schedule A](LICENSES/COMMERCIAL-ROYALTY-SCHEDULE.md) remains **NOT EXECUTED**.
- No royalty percentage, minimum, fee, or commercial grant is inferred.
- Commercial exploitation or third-party deployment of Covered Materials requires verified authority over specifically identified materials, counsel sign-off, and a completed, valid, executed Schedule A. Publication of the repository or license package does not satisfy those conditions.
- OpenAI charges, provider fees, and third-party license fees are not automatically Sovereignty revenue or royalty-bearing property.

## Python release workflow

The Python utility modules are packaged as `openai-compliance-stack-tools` using the repository's `pyproject.toml`. The release workflow pins every GitHub Action to a full commit SHA and uses Node.js 24-compatible action releases. Its package version tag mapping follows this repository's release convention: `OpenAI-ChatGPT-Compliance-v<version>`. The PyPI publishing job is fail-closed behind the repository variable `PYPI_PUBLISH_ENABLED=true`; until that variable is explicitly enabled and the PyPI Trusted Publisher is configured, the workflow builds and retains the distributions without publishing them. The build validates the Python utilities and preserves a compliance scan report. The scanner is heuristic and does not certify compliance.

## Architecture and repository lanes

### Swift package — local sealing and fail-closed cloud boundary

- Sources: `Sources/EveryCloudForEveryone/`
- Tests: `Tests/EveryCloudForEveryoneTests/`
- Manifest: `Package.swift`
- Declared platform: macOS 13
- Dependencies: swift-crypto and CryptoSwift

The Swift package provides local AES-256-GCM sealing with Scrypt and a fail-closed cloud-provider boundary. No cloud provider adapter or OpenAI provider integration is implemented. The new macOS Swift CI workflow must pass on this repository's own PR before this Swift package is marked verified.

### Python utilities — compliance scan and evidence ledger

- `tools/compliance_scan.py`
- `tools/ledger_append.py`

These modules are exposed as Python modules through the repository's `pyproject.toml` (`package-dir = { "" = "tools" }` and `py-modules = ["compliance_scan", "ledger_append"]`). They are not organized as a conventional importable package directory. The release workflow builds distributions from this packaging metadata; publishing remains fail-closed behind the explicit PyPI enablement and Trusted Publisher configuration described above.

The compliance scanner is heuristic. Its score is not a compliance attestation, security certification, or proof of cryptographic correctness.

### Governance, audit, and reference material

- `docs/audits/` — imported audit artifact; not independently verified
- `docs/handbook/` — governance and SCAR handbook
- `docs/integrations/` — integration notes
- `docs/references/` — reference material
- `docs/licensing/` — provider compatibility and licensing references
- `LICENSES/` — versioned license and commercial agreement material
- `provenance/` — ownership and integrity records
- `scar/license-events/` — license event evidence contract

## Security and authority boundaries

- Human owner authorization is separate from provider execution. The owner's internal operational authorization for the owner's own systems does not create commercial rights in Covered Materials or authorize third-party deployment.
- Provider output is not authorization.
- A cryptographic signature authenticates a signed object under its verification model; it does not independently establish IP ownership or legal authority.
- Repository ownership, administrator permissions, commit access, and account control do not independently prove intellectual-property ownership.
- Third-party materials remain subject to their original licenses and notices.
- Missing, invalid, stale, or unverifiable authorization evidence must fail closed.
- The Sovereignty License does not amend OpenAI's terms or bind OpenAI as a non-party.
- OpenAI Output is not automatically Sovereignty-owned or royalty-bearing material.
- Distinguish ordinary application integration from a service that gives third parties direct access to OpenAI models.
- Do not claim zero retention, local-only provider processing, OpenAI approval, or universal compliance without service-specific evidence.

## Known implementation and validation gaps

The source-structure review is recorded in [`docs/KNOWN_GAPS.md`](docs/KNOWN_GAPS.md). Material gaps include:

1. `QResist.swift` implements a local digest-mismatch circuit breaker; it does not calculate BLAKE3, attest a device, or authenticate a provider.
2. `UniversalCloudSealer.swift` implements local AES-256-GCM sealing with Scrypt. Provider-specific operations fail closed because no cloud adapters are registered; no cloud upload is claimed.
3. `ScryptWrapper.swift` is CryptoSwift Scrypt, not Argon2id.
4. `SHA256Hasher.swift` computes SHA-256; BLAKE3 remains unimplemented. The deprecated `Blake3Hasher` alias computes SHA-256 only.
5. `ledger_append.py` uses SHA-256 rather than SHA3-512, uses an in-process threading lock rather than a cross-process file lock, and does not verify the existing chain before append.
6. ML-DSA, ML-KEM, and other post-quantum signing/key exchange are not established by this repository's current implementation.
7. `tools/compliance_scan.py` is a heuristic text scanner; its score does not prove cryptographic correctness, complete dependency provenance, policy compliance, or certification.
8. The imported audit artifact is preserved as received and is not treated as a verified audit result.
9. Ownership/chain of title remains UNVERIFIED, the third-party inventory is incomplete, and commercial authorization remains disabled.

The cited main CI run #9 is stale relative to the current main HEAD. The new Swift CI workflow is included in this branch; this repository's own PR run must complete before Swift tests are marked PASS. No production integration approval or legal certification is claimed.

## Change and release discipline

- Preserve published license versions as immutable artifacts.
- Put corrections to license terms or status language in a new version or explicit erratum; do not silently rewrite 2.2.2.
- Keep ownership, cryptographic integrity, signature validity, legal approval, commercial authorization, CI status, and production readiness as separate evidence states.
- Re-run applicable checks after implementation changes and record the actual run and commit.

