#!/usr/bin/env python3
"""
Ledger Field Ordering Enforcement (Implementation Plan §1)

- Accept caller event object
- Reject if reserved metadata keys are present (prevent overwrite)
- Append sequence, previous_hash, timestamp AFTER event body
- Hash-chain over canonical JSON of the full record
- No third-party dependencies
"""

from __future__ import annotations

import hashlib
import json
import os
import threading
from datetime import datetime, timezone
from pathlib import Path
from typing import Any

RESERVED_FIELDS = frozenset({"sequence", "previous_hash", "timestamp", "event_hash"})


def canonical_json(value: Any) -> str:
    """Deterministic JSON: sorted keys, no whitespace variance."""
    return json.dumps(value, sort_keys=True, separators=(",", ":"), ensure_ascii=False)


def sha256_hex(data: str | bytes) -> str:
    if isinstance(data, str):
        data = data.encode("utf-8")
    return hashlib.sha256(data).hexdigest()


class ReservedFieldError(ValueError):
    """Caller attempted to supply chain metadata reserved for the ledger."""


class EvidenceLedger:
    def __init__(self, path: str | Path) -> None:
        self.path = Path(path)
        self.path.parent.mkdir(parents=True, exist_ok=True)
        if not self.path.exists():
            self.path.write_text("", encoding="utf-8")
        self._lock = threading.Lock()

    def _read_all(self) -> list[dict[str, Any]]:
        raw = self.path.read_text(encoding="utf-8").strip()
        if not raw:
            return []
        return [json.loads(line) for line in raw.splitlines() if line.strip()]

    def append(self, event: dict[str, Any]) -> dict[str, Any]:
        """
        Append one evidence event.

        Ordering rule:
          1. Validate event is a dict and contains no reserved fields
          2. Compute next sequence and previous_hash from existing chain
          3. Build record = event fields + reserved metadata (metadata last in logical ownership)
          4. Canonical-hash the full record; store as event_hash
          5. fsync append to JSONL
        """
        if not isinstance(event, dict):
            raise TypeError("event must be a dict")

        collision = RESERVED_FIELDS.intersection(event.keys())
        if collision:
            raise ReservedFieldError(
                f"event must not include reserved fields: {sorted(collision)}"
            )

        with self._lock:
            all_events = self._read_all()
            sequence = len(all_events)
            previous_hash = all_events[-1]["event_hash"] if all_events else ("0" * 64)
            timestamp = datetime.now(timezone.utc).isoformat()

            # Body first (caller-controlled), metadata appended after — never overwritten by caller.
            record: dict[str, Any] = dict(event)
            record["sequence"] = sequence
            record["previous_hash"] = previous_hash
            record["timestamp"] = timestamp
            # event_hash covers entire record including reserved fields (minus itself)
            preimage = {k: v for k, v in record.items() if k != "event_hash"}
            record["event_hash"] = sha256_hex(canonical_json(preimage))

            line = canonical_json(record) + "\n"
            with self.path.open("a", encoding="utf-8") as f:
                f.write(line)
                f.flush()
                os.fsync(f.fileno())

            return record

    def verify_chain(self) -> dict[str, Any]:
        """Full linear verification. Failure → valid=False, stop index."""
        events = self._read_all()
        expected_prev = "0" * 64
        for i, rec in enumerate(events):
            for field in ("sequence", "previous_hash", "timestamp", "event_hash"):
                if field not in rec:
                    return {
                        "valid": False,
                        "failed_at": i,
                        "reason": f"missing reserved field {field}",
                    }
            if rec["sequence"] != i:
                return {
                    "valid": False,
                    "failed_at": i,
                    "reason": f"sequence {rec['sequence']} != index {i}",
                }
            if rec["previous_hash"] != expected_prev:
                return {
                    "valid": False,
                    "failed_at": i,
                    "reason": "previous_hash mismatch",
                }
            preimage = {k: v for k, v in rec.items() if k != "event_hash"}
            computed = sha256_hex(canonical_json(preimage))
            if computed != rec["event_hash"]:
                return {
                    "valid": False,
                    "failed_at": i,
                    "reason": "event_hash mismatch",
                }
            expected_prev = rec["event_hash"]
        return {"valid": True, "count": len(events)}


# --- strict validation tests (no third-party test runner required) ---

def _assert(cond: bool, msg: str) -> None:
    if not cond:
        raise AssertionError(msg)


def run_tests(tmp: Path) -> None:
    ledger_path = tmp / "evidence.log.jsonl"
    if ledger_path.exists():
        ledger_path.unlink()
    led = EvidenceLedger(ledger_path)

    # 1) normal append
    r0 = led.append({"action": "boot", "actor": "owner"})
    _assert(r0["sequence"] == 0, "first sequence must be 0")
    _assert(r0["previous_hash"] == "0" * 64, "genesis previous_hash")
    _assert("event_hash" in r0 and len(r0["event_hash"]) == 64, "event_hash present")

    r1 = led.append({"action": "validate_root", "root_id": "dod-interoperability-root-ca-2"})
    _assert(r1["sequence"] == 1, "second sequence")
    _assert(r1["previous_hash"] == r0["event_hash"], "chain link")

    # 2) reject reserved field overwrite attempts
    for bad_key in ("sequence", "previous_hash", "timestamp", "event_hash"):
        try:
            led.append({"action": "attack", bad_key: "forged"})
            raise AssertionError(f"should have rejected reserved field {bad_key}")
        except ReservedFieldError:
            pass

    # 3) chain verifies
    v = led.verify_chain()
    _assert(v["valid"] is True, f"chain should verify: {v}")
    _assert(v["count"] == 2, "two events")

    # 4) tamper detection
    lines = ledger_path.read_text(encoding="utf-8").splitlines()
    forged = json.loads(lines[1])
    forged["action"] = "TAMPERED"
    lines[1] = canonical_json(forged)
    ledger_path.write_text("\n".join(lines) + "\n", encoding="utf-8")
    v2 = led.verify_chain()
    _assert(v2["valid"] is False, "tamper must fail verification")
    _assert(v2["failed_at"] == 1, "failure at index 1")

    print("ALL TESTS PASSED")
    print("verify_ok_before_tamper: count=2")
    print("reserved_field_rejection: ok")
    print("tamper_detected: failed_at=1 reason=", v2["reason"])


if __name__ == "__main__":
    import tempfile

    with tempfile.TemporaryDirectory() as d:
        run_tests(Path(d))
