# Provenance and License Evidence Status

## Repository evidence

| Claim | Repository artifact | Status |
|---|---|---|
| License SHA3-512 digest | `provenance/license-integrity.json` | COMPUTED |
| Release commit signature | GitHub verification of commit `07d79e151fede6760c9a87f7f6d1e671889dec96` | VERIFIED by GitHub as OpenPGP commit signature |
| Ownership / chain of title | `provenance/ownership-manifest.json` | UNVERIFIED; `authority_verified: false`; no ownership assertions |
| Third-party materials inventory | `provenance/ownership-manifest.json` | INCOMPLETE; array empty |
| SCAR license event | `scar/license-events/` | NOT PRESENT; directory contains only README |
| SCAR signature / verifier receipt | `scar/license-events/` | NOT PRESENT |
| Commercial authorization | `provenance/license-integrity.json` | DISABLED |
| Schedule A | `LICENSES/COMMERCIAL-ROYALTY-SCHEDULE.md` | NOT EXECUTED |
| Independent legal opinion | Repository contents | NOT PROVIDED / UNVERIFIED |

## What the verified signature proves

The GitHub-verified OpenPGP signature authenticates the signed commit object and its referenced tree. The SHA3-512 digest identifies the exact license artifact bytes recorded in the manifest. Neither the signature nor the digest independently proves intellectual-property ownership, chain of title, licensor authority, legal effectiveness, or commercial authorization.

## SCAR evidence boundary

The repository's `scar/license-events/README.md` defines the required event structure and explicitly states that no event record is fabricated by the placeholder. There is no `scar-event.json`, detached signature, signer trust bundle, or independent verification receipt in the repository. Therefore this repository does not support a claim that the license package is SCAR-signed or SCAR-verified.

A separately held owner-side event or signature must be supplied as an actual artifact and independently verified before a repository-level SCAR status can change.

## Owner-declared operational scope

An owner declaration of internal operation is separate from repository evidence of ownership and separate from commercial rights. This repository does not contain a signed owner authorization artifact establishing an internal operational scope. Commercial distribution, sublicensing, and third-party deployment remain unauthorized unless the required authority and executed Schedule A are established.
