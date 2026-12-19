# Struvera implementation state

**Branch:** formal/utp-certification-kernel-v0.1  
**Pull request:** [#2 — Formalize unified certification kernel: UTP-002–UTP-006](https://github.com/Mujshanan/struvera/pull/2)  
**Milestone:** STR-UF-001 / UTP-002 / UTP-003 / UTP-004 / UTP-005 / UTP-006  
**Status:** draft PR open; specification and Lean source drafts committed; compilation and runtime conformance not yet verified.

## Completed in this branch

- Nested project/design/computation/governance certification contracts.
- UTP-004 verdict algebra: commutative, associative, idempotent composition; ABSTAIN dominates FAIL; FAIL dominates PASS; aggregate PASS implies every listed check is PASS.
- UTP-002 theorem: unresolved mandatory obligation blocks certification.
- UTP-002 theorem: failed mandatory obligation blocks certification.
- UTP-003 theorem: evidence bound to a different complete revision key cannot be reused.
- Explicit re-certification record producing a new evidence reference bound to the target revision.
- UTP-005 four-layer trusted-computing-base interface: project, design, computation and governance assurance contracts.
- UTP-005 conditional composition theorem deriving declared semantic obligations from the certification contract and explicit TCB input.
- UTP-006 typed attestation import boundary: serialized envelope, parser soundness, verifier soundness, exact revision/protocol/schema checks, signer/nonce/canonicalization/signature gates, PASS-only admission, and indexed claim meaning.
- CAL/CRT fixture mapping for exact-key reuse, changed-key cache misses, fresh AT-32 admission, and fail-closed CAL/CRT composition.
- Recorded inspected Git blob identities for the CAL fixture, Python evaluator, Rust evaluator, differential runner, and pytest test.
- README and roadmap updated with Gate 0.5.

## External conformance reference

- Repository: Mujshanan/CAL
- Draft PR: [#47](https://github.com/Mujshanan/CAL/pull/47)
- Development branch: feature/lsm-at32a-conformance-001
- Fixture file: cal-verify/vectors/lsm_at32a_golden.json
- Shared evaluator: Python and Rust
- Catalogue: 34 illustrative cases

The CAL PR explicitly does not claim passing CI parity. Struvera does not copy or modify CAL's internal verifier.

## Not yet established

- Lean compilation: not run; no Lean toolchain/Mathlib pin exists on this branch.
- Python/Rust fixture parity: not verified in this task.
- Cryptographic digest and canonicalization correctness: not proved by the Lean abstract key.
- Full CRT invalidation/withdrawal lifecycle: not implemented here.
- Production CAL signed-envelope, trust-registry, atomic nonce, and concurrency guarantees: outside this branch.
- Engineering soundness of solvers, code rules, and structural models: not established by these policy theorems.
- UTP-005 semantic refinement from external evidence to physical/engineering truth: not established.
- UTP-006 parser/verifier implementation soundness, cryptographic correctness, durable replay protection, and external claim truth: not established.
- PR checks: no combined status checks were previously returned for the Struvera head commit.

## Next acceptance gates

1. Pin Lean and Mathlib versions; compile all certification sources, including UTP-006.
2. Correct compiler errors and add Lean CI.
3. Establish independent assurance for UTP-005 semantic refinement relations.
4. Pin UTP-006 protocol/schema artifacts and replace string digest/signature placeholders with validated types.
5. Pin the CAL contract to an immutable commit and schema digest.
6. Add shared adversarial vectors for malformed envelopes, unknown schemas/protocols, untrusted signers, nonce replay, invalid signatures, stale revision keys, changed dependency closures, non-PASS verdicts and out-of-scope claims.
7. Obtain passing Python tests, Rust tests, and Python/Rust differential parity on the CAL PR.
8. Add a typed adapter from CAL's canonical revision key to Struvera's abstract RevisionKey.
9. Independently review the UTP-002–UTP-006 assumptions and runtime correspondence.

No completion percentage is assigned until these acceptance criteria have evidence.
