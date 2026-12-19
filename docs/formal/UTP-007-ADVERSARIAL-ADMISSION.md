# UTP-007 — Adversarial Attestation Verification and Replay-Safe Evidence Admission

**Status:** formal specification draft; not compiled or runtime-verified.

## Objective

Extend UTP-006 with explicit adversarial admission cases and a sequential reference model for nonce replay prevention. No malformed, stale, substituted, untrusted, out-of-scope, non-PASS, or replayed attestation may be admitted.

## Admission gates

An attestation is eligible for admission only when all of the following are established:

1. Serialized input is parsed unambiguously under the pinned parser/schema.
2. Protocol and schema versions match the pinned policy.
3. Project, revision, model/input digests, and dependency-closure identity match the expected revision.
4. Claim identifier is in the declared scope.
5. Signer is trusted and not revoked under the pinned trust policy.
6. Canonical payload validation succeeds.
7. Signature verification succeeds over the canonical signed payload.
8. Nonce reservation succeeds exactly once.
9. Verdict is PASS.
10. CAL/CRT evidence and producer versions are pinned to the accepted contract.

A known invalid condition is FAIL. Missing, unavailable, ambiguous, or unverifiable evidence is ABSTAIN. Neither outcome admits certification. UTP-004 remains the aggregation rule: ABSTAIN dominates FAIL, and FAIL dominates PASS.

## Adversarial fixture catalogue

The fixture file `fixtures/adversarial/utp007_attestation_vectors.json` defines one positive control and negative vectors. Each negative vector mutates one or more trust-boundary facts while keeping the expected outcome fail-closed.

| Vector family | Adversarial condition | Required result |
|---|---|---|
| Serialization | malformed, truncated, duplicate-key, or ambiguous encoding | REJECT / ABSTAIN |
| Protocol/schema | unknown or downgraded version | REJECT |
| Signer | unknown, revoked, or substituted signer | REJECT |
| Signature | invalid signature or payload/signature substitution | REJECT |
| Replay | repeated nonce, including duplicate submission | REJECT |
| Revision | cross-project or stale revision key | REJECT |
| Dependency | changed dependency closure under reused evidence | REJECT |
| Claim scope | unknown or out-of-scope claim ID | REJECT |
| Verdict | FAIL or ABSTAIN attestation | REJECT |
| Infrastructure | parser, trust registry, or verifier unavailable | ABSTAIN |

## Lean model

`formal/Certification/AdversarialAdmission.lean` defines a sequential nonce-ledger reference model. It proves that a nonce already in the ledger is rejected and that a successful reservation records the nonce. It also distinguishes invalid gates (FAIL) from unavailable gates (ABSTAIN).

These are policy/model properties, not production concurrency guarantees.

## Required implementation properties

- **Atomic reservation:** concurrent requests for the same nonce must yield at most one successful reservation.
- **Durability:** a successful reservation must survive process restart and crash recovery.
- **Scope:** nonce uniqueness must be defined over the correct signer/protocol/tenant or project domain; the exact namespace must be pinned in the protocol.
- **Canonicalization:** duplicate keys, alternate encodings, Unicode normalization ambiguities, and parser differentials must be rejected or normalized by a single pinned canonicalization rule before signature verification.
- **Signature binding:** signature verification must bind protocol, schema, project, revision, dependency closure, claim, verdict, signer, nonce, and payload digest.
- **Revocation:** trust decisions must use a pinned, auditable trust snapshot and fail closed when its freshness or integrity is unknown.
- **No cache bypass:** a changed dependency closure or revision must invalidate reuse, regardless of a matching claim ID.
- **No verdict upgrade:** external PASS labels cannot override a local FAIL/ABSTAIN or a missing required gate.

## Acceptance criteria

1. Python and Rust consume the exact same versioned fixture catalogue.
2. Both implementations reject every negative vector and accept only the valid positive control.
3. Differential tests compare normalized outcomes and stable reason codes, not merely process exit status.
4. Duplicate-nonce tests include sequential replay, concurrent races, process restart, and crash/recovery.
5. Signature tests include signer substitution, payload substitution, altered revision, altered dependency closure, and revoked signer.
6. Parser tests include malformed/truncated data, duplicate keys, unknown fields, unsupported versions, and canonicalization ambiguity.
7. CI records pinned toolchain, fixture digest, evaluator versions, and test results.
8. Independent review confirms the runtime behavior corresponds to this model.

## Explicit non-claims

- The Lean source has not been compiled.
- The sequential model does not prove atomicity, linearizability, persistence, or crash recovery.
- No production cryptographic verifier, trust registry, revocation service, parser, or nonce store is implemented by this specification.
- A passing fixture suite would establish tested behavior for the catalogue, not general cryptographic or engineering soundness.
