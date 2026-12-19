# Struvera certification kernel

Lean sources in this directory formalize the admission contracts:

- Contracts.lean: nested project, design, computation, and governance contracts.
- NoUnsupportedCertification.lean: UTP-002, unresolved or failed mandatory obligations block certification.
- RevisionBinding.lean: UTP-003, evidence cannot be reused against a different complete revision key; re-certification issues a new reference.
- Verdict.lean: UTP-004, conservative verdict composition with ABSTAIN over FAIL over PASS.
- Soundness.lean: UTP-005, explicit four-layer trusted-computing-base interface and conditional composition theorem.
- AttestationImport.lean: UTP-006, typed serialized-envelope, parser, verifier, revision/scope gates, and conditional evidence-to-proposition import.
- AdversarialAdmission.lean: UTP-007, sequential replay-ledger model, replay rejection, successful nonce recording, and invalid/unavailable gate distinctions.

UTP-008 is documented in `docs/formal/UTP-008-CROSS-LANGUAGE-CONFORMANCE.md`. It defines the normalized attestation decision interface and links it to CAL's shared Python/Rust fixture catalogue. It is a runtime conformance specification, not a Lean proof of cryptographic correctness.

## Scope boundary

These are formal policy and assurance-interface contracts. They do not prove the soundness of a structural solver, a design-code interpretation, a numerical enclosure, a cryptographic implementation, or the completeness of engineering requirements.

Digest fields are currently represented as strings to keep the mathematical identity interface transparent. Production integration must replace this representation with the canonical, validated digest type supplied by a pinned CAL/CRT protocol. Do not treat string equality as cryptographic verification.

An external CAL PASS is evidence data, not a Lean proof term. UTP-006 formalizes a conditional import boundary: parser and verifier contracts must establish faithful parsing, exact protocol/schema/revision matching, trusted signer, fresh nonce, canonical payload, valid signature, PASS verdict and claim scope. The adapter's soundness is part of the trusted computing base.

UTP-007 adds a sequential nonce-ledger reference model. It does not prove production atomicity, linearizability, persistence, or crash recovery.

UTP-008 tests a finite reduced decision interface over normalized gate facts. It does not prove that the normalizer, parser, cryptographic verifier, trust registry, or nonce store is correct.

## Build status

The repository currently has no Lean project manifest or pinned Mathlib toolchain on the specification branch. These files are proposed Lean sources and have not been compiled in this change. Pin the toolchain and Mathlib revision before treating them as build-verified.
