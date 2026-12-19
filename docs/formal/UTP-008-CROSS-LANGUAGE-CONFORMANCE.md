# UTP-008 — Normalized Attestation Admission Conformance

**Status:** 24-vector Python/Rust differential conformance passed in CAL CI run #126; style-only runner corrections are committed and a fresh CI run is pending.

## Objective

UTP-008 connects UTP-006's typed import boundary and UTP-007's adversarial cases to CAL's independent implementation through a shared, versioned decision catalogue.

The executable catalogue lives in CAL:

- Repository: `Mujshanan/CAL`
- PR: #47
- Branch: `feature/lsm-at32a-conformance-001`
- Run #126 tested head: `381346cc41c107a0c55c574ce732d5fea5c00ef1`
- Current head after runner style corrections: `849374f5dca237125f174eb1056621038f5c75d0`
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

**CAL-VERIFY-001 run #126 passed** on head `381346cc41c107a0c55c574ce732d5fea5c00ef1`. Python tests, Rust tests, Rust release build, existing frozen vectors, LSM/AT-32 vectors, and the UTP-007 catalogue all passed. The log reports:

`PASS: 24 UTP-007 admission vectors agree across Python and Rust`

The subsequent general CI run #986 passed its test stages but failed Ruff on nine formatting/import findings in the two differential runner scripts. Those scripts have now been reformatted. Fresh runs #127 (CAL-VERIFY), #989 (general CI), and #107 (CAL-CRT-parity) are queued on current head `849374f5dca237125f174eb1056621038f5c75d0`; their results are pending.

## Acceptance result

- [x] 24-vector Python/Rust parity on tested head `381346c...`.
- [x] Python tests, Rust tests and release build on run #126.
- [x] Exact decision and reason-code agreement.
- [ ] Fresh CI after runner style corrections.
- [ ] Actual parser/canonicalization, cryptographic signature, trust/revocation and durable atomic nonce-store adapters independently tested.
- [ ] CAL schema and implementation commit pinned as the Struvera external contract.

## Formal boundary

UTP-008 establishes finite fixture conformance for a reduced normalized decision interface. It does not prove the correctness of the normalizer, parser, cryptographic implementation, nonce persistence, concurrency control, crash recovery, or engineering claim. It is not a cryptographic theorem and must not be described as production attestation verification.
