# Repository Map

```text
.
├── LICENSE
├── LICENSES/
│   ├── SOVEREIGNTY-LICENSE-2.2.2.md
│   ├── README.md
│   ├── VERSION-HISTORY.md
│   ├── COMMERCIAL-ROYALTY-SCHEDULE.md
│   ├── COMMERCIAL-ROYALTY-AGREEMENT-TEMPLATE.md
│   └── THIRD-PARTY-NOTICES.md
├── Sources/
│   └── EveryCloudForEveryone/
│       ├── CloudProvider.swift
│       ├── ContractEnforcer.swift
│       ├── EncryptionMode.swift
│       ├── KeyManager.swift
│       ├── LockdownMode.swift
│       ├── QResist.swift
│       ├── SHA256Hasher.swift
│       ├── ScryptWrapper.swift
│       └── UniversalCloudSealer.swift
├── Tests/
│   └── EveryCloudForEveryoneTests/
│       ├── ContractEnforcerTests.swift
│       ├── KeyManagerTests.swift
│       ├── QResistTests.swift
│       └── UniversalSealerTests.swift
├── tools/
│   ├── compliance_scan.py
│   └── ledger_append.py
├── docs/
│   ├── audits/
│   ├── handbook/
│   ├── integrations/
│   ├── licensing/
│   ├── references/
│   ├── KNOWN_GAPS.md
│   └── REPOSITORY_MAP.md
├── provenance/
│   ├── ownership-manifest.json
│   └── license-integrity.json
├── scar/
│   └── license-events/
│       └── README.md
├── Package.swift
└── .github/
    └── workflows/
        └── swift.yml
```

## Implementation and evidence rules

- Swift source and test files are placed at the exact paths declared by `Package.swift`.
- The Swift package's provider boundary fails closed until real provider adapters exist.
- The local sealer is AES-256-GCM with Scrypt; it is not Argon2id or a cloud upload.
- SHA-256 is named SHA-256; no SHA-256 implementation is described as BLAKE3.
- Python scripts remain separate under `tools/`.
- Provenance records preserve UNVERIFIED states rather than manufacturing ownership, SCAR signatures, or commercial authorization.
- The license commit signature, artifact digest, ownership authority, legal approval, commercial authorization, CI status, and production readiness remain separate evidence states.
