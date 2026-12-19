# UTP-009 — Trusted Normalization and Evidence Provenance Boundary

**Status:** formal assurance-interface draft; Lean source not compiled.

## Why UTP-009 follows UTP-008

UTP-008 establishes that Python and Rust agree when given the same normalized gate facts. That does not establish that those facts were truthfully derived from the serialized attestation. A compromised or defective normalizer could supply `signature_valid=true`, `signer_status=trusted`, `nonce_state=fresh`, or a matching revision without establishing those facts from the signed bytes and authoritative stores.

UTP-009 therefore places an explicit provenance boundary between raw serialized envelopes and UTP-008's normalized decision evaluator.

## Required evidence chain

`serialized envelope → faithful parse → canonical payload binding → signature binding → trust decision → nonce reservation → revision/policy admission → normalized decision`

Every stage must refer to the same source envelope and the same parsed attestation. No stage may be replaced by caller-supplied assertions.

## Formal interface

`formal/Certification/NormalizationBoundary.lean` introduces:

- `NormalizedAttestation`: a record carrying the original serialized envelope, parsed attestation, faithful-parse evidence, canonical-payload binding, signature binding, trust-decision provenance, nonce-reservation evidence, and the UTP-006 envelope-acceptance proposition.
- `NormalizationAdapter`: a function that returns a normalized record only with an exact source-binding contract.
- `normalized_output_has_provenance`: successful normalization implies that all declared provenance obligations are bound to the exact input envelope.
- `no_normalized_record_when_normalization_fails`: an adapter returning `none` cannot simultaneously return a normalized record.

The opaque predicates are assurance interfaces. The theorem is conditional on the adapter providing those proof obligations; it does not implement or verify the external components.

## Security requirements for the runtime adapter

1. Parse bytes with a pinned schema and reject duplicate keys, ambiguous encodings, unsupported versions, and unknown critical fields.
2. Canonicalize once; bind every signed field to the canonical payload digest.
3. Verify the signature over the canonical payload, not over a caller-provided digest or detached field set.
4. Derive signer identity and authorization from a pinned trust snapshot; account for revocation and trust-snapshot freshness.
5. Compare project, revision, model/input digests and dependency closure against the expected immutable revision.
6. Reserve nonce atomically and durably in the correct replay namespace before returning an admissible normalized record.
7. Preserve provenance identifiers and reason codes across Python/Rust adapters.
8. Fail closed on missing evidence, parser disagreement, stale trust state, nonce-store uncertainty, or any inability to bind a result to its source envelope.

## Acceptance tests still required

- Parser differential and canonicalization collision/duplicate-key tests.
- Signature substitution and signed-field mutation tests.
- Trust registry, authorization and revocation snapshot tests.
- Exact revision and dependency-closure binding tests.
- Concurrent duplicate nonce submission, restart, crash and recovery tests.
- Tampered normalized-record injection tests.
- Python/Rust adapter parity over raw serialized inputs, not only normalized facts.
- Independent security review and pinned protocol/schema/toolchain artifacts.

## Non-claims

UTP-009 does not prove that the external parser, cryptographic library, trust registry, clock, nonce database, or operating environment is correct. It makes their required contracts explicit. UTP-008's 24/24 parity remains a reduced normalized-decision result, not production attestation verification.
