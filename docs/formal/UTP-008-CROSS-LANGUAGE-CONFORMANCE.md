# UTP-008 — Normalized Attestation Admission Conformance

**Status:** fresh CAL-VERIFY and general CI passed on current CAL head; 24-vector Python/Rust parity passed. CAL-CRT Lean proof job is still running.

## Objective

UTP-008 connects UTP-006's typed import boundary and UTP-007's adversarial cases to CAL's independent implementation through a shared, versioned decision catalogue.

The executable catalogue lives in CAL:

- Repository: `Mujshanan/CAL`
- PR: #47
- Branch: `feature/lsm-at32a-conformance-001`
- Current tested head: `849374f5dca237125f174eb1056621038f5c75d0`
- File: `cal-verify/vectors/utp007_attestation_golden.json`
- Schema: `cal-utp007-attestation-conformance/1`

Struvera keeps its formal contracts and consumes pinned CAL protocol/schema artifacts; it does not copy CAL verifier internals.

## Normalized input contract

The evaluator consumes normalized gate facts: parse state; protocol/schema/project/revision/dependency/claim matches; signer state; canonical payload validity; signature state; nonce state; and attestation verdict.

It returns a normalized decision and stable reason code:

`{ "decision": "ACCEPT|REJECT|ABSTAIN", "reason_code": "stable.code" }`

The catalogue contains 24 vectors: one positive control and 23 adversarial or precedence cases.

## Required precedence

1. Parser unavailability yields ABSTAIN; malformed or ambiguous serialization is rejected.
2. Protocol, schema, project, revision, dependency and claim-scope mismatches are rejected. Unknown required facts abstain.
3. Revoked/untrusted signers are rejected; unavailable trust state abstains.
4. Invalid canonical payload or signature is rejected; unavailable verification abstains.
5. Replayed nonce is rejected; unavailable nonce storage abstains.
6. Only a fully verified PASS attestation is ACCEPT.

The precedence is tested. For example, a known revision mismatch is not hidden by a later nonce-store outage.

## Runtime mapping and observed result

CAL contains separate Python and Rust reduced decision evaluators, a Python fixture test, and a differential runner.

**CAL-VERIFY-001 run #127 passed on current head `849374f...`.** Python verifier tests, Rust tests, Rust release build, existing frozen vectors, LSM/AT-32 vectors, and UTP-007 vectors passed. The log reports:

`PASS: 24 UTP-007 admission vectors agree across Python and Rust`

**General CI run #989 passed** on the same head: both Python 3.11 and 3.12 test/lint jobs passed, and the Tessera CAL sidecar compatibility job passed. This resolves the nine Ruff findings by reformatting both differential runner scripts.

**CAL-CRT-parity run #107:** Rust CRT and Python CRT jobs passed; the Lean CRT proof/build job was still running at the last check.

## Acceptance result

- [x] 24-vector Python/Rust parity on current head `849374f...`.
- [x] Python verifier tests, Rust tests and release build.
- [x] Existing frozen vectors and LSM/AT-32 vectors.
- [x] General CI tests and Ruff lint on Python 3.11 and 3.12.
- [x] Tessera CAL sidecar compatibility tests.
- [x] CAL-CRT Python and Rust jobs.
- [ ] CAL-CRT Lean proof/build job completion.
- [ ] Actual parser/canonicalization, cryptographic signature, trust/revocation and durable atomic nonce-store adapters independently tested.
- [ ] CAL schema and implementation commit pinned as the Struvera external contract.

## Formal boundary

UTP-008 establishes finite fixture conformance for a reduced normalized decision interface. It does not prove the correctness of the normalizer, parser, cryptographic implementation, nonce persistence, concurrency control, crash recovery, or engineering claim. It is not a cryptographic theorem and must not be described as production attestation verification.
