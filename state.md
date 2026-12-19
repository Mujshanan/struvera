# Struvera implementation state

**Branch:** formal/utp-certification-kernel-v0.1  
**Pull request:** [#2 — Formalize unified certification kernel: UTP-002–UTP-007](https://github.com/Mujshanan/struvera/pull/2)  
**Milestone:** STR-UF-001 / UTP-002–UTP-007  
**Status:** draft PR open; specification, fixture catalogue and Lean source drafts committed; compilation and runtime conformance not yet verified.

## Completed in this branch

- Nested project/design/computation/governance certification contracts.
- UTP-004 verdict algebra: commutative, associative, idempotent composition; ABSTAIN dominates FAIL; FAIL dominates PASS; aggregate PASS implies every listed check is PASS.
- UTP-002 theorem: unresolved or failed mandatory obligations block certification.
- UTP-003 theorem: evidence bound to a different complete revision key cannot be reused; explicit re-certification creates a new reference bound to the target revision.
- UTP-005 four-layer trusted-computing-base interface and conditional semantic-refinement theorem.
- UTP-006 typed attestation import boundary: parser/verifier contracts, exact revision/protocol/schema checks, trusted signer, fresh nonce, canonical payload, signature, PASS-only admission, and claim meaning.
- UTP-007 sequential nonce-ledger model: previously used nonces are rejected; successful reservations record the nonce.
- UTP-007 gate semantics distinguish known invalidity (FAIL) from unavailable evidence (ABSTAIN).
- UTP-007 illustrative adversarial vector catalogue: serialization ambiguity, protocol/schema downgrade, signer substitution/revocation, signature tampering, replay, revision/dependency substitution, out-of-scope claims, non-PASS verdicts, and unavailable infrastructure.
- CAL/CRT fixture mapping and recorded inspected Git blob identities for the existing CAL shared fixture/evaluator artifacts.

## External conformance reference

- Repository: Mujshanan/CAL
- Draft PR: [#47](https://github.com/Mujshanan/CAL/pull/47)
- Development branch: feature/lsm-at32a-conformance-001
- Fixture file: cal-verify/vectors/lsm_at32a_golden.json
- Shared evaluator: Python and Rust
- Existing catalogue: 34 illustrative cases

The CAL PR explicitly does not claim passing CI parity. The new UTP-007 Struvera catalogue is a separate specification catalogue; it has not yet been wired into the CAL Python/Rust evaluators.

## Not yet established

- Lean compilation: not run; no Lean toolchain/Mathlib pin exists on this branch.
- Python/Rust parity for either catalogue: not verified.
- UTP-007 vectors are illustrative inputs, not executable differential tests yet.
- The sequential Lean nonce model does not prove atomicity, linearizability, persistence, crash recovery, or concurrent duplicate suppression.
- Production cryptographic digest/canonicalization correctness, signature verification, trust/revocation registry, and parser correctness are not implemented here.
- Full CRT invalidation/withdrawal lifecycle is not implemented here.
- Engineering soundness of solvers, code rules, and structural models is not established by these policy theorems.
- UTP-005 semantic refinement from external evidence to physical/engineering truth is not established.
- UTP-006 parser/verifier implementation soundness and external claim truth remain TCB obligations.
- PR checks must be reviewed after the toolchain and CI are established.

## Next acceptance gates

1. Pin Lean and Mathlib versions; compile all certification sources, including UTP-006 and UTP-007.
2. Correct compiler errors and add Lean CI.
3. Turn UTP-007 vectors into shared executable Python/Rust fixtures with stable reason codes.
4. Implement and test atomic, durable nonce reservation, including concurrent races and crash/restart recovery.
5. Pin protocol/schema, canonicalization, digest, signature, trust and revocation artifacts.
6. Pin the CAL contract to an immutable commit and schema digest; add a typed adapter to Struvera's RevisionKey.
7. Obtain passing Python tests, Rust tests, and Python/Rust differential parity.
8. Independently review UTP-002–UTP-007 assumptions and runtime correspondence.

No completion percentage is assigned until these acceptance criteria have evidence.
