# Struvera implementation state

**Branch:** formal/utp-certification-kernel-v0.1  
**Pull request:** [#2 — Formalize unified certification kernel: UTP-002–UTP-010](https://github.com/Mujshanan/struvera/pull/2)  
**Milestone:** STR-UF-001 / UTP-002–UTP-010  
**Status:** draft PR open; UTP-002–UTP-010 Lean/specification drafts committed; Lean 4.37.0 and Mathlib v4.37.0 are now pinned; first Struvera CI compilation is pending.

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
- UTP-009 formal normalization/provenance boundary requiring exact source binding and parser, canonical-payload, signature, trust, nonce and admission evidence.
- UTP-010 raw-envelope adapter specification and abstract state machine. `RawEnvelopeAdmission.lean` now includes trust-domain-scoped replay keys.
- UTP-010E `AtomicAdmissionRefinement.lean`: digest-bound replay entries; explicit `newCommitted`, `recoveredExisting`, `replayConflict` and `abstainUncertain` outcomes. Decision-function properties state that an existing replay key blocks fresh admission, exact retries recover the existing receipt, mismatched retries become conflicts, and unavailable/uncertain states fail closed. These Lean sources remain uncompiled. CAL PR #47 now additionally contains UTP-010C trust/revision-resolution and UTP-010D durable atomic replay-admission contracts. UTP-010D defines the replay namespace, atomic unique reservation plus receipt transaction, exact-envelope retry recovery, uncertain-commit readback, crash/failover/rollback requirements, multi-process concurrency tests, and receipt provenance. Both are specifications only; production trust/revision adapters and durable nonce storage are not implemented.

## External CAL conformance reference

- Repository: Mujshanan/CAL
- Draft PR: [#47](https://github.com/Mujshanan/CAL/pull/47)
- Branch: feature/lsm-at32a-conformance-001
- Latest PR head: `adf06c0198ff488e32c707f2aab6dfc80a813566`
- CAL PR #47 remains open and draft.
- UTP-007 executable catalogue: cal-verify/vectors/utp007_attestation_golden.json (24 cases).
- Python evaluator: cal-verify/python/utp007_admission.py
- Rust evaluator: cal-verify/rust/src/bin/utp007_admission_vectors.rs
- Differential runner: cal-verify/python/run_utp007_admission_vectors.py

**All three CAL workflows passed on the latest PR head (`adf06c0198ff488e32c707f2aab6dfc80a813566`):**

- CAL-VERIFY-001 run #127: Python verifier tests, Rust tests, release build, frozen vectors, LSM/AT-32 vectors and 24/24 UTP-007 Python/Rust agreement.
- General CI run #989: Python 3.11 and 3.12 tests/lint and Tessera CAL sidecar compatibility.
- CAL-CRT-parity run #107: Rust CRT, Python CRT and Lean CRT proof/build.

## Verification state

- Lean toolchain: `leanprover/lean4:v4.37.0`, matching the Mathlib `v4.37.0` release (released 2026-12-16).
- Lake project: root `lakefile.lean` pins Mathlib to tag `v4.37.0`.
- Module bridges under `formal/Struvera/Certification/` expose the existing `formal/Certification/` sources at the module paths already used by their imports.
- `.github/workflows/lean.yml` installs the pinned toolchain, resolves Lake dependencies, fetches the Mathlib cache, and runs `lake build` on pushes/PRs.
- Lean compilation of Struvera UTP-002–UTP-010: **not yet verified**. The workflow was just added; no successful run for this branch head has been observed.
- UTP-007 normalized Python/Rust fixture parity: passed on current CAL head for all 24 vectors.
- General CAL CI, sidecar integration and CAL-CRT parity: passed on tested CAL head.
- This is reduced decision-layer conformance over normalized gate facts, not proof of parser, canonicalization, cryptographic, trust-registry, durable nonce, concurrency or crash-recovery correctness.
- UTP-009 is an assurance interface; its opaque provenance predicates remain external obligations until a verified adapter supplies evidence.
- UTP-010 includes a protocol specification and an abstract sequential nonce/admission model. CAL PR #47 now contains independent Python and Rust raw-envelope parser/canonicalization prototypes, a shared 13-case raw-byte catalogue, and a differential runner wired into CAL-VERIFY-001. The `cal-json-v1` profile covers bounded UTF-8, duplicate-key rejection, strict fields, integer-only JSON, canonical payload bytes and Ed25519 signature shape. UTP-010C and UTP-010D contracts have since been added to CAL PR #47. CAL PR #47 also adds a separate Python/Rust Ed25519 verification prototype over exact canonical bytes. The verifier accepts a caller-supplied public key; it does not authenticate the trust snapshot, establish authorization/revocation, bind expected revisions or reserve nonces. UTP-010C is now specified in CAL at `docs/formal/UTP-010C-TRUST-AND-REVISION-RESOLUTION.md`, covering authenticated trust snapshots, issuer-scoped key selection, authorization, exact revision/dependency binding, TOCTOU controls and provenance. It remains a specification; no production trust resolver or revision adapter is implemented. CAL-VERIFY-001 run #147 passed the expanded 16-case UTP-010 catalogue on CAL code head `c403459cfb05fa25d5d1f80e1e8e4e4331e5ae52`: 13 parser/canonicalization cases plus valid-signature, modified-signature and modified-payload Ed25519 cases. The runner compares Python and Rust results. General CI run #1030 has passed. CAL-CRT-parity run #125 passed. A later checked CAL head `b59894aa610298d2edf25790ecbecec5de513876` has CAL-VERIFY-001 run #153, General CI run #1042 and CAL-CRT-parity run #131 all completed successfully. The UTP-010C documentation-only commit then advanced the CAL branch to `b2d46d92e1ebbf2387a2f237ba88f104bffcd284`; workflows for that exact documentation commit have not been separately checked. The first Rust CI attempt exposed a missing direct `serde` dependency; this was added explicitly. CAL-VERIFY-001 run #140 then exposed a Python/Rust reason-code mismatch for unpaired Unicode surrogates; Rust was corrected to detect unpaired surrogate escapes. CAL-VERIFY-001 run #141 passed on head `ad11db3e57c40ae1adef56eb88346e3d9bdef1af`: Python tests, Rust tests/build, 9 frozen vectors, 34 LSM/AT-32 vectors, 24 UTP-007 vectors, and **16/16 UTP-010 raw-envelope and Ed25519 Python/Rust vectors**. The raw-byte runner compared canonical payload bytes, signature bytes, key IDs and stable reason codes. General CI run #1018 has passed. CAL-CRT-parity run #119 remains in progress. No production adapter or durable atomic nonce implementation has been verified. The abstract model does not prove implementation linearizability or crash recovery.
- Full CRT invalidation/withdrawal lifecycle is not implemented here.
- Engineering soundness of solvers, code rules and structural models is not established.

## Next acceptance gates

1. Pin the CAL schema, canonicalization profile and implementation commit; add a typed adapter to Struvera's RevisionKey.
2. Complete and independently review the CAL parser profile; resolve any Python/Rust differential failures from the shared raw-byte catalogue.
3. Implement UTP-010C authenticated trust/revocation resolution and exact RevisionKey/dependency-closure binding; Ed25519 verification currently remains a test-key prototype.
4. Test durable atomic nonce reservation under concurrent duplicate submissions, restart, crash and uncertain commit outcomes.
5. Observe the new pinned Lean/Mathlib workflow and fix compile errors one at a time; compile UTP-002–UTP-010.
6. Review the UTP-010E refinement after the full module graph compiles.
7. Implement and test the production ledger adapter against the state-machine contract, including concurrent uniqueness, authoritative read-back after uncertain commit, crash recovery and rollback detection.
8. Independently review formal assumptions and runtime correspondence.

No completion percentage is assigned until these acceptance criteria have evidence. The latest CAL PR head `adf06c0198ff488e32c707f2aab6dfc80a813566` has now independently passed CAL-VERIFY-001 run #153, General CI run #1042 and CAL-CRT-parity run #131.


## Lean build setup added

The branch now pins Lean 4.37.0 and Mathlib v4.37.0, adds Lake configuration, adds module bridge files for the current `Struvera.Certification.*` imports, and adds `.github/workflows/lean.yml`. The workflow resolves dependencies and runs `lake build`. The first successful CI run is still required before treating any Lean proof as compiled. The Lake manifest is generated by `lake update` in CI and has not been committed from a local Lake run; transitive dependency resolution is therefore not yet frozen in a checked-in manifest.


## First Lean CI attempt and correction

- Initial Lean CI run #1 failed before dependency resolution or compilation.
- Exact cause from the job log: `lean-action` configuration exited with `No lake-manifest.json found. Run lake update to generate manifest`. The workflow attempted `lake update` after the action, which is too late because the action checks for the manifest during its setup/configuration phase.
- Workflow correction committed at `4e75fd0cf655217031536f7fecb09e7fc0ab47ea`: bootstrap the pinned Elan toolchain, run `lake update` before `lean-action`, upload the generated manifest as a review artifact, then run `lean-action` with build enabled and Mathlib cache enabled.
- The corrected workflow has not yet produced a verified successful run. No theorem is classified as compiler-verified.
- The generated manifest is currently retained as a workflow artifact for review; it is not yet committed to the repository. After retrieval and inspection, commit it to freeze transitive dependency revisions.


## Lake manifest and explicit build target

- Retrieved the generated `lake-manifest.json` from corrected CI run #4 artifact `17317756362`; artifact SHA-256: `f5ae43977ed30f141f15c791f018d2dfa07484e76e3fdd879b72006368e54b8c`.
- Committed the exact generated manifest as `lake-manifest.json` in commit `72a8bfba2ec14917e4e4c977228eb2250cbc3dd3`. It pins Mathlib `b19a33db3379b26e9dd8e640ee93c4f0548fca0a` and all transitive dependencies to exact revisions.
- Standard PR CI no longer runs `lake update`; dependency changes must be intentional and committed with the updated manifest.
- The first apparent green build (run #4) was a false positive: the log says `warning: no targets specified and no default targets configured` followed by `Nothing to build.` It did not compile Lean modules.
- Workflow commit `a2fefc079dfe8cc296e7ac81333e03009dae0ec8` now passes `build-args: Struvera` to `lean-action`, forcing the named library target. The run for this exact head is pending; no Lean proof is yet compiler-verified.
- The workflow now runs on pull requests and manual dispatch, avoiding duplicate push + PR runs.


## First explicit Lean library build: theorem-level correction

- CI run #11 (`50507337133`) executed the explicit `Struvera` library target. The target was real this time: Lean built 18,486 of 18,487 build tasks before failing on one theorem in `Certification.Verdict`.
- Exact compiler diagnostic: `formal/Certification/Verdict.lean:79:39: unsolved goals`, in `aggregate_fail_head_not_pass`. The proof's `cases aggregate vs <;> simp [aggregate, combine]` did not rewrite the dependent match as intended.
- Corrected the proof to introduce the contradiction and split with an equation: `intro h; cases hTail : aggregate vs <;> simp [aggregate, combine, hTail] at h`.
- Fix committed as `29af7527baa204f3b6267584455d0de49e6b7131`.
- CI run #12 (`50507736881`) for that exact commit is queued. The library is **not yet build-green**. No further theorem or build claim is made until run #12 completes.
- The compiler emitted non-fatal module-system warnings because legacy source files import `Mathlib` without `module` headers. These are warnings, not the current build blocker; defer cleanup until the full build is green.
