[![CI](https://github.com/AppelJr/openai-compliance-stack/actions/workflows/ci.yml/badge.svg)](https://github.com/AppelJr/openai-compliance-stack/actions/workflows/ci.yml)
# OpenAI Compliance Stack

Sovereignty-compatible integration and compliance workspace.

**Repository:** `AppelJr/openai-compliance-stack`  
**Current release status:** `NOT_APPROVED`  
**Production status:** `NOT_APPROVED`

This repository currently contains two distinct code/document groups. They are organized separately; their presence does not imply they are integrated or production-ready.

## Repository lanes

### Swift package — cloud sealing and enforcement
- Sources: `Sources/EveryCloudForEveryone/`
- Tests: `Tests/EveryCloudForEveryoneTests/`
- Manifest: `Package.swift`
- The package manifest targets macOS 13 and uses swift-crypto and CryptoSwift.

### Python utilities — compliance scan and evidence ledger
- `tools/compliance_scan.py`
- `tools/ledger_append.py`

These are standalone utilities. They are not yet integrated into the Swift package or a complete OpenAI provider adapter.

### Governance, audit, and reference material
- `docs/audits/` — imported audit artifact
- `docs/handbook/` — memory/SCAR governance handbook
- `docs/integrations/nids/` — NIDS/SIEM integration notes
- `docs/references/` — imported standards workbooks
- `docs/licensing/` — provider compatibility and compliance references
- `LICENSES/` — versioned license and commercial agreement templates
- `provenance/` — ownership and integrity status records
- `scar/license-events/` — license event evidence contract

## Security boundaries

- Human owner authority is separate from provider execution.
- Provider output is not authorization.
- Repository/account administration does not prove IP ownership.
- Third-party materials remain subject to their own licenses.
- Missing, invalid, stale, or unverifiable authorization evidence must fail closed.
- Production promotion requires explicit owner approval and evidence.

## Known validation status

The imported source files have been reorganized without rewriting their contents. No build or test run is claimed by this organization commit.

Known gaps are recorded in [docs/KNOWN_GAPS.md](docs/KNOWN_GAPS.md). In particular, the Swift test tree references `QResist` and `UniversalCloudSealer`, but corresponding implementation files are not present in the imported main-branch file set. The Swift package therefore requires a build/test pass before it can be considered validated.

## License and commercial authorization

The exact imported license text is preserved at:
- [LICENSE](LICENSE)
- [LICENSES/SOVEREIGNTY-LICENSE-2.2.2.md](LICENSES/SOVEREIGNTY-LICENSE-2.2.2.md)

Commercial rights remain disabled until a valid Schedule A or separate commercial agreement is completed and executed. Ownership authority and third-party redistribution scope remain unverified. See [LICENSES/README.md](LICENSES/README.md).

### OpenAI provider compatibility

- [OpenAI Provider Compatibility](docs/licensing/OPENAI-PROVIDER-COMPATIBILITY.md) records OpenAI ownership, model-development, intermediary-access, data-retention, Codex, GPT-sharing, and royalty boundaries.
- [Commercial Royalty Agreement Template](LICENSES/COMMERCIAL-ROYALTY-AGREEMENT-TEMPLATE.md) is a deal-specific negotiation template. It supplies no default rate and grants no rights until validly completed and executed.

These companion documents do not amend OpenAI terms, change the immutable Sovereignty License 2.2.2 text, establish ownership authority, or create commercial authorization.

## Change discipline

Organize and review on the `OpenAI/GPT` lane using a dedicated review branch. Do not treat organization, test presence, or a passing local test suite as production authorization. Merge and production release remain separate owner-controlled decisions.
