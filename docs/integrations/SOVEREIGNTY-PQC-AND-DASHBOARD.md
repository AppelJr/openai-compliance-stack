# Sovereignty PQC and dashboard integration map

**Evidence snapshot:** 2026-12-09  
**Purpose:** Correct repository-scope claims without confusing source presence, adapter integration, runtime availability, test execution, and production approval.

## Executive status

The wider Sovereignty stack contains ML-DSA and ML-KEM components. They are not vendored into this compliance repository's current Swift/Python source tree. That repository boundary must not be described as absence from the wider Sovereignty stack.

| Capability | Source evidence | What the evidence establishes | What it does not establish |
|---|---|---|---|
| ML-DSA-87 signing | `AppelJr/Sovereignty-AI-Studio_v1.0.1`, branch `Collaboration`, commit `5bde5d507f24fd256e77e04ba74901ff75391ac9`, [`sovereign/pqc_signatures.py`](https://github.com/AppelJr/Sovereignty-AI-Studio_v1.0.1/blob/5bde5d507f24fd256e77e04ba74901ff75391ac9/sovereign/pqc_signatures.py) | A real signer adapter that calls the local `liboqs-python` provider. Missing provider raises `PQCUnavailableError`; no HMAC or simulated fallback is used. | That liboqs is installed or operational on a particular device; that the adapter has passed runtime KAT/interoperability tests; persistent key custody (the signer caches its keypair in memory). |
| ML-DSA-87 verification | `AppelJr/gateone`, main commit `c5281c3a51e1350c417d53a668361e6ca1ac312b`, [`src/gateone/verifier/pqc.py`](https://github.com/AppelJr/gateone/blob/c5281c3a51e1350c417d53a668361e6ca1ac312b/src/gateone/verifier/pqc.py) | A local liboqs-backed verification adapter with explicit unavailable, invalid-input, verification-error, and verified outcomes. | A production verification result without a local liboqs provider and an executed verification test. |
| ML-KEM-768 adapter | Same GateOne commit, [`src/gateone/enclave/kem.py`](https://github.com/AppelJr/gateone/blob/c5281c3a51e1350c417d53a668361e6ca1ac312b/src/gateone/enclave/kem.py) and [`src/gateone/enclave/native/mlkem_ffi.c`](https://github.com/AppelJr/gateone/blob/c5281c3a51e1350c417d53a668361e6ca1ac312b/src/gateone/enclave/native/mlkem_ffi.c) | A Python boundary and C ABI shim for keypair, encapsulation, and decapsulation, with strict byte-length checks and explicit native-library loading. | A compiled or linked native library, target-device operation, KAT/interoperability pass, or production enablement. |
| ML-KEM native source | [`AppelJr/mlkem-native`](https://github.com/AppelJr/mlkem-native/tree/898f07f8b746e00d9dc03a113dc93f39fa74b9e5), main commit `898f07f8b746e00d9dc03a113dc93f39fa74b9e5` | The pinned upstream native ML-KEM source tree exists in the connected repository inventory. | That GateOne has materialized, built, linked, or verified that source in its runtime. |

## ML-KEM integration gate

GateOne's [`docs/security/MLKEM-768-INTEGRATION-STATUS.md`](https://github.com/AppelJr/gateone/blob/c5281c3a51e1350c417d53a668361e6ca1ac312b/docs/security/MLKEM-768-INTEGRATION-STATUS.md) explicitly records:

- adapter and C ABI integration scaffold committed;
- native dependency materialization and build/link still outstanding;
- adapter tests authored, execution NOT RUN;
- C compilation/link, ACVP/Wycheproof, KAT, round-trip, malformed-input, target-device, and independent review NOT RUN;
- production enablement DENY / NOT ENABLED.

The status must remain **IMPLEMENTATION SCAFFOLD COMMITTED — NATIVE BUILD AND CRYPTOGRAPHIC TESTS NOT RUN** until the listed checks produce evidence. The existence of source files is not a test result.

## Dashboard reality and safe wiring boundary

### Canonical KODER / DevAssist surface

The Studio repository's [`Frontend dashboard /DevAssist420SGHv119.html`](https://github.com/AppelJr/Sovereignty-AI-Studio_v1.0.1/tree/5bde5d507f24fd256e77e04ba74901ff75391ac9) is an interactive browser surface. Its source issues actual HTTP requests to the local Node bridge on port `9899`:

- `GET /api/bridge/status`
- `GET /api/agents/status`
- `POST /api/chat`

It renders the returned bridge/agent state and submits chat requests. This is evidence of an interactive bridge-backed dashboard path in source; it is not evidence that a particular device's bridge is currently running. The page does not currently expose verified ML-DSA signing or ML-KEM encapsulation controls.

### Do not present these prototypes as cryptographic controls

- [`apps/dashboards/mldsa_wasm.js`](https://github.com/AppelJr/Sovereignty-AI-Studio_v1.0.1/blob/5bde5d507f24fd256e77e04ba74901ff75391ac9/apps/dashboards/mldsa_wasm.js) is explicitly an integration placeholder. Its `sign()` function computes SHA-256 when WebCrypto is available, otherwise a simple accumulator. It does **not** implement ML-DSA.
- [`apps/dashboards/il6_control_dashboard.html`](https://github.com/AppelJr/Sovereignty-AI-Studio_v1.0.1/blob/5bde5d507f24fd256e77e04ba74901ff75391ac9/apps/dashboards/il6_control_dashboard.html) imports that placeholder as its ML-DSA module. Its audit chain is held in page memory, and its mTLS visualizer displays a timed sequence; neither is durable SCAR evidence nor a real TLS handshake.
- [`frontend/q-resist-dashboard.html`](https://github.com/AppelJr/Sovereignty-AI-Studio_v1.0.1/blob/5bde5d507f24fd256e77e04ba74901ff75391ac9/frontend/q-resist-dashboard.html) contains the literal placeholder `[PASTED Q-RESIST DASHBOARD HTML HERE]`; it is not a usable dashboard implementation.
- The Studio dashboard-server tests describe `/ws/ui` as a read-only UI channel and assert that an `execute` message is rejected with `READ_ONLY_UI_CHANNEL`. Do not route privileged crypto operations through that read-only socket.

Accordingly, this compliance repository must not copy or relabel those prototypes as a production PQC dashboard. A real dashboard action must call an authenticated local service endpoint, pass GateOne policy/capability authorization, invoke the actual local provider, persist the required SCAR evidence, and render the returned operation result or explicit failure. If any stage is unavailable, the UI must show `UNAVAILABLE`, `DENY`, or `NOT_RUN`—never a simulated success.

## Local-first is not local-only

The Sovereignty AI Studio runtime contract defines `LOCAL`, `HYBRID`, and `ONLINE` modes. `LOCAL` is the default; networked modes require explicit deployment-owner authorization. The architecture is therefore **local-first**, with controlled hybrid/online paths.

That architecture statement is separate from provider-side processing. When an OpenAI API or other remote provider is invoked, the request is processed by that provider under its applicable terms and data-handling controls. Do not claim that provider processing itself is local-only or zero-retention without service-specific evidence.

## Compliance-repository scope

This repository remains the provider-compliance, licensing, and provenance workspace. Its current Swift/Python tree does not vendor the above PQC implementations or a runtime dashboard server. The accurate description is:

- **Wider Sovereignty stack:** ML-DSA and ML-KEM source/adapters are present in the referenced repositories.
- **This compliance repository:** external integration references are documented; those cryptographic adapters are not vendored here.
- **Runtime status:** provider installation, native build/link, target execution, interoperability, and production approval remain separate evidence gates.
- **Dashboard status:** the canonical KODER page has bridge-backed status/chat controls; production PQC operation controls are not established by the inspected dashboard files.

No tests were run as part of this documentation update. This document is an evidence map, not a cryptographic certification or runtime attestation.
