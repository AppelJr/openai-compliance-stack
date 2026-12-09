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
│       ├── Argon2Wrapper.swift
│       ├── Blake3Hasher.swift
│       ├── CloudProvider.swift
│       ├── ContractEnforcer.swift
│       ├── EncryptionMode.swift
│       ├── KeyManager.swift
│       └── LockdownMode.swift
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
│   │   └── Compliance_Audit.md
│   ├── handbook/
│   │   └── Compliance_Handbook.md
│   ├── integrations/
│   │   ├── SOVEREIGNTY-PQC-AND-DASHBOARD.md
│   │   └── nids/
│   │       └── compliance-readme.md
│   ├── licensing/
│   │   └── OPENAI-PROVIDER-COMPATIBILITY.md
│   ├── references/
│   │   ├── anssi-rec-secu-ssh.xlsx
│   │   └── nist-ssdf-1.1.xlsx
│   └── KNOWN_GAPS.md
├── provenance/
│   ├── ownership-manifest.json
│   └── license-integrity.json
├── scar/
│   └── license-events/
│       └── README.md
├── Package.swift
└── .gitignore
```

## Organization rules

- Swift source and test files are placed at the exact paths declared by `Package.swift`.
- Python scripts remain separate under `tools/`; they are not represented as Swift package targets.
- Imported audit, handbook, NIDS, and spreadsheet materials are preserved in documentation/reference lanes.
- The original license text is moved byte-for-byte; the root `LICENSE` and versioned copy share the same Git blob.
- Provenance records explicitly retain unverified/unfinished states rather than manufacturing ownership or cryptographic evidence.
- Provider-specific compatibility analysis is kept separate from the immutable Sovereignty License.
- Wider-stack PQC and dashboard integrations are referenced with exact repository paths and evidence states; their presence is not misrepresented as vendored code in this repository.
- Deal-specific commercial terms belong in a completed, signed agreement and Schedule A; repository templates do not create commercial rights.
