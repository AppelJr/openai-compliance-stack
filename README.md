OpenAI Compliance Stack

Sovereignty-compatible OpenAI integration boundary.

A production-oriented compliance and authorization layer for OpenAI API and Codex integrations. It separates identity, compliance eligibility, authorization, provider execution, and cryptographically verifiable evidence.

Development path: Playground → Verified → Owner-Approved → Production.

Repository: AppelJr/openai-compliance-stack
Version: 0.1.0
Production status: NOT_APPROVED

Mission

Build and validate the real integration in the Playground, using production-shaped contracts and security controls from the beginning. Advance to production when the required evidence and owner approvals are present.

The Playground is a proving ground, not a permanent deployment destination.

Architecture

             HUMAN OWNER
                  |
                  v
          DEVICE TRUST ANCHORS
                  |
                  v
           SIGNED IDENTITY
             SESSION PROOF
                  |
                  v
         SIGNED COMPLIANCE RULES
                  |
                  v
         COMPLIANCE EVALUATION
                  |
                  v
        INDEPENDENT AUTHORIZATION
          CAPABILITIES + APPROVALS
                  |
                  v
          DURABLE SCAR EVIDENCE
         HASH CHAIN + SIGNATURES
                  |
                  v
          PROVIDER EXECUTION
             /          \
            v            v
       OPENAI API      CODEX CLI
            \            /
             v          v
          VERIFIED OUTCOME
                  |
                  v
          PRODUCTION GATE
                  |
                  v
             PRODUCTION

Core security invariants

* Human owner authority remains independent of provider execution.
* A provider is not an identity authority or policy authority.
* Compliance eligibility does not grant authorization.
* Authorization does not prove provider execution succeeded.
* Provider output is not proof of internal provider behavior.
* Missing, invalid, stale, or unverifiable evidence fails closed.
* No silent fallback, implicit permission escalation, or fabricated approvals.
* Sensitive prompts, outputs, tokens, and private keys are excluded from SCAR metadata by default.
* Production promotion requires explicit owner authorization.

Implemented capabilities

Identity and trust

* Ed25519-signed session proofs.
* Externally pinned public-key trust anchors.
* Exact session and actor identity claims.
* No automatic trust-anchor or identity generation.

Compliance

* Signed rule-pack verification.
* Digest and signature validation.
* Jurisdiction-bound rule-pack metadata.
* Explicit PASS, FAIL, and N/A evaluation.
* All-N/A evaluation produces PACK_GAP, not compliance.

Authorization

* Independent authorization gate.
* Capability and policy allowlists.
* Signed approval requirements.
* Two distinct approvers for protected operations by default.
* Request-digest-bound approvals.
* Replay prevention through one-time approval identifiers.
* Authorization fails closed when durable evidence cannot be written.

SCAR audit evidence

* Append-only JSONL ledger.
* File locking and restrictive file handling.
* Hash chaining and Ed25519 event signatures.
* Sequence validation and restart verification.
* Durable writes using fsync.
* Verification against externally supplied trust anchors.

Provider integrations

OpenAI Responses API

* Official Python SDK integration.
* store=False request configuration.
* Exact model allowlist matching.
* No prompt or output text written to SCAR metadata.

Codex CLI

* Separate provider adapter.
* shell=False subprocess execution.
* Read-only sandbox and on-request approval flags in the current adapter.
* Bounded output and controlled prompt delivery.

The Codex sandbox setting is an execution safety control, not the project’s deployment destination. Playground validation and production readiness remain separate release stages.

Development and release lifecycle

Stage	Requirement
Playground	Build and exercise real integration paths
Verification	Run tests, validate contracts, verify signatures and evidence
Owner approval	Confirm trust anchors, policy, capabilities, and release authorization
Production	Deploy only after acceptance requirements pass

A passing test suite does not independently authorize production deployment.

Quick start

Requirements: Python 3.11+ and POSIX-compatible flock and fsync behavior.

python -m venv .venv
. .venv/bin/activate
python -m pip install -e '.[test]'
python -m pytest -q

Optional OpenAI SDK integration:

python -m pip install -e '.[openai]'

The OpenAI adapter resolves OPENAI_API_KEY from the process environment. Never commit API keys, private keys, OAuth tokens, session proofs, or approval signatures.

Production acceptance

Production remains blocked until the owner provisions and verifies:

1. Session-proof trust anchors.
2. SCAR signing and verification keys.
3. Authorization-policy signer keys.
4. Rule-pack signer keys.
5. Approval signer keys.
6. A valid owner-signed production rule pack.
7. Production authorization policy.
8. Key rotation and revocation procedures.
9. Required integration and operational tests.
10. A signed production acceptance decision.

See docs/PRODUCTION_ACCEPTANCE.md.

Current validation boundaries

The local implementation includes automated tests for authorization, identity, rule-pack validation, SCAR integrity, approval replay, offline fallback, and provider adapter behavior.

The following are not established by local tests:

* A successful live OpenAI API request.
* Execution against a real Codex CLI binary.
* Production trust-anchor provisioning.
* Production key management and revocation.
* Live provider retention or internal security guarantees.
* Post-quantum cryptographic protection.

The current signature implementation uses Ed25519. PQC integration is a separate migration and must not be represented as implemented.

See evidence/LOCAL_VALIDATION.md for the recorded local validation results.

CI

The included GitHub Actions workflow is manually triggered (workflow_dispatch). It does not automatically promote code to production.

CI success is test evidence, not production authorization.

Repository structure

openai-compliance-stack/
├── openai_compliance/
│   ├── authorization/
│   ├── compliance/
│   ├── evidence/
│   ├── identity/
│   └── providers/
├── contracts/
├── rules/
├── audit/
├── docs/
├── evidence/
├── tests/
├── .github/workflows/
├── SECURITY.md
├── CONTRIBUTING.md
├── CHANGELOG.md
└── pyproject.toml

Governance

The owner controls identity trust, policy, approval authority, and production release.

Provider adapters execute approved requests. They do not grant themselves permissions or alter canonical policy.

Playground → Verified → Owner-Approved → Production.

No automatic production promotion.

License

The repository references SOVEREIGNTY-LICENSE-2.2.2. The authoritative license text must be supplied before distribution. See LICENSES/README.md.
