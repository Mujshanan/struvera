# Struvera certification kernel

Lean sources in this directory formalize the admission contracts:

- `Contracts.lean`: nested project, design, computation, and governance contracts.
- `NoUnsupportedCertification.lean`: UTP-002, unresolved or failed mandatory obligations block certification.
- `RevisionBinding.lean`: UTP-003, evidence cannot be reused against a different complete revision key; re-certification issues a new reference.
- `Verdict.lean`: UTP-004, conservative verdict composition with ABSTAIN over FAIL over PASS.

## Scope boundary

These are formal policy and identity contracts. They do not prove the soundness of a structural solver, a design-code interpretation, a numerical enclosure, a cryptographic implementation, or the completeness of engineering requirements.

Digest fields are currently represented as strings to keep the mathematical identity interface transparent. Production integration must replace this representation with the canonical, validated digest type supplied by a pinned CAL/CRT protocol. Do not treat string equality as cryptographic verification.

## Build status

The repository currently has no Lean project manifest or pinned Mathlib toolchain on the specification branch. These files are proposed Lean sources and have not been compiled in this change. Pin the toolchain and Mathlib revision before treating them as build-verified.
