# Struvera implementation state

**Branch:** formal/utp-certification-kernel-v0.1  
**Pull request:** [#2 — Formalize unified certification kernel: UTP-002–UTP-007](https://github.com/Mujshanan/struvera/pull/2)  
**Milestone:** STR-UF-001 / UTP-002–UTP-008  
**Status:** draft PR open; specifications and source drafts committed; Lean compilation and external conformance remain unverified.

## Completed in this branch

- Nested project/design/computation/governance certification contracts.
- UTP-004 conservative verdict algebra: ABSTAIN > FAIL > PASS, with algebraic properties and aggregate-PASS implications.
- UTP-002 fail-closed mandatory-obligation rules.
- UTP-003 revision-bound evidence reuse and explicit re-certification binding.
- UTP-005 four-layer trusted-computing-base interface and conditional semantic-refinement theorem.
- UTP-006 typed attestation import boundary with parser/verifier contracts, exact revision/protocol/schema checks, trusted signer, fresh nonce, canonical payload, signature, PASS-only admission and claim meaning.
- UTP-007 sequential nonce-ledger model, replay rejection, successful reservation recording, and invalid/unavailable gate distinctions.
- UTP-007 illustrative adversarial catalogue in Struvera.
- UTP-008 normalized attestation admission conformance specification and CAL cross-language evaluator integration.

## External CAL conformance reference

- Repository: Mujshanan/CAL
- Draft PR: [#47](https://github.com/Mujshanan/CAL/pull/47)
- Branch: feature/lsm-at32a-conformance-001
- Existing LSM/AT-32 catalogue: cal-verify/vectors/lsm_at32a_golden.json (34 cases).
- UTP-007 executable catalogue: cal-verify/vectors/utp007_attestation_golden.json (24 cases).
- Python evaluator: cal-verify/python/utp007_admission.py
- Rust evaluator: cal-verify/rust/src/bin/utp007_admission_vectors.rs
- Differential runner: cal-verify/python/run_utp007_admission_vectors.py
- Python test: cal-verify/tests/test_utp007_admission.py
- CI invokes the UTP-007 runner after Python tests and Rust build.

The new CAL evaluator operates on normalized gate facts. It is not a production parser, signature verifier, trust registry, or atomic durable nonce store.

## Verification state

- Lean compilation: not run; no Lean toolchain/Mathlib pin exists on this branch.
- UTP-007 Python/Rust parity: pending CI.
- CAL-VERIFY previously failed at test collection because `cryptography` was missing from the workflow's pip install. The workflow was amended to install it, but no run for the amended head has yet been observed.
- CAL's separate general CI also reported lint failures; these are not yet diagnosed.
- The normalized evaluators do not establish actual parser, canonicalization, cryptographic, trust-registry, persistence, concurrency or crash-recovery correctness.
- The sequential Lean nonce model does not prove atomicity, linearizability, persistence or crash recovery.
- Full CRT invalidation/withdrawal lifecycle is not implemented here.
- Engineering soundness of solvers, code rules and structural models is not established.

## Next acceptance gates

1. Obtain a completed CAL-VERIFY run for the latest PR head; diagnose and fix any Python, Rust or differential failures.
2. Obtain exact Python/Rust parity on all 24 UTP-007 vectors.
3. Diagnose the separate CAL CI lint failures without conflating them with the UTP-007 evaluator.
4. Add real adapter tests for parser/canonicalization, signatures, trust/revocation, and durable atomic nonce reservation.
5. Pin the CAL schema and implementation commit; add a typed adapter to Struvera's RevisionKey.
6. Pin Lean and Mathlib, compile UTP-002–UTP-007, and add Lean CI.
7. Independently review formal assumptions and runtime correspondence.

No completion percentage is assigned until these acceptance criteria have evidence.
