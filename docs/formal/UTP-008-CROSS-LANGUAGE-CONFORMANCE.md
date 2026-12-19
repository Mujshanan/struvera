# UTP-008 — Normalized Attestation Admission Conformance

**Status:** executable conformance specification and CAL evaluator adapters committed; CI execution and Python/Rust parity pending.

## Objective

UTP-008 connects UTP-006's typed import boundary and UTP-007's adversarial cases to CAL's independent implementation through a shared, versioned decision catalogue.

The canonical executable catalogue lives in CAL:

- Repository: `Mujshanan/CAL`
- Branch: `feature/lsm-at32a-conformance-001`
- File: `cal-verify/vectors/utp007_attestation_golden.json`
- Schema: `cal-utp007-attestation-conformance/1`

Struvera keeps its own formal contracts and consumes pinned CAL protocol/schema artifacts; it does not copy CAL verifier internals.

## Normalized input contract

The current evaluator consumes normalized gate facts:

- parse state: valid / malformed / ambiguous / unavailable
- protocol, schema, project, revision and dependency-closure matches
- claim scope authorization
- signer status: trusted / untrusted / revoked / unavailable
- canonical payload validity
- signature verification state
- nonce state: fresh / replayed / unavailable
- attestation verdict

The evaluator returns exactly:

`{ "decision": "ACCEPT|REJECT|ABSTAIN", "reason_code": "stable.code" }`

The catalogue includes 24 vectors: one positive control and 23 adversarial or precedence cases.

## Required precedence

1. Parser unavailability yields ABSTAIN; malformed or ambiguous serialization is rejected.
2. Protocol, schema, project, revision, dependency and claim-scope mismatches are rejected. Unknown required facts abstain.
3. Revoked/untrusted signers are rejected; unavailable trust state abstains.
4. Invalid canonical payload or signature is rejected; unavailable verification abstains.
5. Replayed nonce is rejected; unavailable nonce storage abstains.
6. Only a fully verified PASS attestation is ACCEPT.

The precedence is part of the tested interface. For example, a known revision mismatch must not be hidden by a later nonce-store outage.

## Runtime mapping

CAL now has separate Python and Rust reduced decision evaluators and a differential runner for the UTP-007 catalogue. The CI workflow invokes the Python test, builds Rust, and runs the cross-language catalogue.

These evaluators do **not** parse arbitrary signed bytes, verify real cryptographic signatures, resolve a production trust registry, or atomically reserve durable nonces. They test the decision semantics of already-normalized facts. The adapter that produces those facts remains a security-critical boundary.

## Acceptance criteria

- All 24 vectors pass the Python evaluator.
- All 24 vectors pass the Rust evaluator.
- Python and Rust outputs exactly match expected decision and reason code.
- CI records the tested commit and completed workflow.
- A separate integration test validates the actual parser, canonicalization, signature, trust and nonce-store adapters.
- The CAL schema and implementation commit are pinned before Struvera consumes them as an external contract.

## Current verification state

- Files and CI invocation are committed in CAL PR #47.
- A prior CAL-VERIFY workflow failed during Python test collection because the workflow omitted the `cryptography` dependency required by an existing CRT test.
- The workflow install step has been amended to install `cryptography` alongside `pytest`.
- No workflow run for the amended head has yet been observed; therefore no passing test or Python/Rust parity claim is made.
- The separate CAL CI workflow also had lint failures; these are not equivalent to failure of the new UTP-007 evaluator and require their own diagnosis.

## Formal boundary

UTP-008 proves no cryptographic theorem. It establishes a finite conformance target for the reduced normalized decision interface. Even complete fixture parity does not prove the correctness of the normalizer, parser, cryptographic implementation, nonce persistence, concurrency control, or engineering claim.
