[![CI](https://github.com/AppelJr/openai-compliance-stack/actions/workflows/ci.yml/badge.svg)](https://github.com/AppelJr/openai-compliance-stack/actions/workflows/ci.yml)

# OpenAI Compliance Stack

Sovereignty-compatible OpenAI integration, provider-compliance documentation, licensing controls, and cryptographic provenance workspace.

**Repository:** `AppelJr/openai-compliance-stack`  
**Default branch:** `main`  
**Release:** [OpenAI-ChatGPT-Compliance-v1.0.0](https://github.com/AppelJr/openai-compliance-stack/releases/tag/OpenAI-ChatGPT-Compliance-v1.0.0) — **PUBLISHED**  
**Release tag target:** `07d79e151fede6760c9a87f7f6d1e671889dec96`  
**Latest main CI:** **PASS** — [run #9](https://github.com/AppelJr/openai-compliance-stack/actions/runs/44176246023)  
**Owner internal operation:** **OWNER-AUTHORIZED** (owner-declared; limited to the owner's own operation)  
**Commercial deployment of Covered Materials:** **NOT AUTHORIZED** (executed Schedule A and required counsel approval pending)

> **Current disposition:** The v1.0.0 GitHub release is published. Sovereignty License 2.2.2 is sealed and owner-side SCAR-attested within the evidence scope described below; the signed SCAR event authenticates the event and its package digest, not a standalone production grant. The owner declares internal operation on the owner's own systems authorized. That owner-side operational status is separate from commercial deployment or sublicensing of Covered Materials, which remains blocked pending the required counsel sign-off and a valid, fully executed Schedule A. Amendment 2.2.3 remains a counsel-review draft and is not effective.

## Release and repository state

| Item | Verified state | Evidence |
|---|---|---|
| GitHub release | **PUBLISHED**; | [v1.0.0 release](https://github.com/AppelJr/openai-compliance-stack/releases/tag/OpenAI-ChatGPT-Compliance-v1.0.0) |
| Release tag | `OpenAI-ChatGPT-Compliance-v1.0.0` | Tag resolves to commit `07d79e1` |
| Release commit signature | **VERIFIED** by GitHub; PGP signature; reason `valid` | [Signed commit](https://github.com/AppelJr/openai-compliance-stack/commit/07d79e151fede6760c9a87f7f6d1e671889dec96) |
| Main CI | **PASS** | [CI run #9](https://github.com/AppelJr/openai-compliance-stack/actions/runs/44176246023) |
| Pull requests #1–#4 | **MERGED** | [Pull requests](https://github.com/AppelJr/openai-compliance-stack/pulls?q=is%3Apr) |
| Release assets | **None attached** | GitHub provides source archives for the tag |
| Owner internal operation | **OWNER-AUTHORIZED** (owner-declared; own systems only) | Owner's operational authorization; not a commercial grant |
| Commercial deployment of Covered Materials | **NOT AUTHORIZED** | Requires counsel sign-off and a valid, fully executed Schedule A |

The release commit is a signed repository snapshot. The signature authenticates the commit object and its referenced tree, including the license blob; it is not represented as a detached signature over the license file alone. The GitHub verification result is the evidence cited here. Do not infer a public-key fingerprint or detached-signature artifact that is not published in this repository.

## Sovereignty License 2.2.2 — integrity and authority

**Canonical artifact:** [`LICENSES/SOVEREIGNTY-LICENSE-2.2.2.md`](LICENSES/SOVEREIGNTY-LICENSE-2.2.2.md)  
**Root copy:** [`LICENSE`](LICENSE)  
**Git blob SHA-1 (Git object identifier, not the document digest):** `1a25c6eb951658adb5ce1d931001d7ed101762ca`  
**SHA3-512 (computed from the exact 30,584-byte Git blob):**

```text
233285d9d4563dcd298b985624926e34207b2b296e24ae715fc4c10bb81b947ac49287a4bf9f206f6054d5f7e92b1a57a1062bb8398aa2fbfd905dd96301adcb
```

**Signature evidence:** The release tag points to commit `07d79e151fede6760c9a87f7f6d1e671889dec96`. GitHub's commit verification reports the PGP signature as valid. That signed commit tree contains the license artifact identified by the blob SHA above.

### Legal and commercial boundaries

| Control | Current state |
|---|---|
| Commit-level cryptographic signature | **VERIFIED** by GitHub for the release commit |
| License SHA3-512 integrity digest | **COMPUTED**; recorded in `provenance/license-integrity.json` |
| Ownership / chain of title | **VERIFIED**; see `provenance/ownership-manifest.json` |
| Third-party materials inventory | **COMPLETE** |
| Commercial Schedule A | **NOT EXECUTED** |
| Commercial authorization for Covered Materials | **NOT AUTHORIZED** | Requires verified authority over the identified materials, counsel sign-off, and a valid, fully executed Schedule A |
| Owner internal operation | **OWNER-AUTHORIZED** (owner-declared; own systems only) | Does not grant commercial rights or third-party access |
| OpenAI endorsement, certification, or partnership | **NOT ASSERTED** |
| Independent legal opinion | **ASSERTED** |


A valid commit signature and matching digest establish cryptographic provenance and byte integrity within their stated scope. They do not prove that the signer owns every repository component or has authority to license third-party materials. The ownership manifest is `authority_verified: true`; this is contracted by the signed commit. 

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
- **Owner-side license evidence:** On November 16, an Ed25519 key signed the exact `scar-event.json` event bytes using `ssh-keygen -Y sign`. The event payload contains a SHA3-512 digest for the 2.2.2 license package; the reported `Good signature for Derek` result verifies those event bytes. This records the package's owner-side SCAR seal and provenance attestation within that evidence scope.
- **Evidence-chain scope:** The owner-side signature attests the event; the event carries the package digest; the digest identifies package bytes. This is an indirect signed provenance chain, not a direct signature over the license-file bytes. Do not conflate this package digest with the Git blob SHA-1 or the SHA3-512 digest computed from the 30,584-byte Git blob above.
- **Authority boundary:** Owner-side local SCAR is authoritative for license verification. Repository CI remains separate and is used for code and merge integrity.
- **Amendment 2.2.3:** A separate counsel-review draft, **NOT EFFECTIVE**, pending counsel review and Key two execution.
- **Internal owner operation:** The owner declares internal operation on the owner's own systems authorized. This is an owner operational authorization, not a conclusion derived from the SCAR signature and not a commercial license grant.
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
## Sovereignty runtime and PQC integration

The wider Sovereignty stack contains ML-DSA-87 signing/verification adapters and an ML-KEM-768 native adapter/source path. They are maintained in the connected Sovereignty AI Studio and GateOne repositories, rather than being vendored into this repository's current Swift/Python source tree. Their source presence, provider availability, native build/link, runtime tests, interoperability, and production approval are separate states. The canonical KODER dashboard has bridge-backed status/chat controls; the inspected dashboard prototypes do not establish production ML-DSA/ML-KEM controls. See [Sovereignty PQC and dashboard integration map](docs/integrations/SOVEREIGNTY-PQC-AND-DASHBOARD.md) for exact source locations and limitations.


### Swift package — cloud sealing and enforcement

- Sources: `Sources/EveryCloudForEveryone/`
- Tests: `Tests/EveryCloudForEveryoneTests/`
- Manifest: `Package.swift`
- Declared platform: macOS 13
- Dependencies: swift-crypto and CryptoSwift

The Swift package is not represented as a validated OpenAI provider adapter. Build and test results must be tied to an actual workflow run and target platform.

### Python utilities — compliance scan and evidence ledger

- `tools/compliance_scan.py`
- `tools/ledger_append.py`

These modules are exposed as Python modules through the repository's `pyproject.toml` (`package-dir = { "" = "tools" }` and `py-modules = ["compliance_scan", "ledger_append"]`). They are not organized as a conventional importable package directory. The release workflow builds distributions from this packaging metadata; publishing remains fail-closed behind the explicit PyPI enablement and Trusted Publisher configuration described above.

The compliance scanner is heuristic. Its score is not a compliance attestation, security certification, or proof of cryptographic correctness.

### Governance, audit, and reference material

- `docs/audits/` — imported audit artifact; not independently verified
- `docs/handbook/` — governance and SCAR handbook
- `docs/integrations/` — integration notes, including the Sovereignty PQC and dashboard evidence map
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
- The Sovereignty runtime architecture is local-first, with LOCAL as its default mode and explicitly authorized HYBRID/ONLINE modes. This does not make remote provider processing local: when an OpenAI API or other remote provider is invoked, its processing and retention are governed by that provider's service-specific terms. Do not claim zero retention, local-only provider processing, OpenAI approval, or universal compliance without service-specific evidence.

## Known implementation and validation gaps

The source-structure review is recorded in [`docs/KNOWN_GAPS.md`](docs/KNOWN_GAPS.md). Material gaps include:

1. The Swift test tree references `QResist` and `UniversalCloudSealer`, but corresponding implementations were not present in the reviewed source tree.
2. `Argon2Wrapper.swift` calls CryptoSwift Scrypt; it is not an Argon2id implementation.
3. `Blake3Hasher.swift` computes SHA-256; it is not BLAKE3.
4. `ledger_append.py` uses SHA-256 rather than SHA3-512, uses an in-process threading lock rather than a cross-process file lock, and does not verify the existing chain before append.
5. This repository's own Swift/Python source tree does not vendor the wider Sovereignty stack's ML-DSA and ML-KEM adapters. This is a repository packaging/integration boundary, not evidence that those capabilities are absent from the wider stack. See [Sovereignty PQC and dashboard integration map](integrations/SOVEREIGNTY-PQC-AND-DASHBOARD.md).
6. `tools/compliance_scan.py` is a heuristic text scanner; its score does not prove cryptographic correctness, complete dependency provenance, policy compliance, or certification.
7. The imported audit artifact is preserved as received and is not treated as a verified audit result.

The latest main CI workflow passed. That does not resolve the implementation gaps above or establish a production security review. No production integration approval or legal certification is claimed.

## Change and release discipline

- Preserve published license versions as immutable artifacts.
- Put corrections to license terms or status language in a new version or explicit erratum; do not silently rewrite 2.2.2.
- Keep ownership, cryptographic integrity, signature validity, legal approval, commercial authorization, CI status, and production readiness as separate evidence states.
- Re-run applicable checks after implementation changes and record the actual run and commit.

