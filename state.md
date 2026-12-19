# Struvera implementation state

**Branch:** formal/utp-certification-kernel-v0.1  
**Pull request:** [#2 — Formalize unified certification kernel: UTP-002–UTP-007](https://github.com/Mujshanan/struvera/pull/2)  
**Milestone:** STR-UF-001 / UTP-002–UTP-008  
**Status:** draft PR open; specifications and source drafts committed; Lean compilation of Struvera sources and production adapter assurance remain unverified.

## Completed in this branch

- Nested project/design/computation/governance certification contracts.
- UTP-004 conservative verdict algebra: ABSTAIN > FAIL > PASS, with algebraic properties and aggregate-PASS implications.
- UTP-002 fail-closed mandatory-obligation rules.
- UTP-003 revision-bound evidence reuse and explicit re-certification binding.
- UTP-005 four-layer trusted-computing-base interface and conditional semantic-refinement theorem.
- UTP-006 typed attestation import boundary with parser/verifier contracts, exact revision/protocol/schema checks, trusted signer, fresh nonce, canonical payload, signature, PASS-only admission and claim meaning.
- UTP-007 sequential nonce-ledger model, replay rejection, successful reservation recording, and invalid/unavailable gate distinctions.
- UTP-007 illustrative adversarial catalogue in Struvera.
- UTP-008 normalized attestation admission conformance specification linked to CAL's executable Python/Rust catalogue.

## External CAL conformance reference

- Repository: Mujshanan/CAL
- Draft PR: [#47](https://github.com/Mujshanan/CAL/pull/47)
- Branch: feature/lsm-at32a-conformance-001
- Tested head: `849374f5dca237125f174eb1056621038f5c75d0`
- UTP-007 executable catalogue: cal-verify/vectors/utp007_attestation_golden.json (24 cases).
- Python evaluator: cal-verify/python/utp007_admission.py
- Rust evaluator: cal-verify/rust/src/bin/utp007_admission_vectors.rs
- Differential runner: cal-verify/python/run_utp007_admission_vectors.py

**CAL-VERIFY-001 run #127 passed:** Python verifier tests, Rust tests, Rust release build, frozen vectors, LSM/AT-32 vectors, and UTP-007 vectors. The log explicitly reports 24/24 Python/Rust agreement.

**General CI run #989 passed:** Python 3.11 and 3.12 tests and Ruff lint passed; Tessera CAL sidecar compatibility tests passed.

**CAL-CRT-parity run #107:** Python and Rust CRT jobs passed; Lean CRT proof/build was still running at the last status check.

## Verification state

- Lean compilation of Struvera UTP-002–UTP-007: not run; no Lean toolchain/Mathlib pin exists on this branch.
- UTP-007 normalized Python/Rust fixture parity: passed on current CAL head for all 24 vectors.
- General CAL CI and sidecar integration: passed on current CAL head.
- CAL-CRT Lean proof/build: pending at last check.
- The conformance result is reduced decision-layer testing over normalized gate facts, not proof of parser, canonicalization, cryptographic, trust-registry, durable nonce, concurrency or crash-recovery correctness.
- The sequential Lean nonce model does not prove atomicity, linearizability, persistence or crash recovery.
- Full CRT invalidation/withdrawal lifecycle is not implemented here.
- Engineering soundness of solvers, code rules and structural models is not established.

## Next acceptance gates

1. Confirm CAL-CRT Lean proof/build completion.
2. Add actual parser/canonicalization, cryptographic signature, trust/revocation and durable atomic nonce-store adapter tests.
3. Pin the CAL schema and implementation commit; add a typed adapter to Struvera's RevisionKey.
4. Pin Lean and Mathlib for Struvera, compile UTP-002–UTP-007, and add Lean CI.
5. Independently review formal assumptions and runtime correspondence.

No completion percentage is assigned until these acceptance criteria have evidence.
