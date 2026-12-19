# Struvera certification kernel

Lean sources in this directory formalize the admission contracts:

- Contracts.lean: nested project, design, computation, and governance contracts.
- NoUnsupportedCertification.lean: UTP-002, unresolved or failed mandatory obligations block certification.
- RevisionBinding.lean: UTP-003, evidence cannot be reused against a different complete revision key; re-certification issues a new reference.
- Verdict.lean: UTP-004, conservative verdict composition with ABSTAIN over FAIL over PASS.
- Soundness.lean: UTP-005, explicit four-layer trusted-computing-base interface and conditional composition theorem.
- AttestationImport.lean: UTP-006, typed serialized-envelope, parser, verifier, revision/scope gates, and conditional evidence-to-proposition import.
- AdversarialAdmission.lean: UTP-007, sequential replay-ledger model, replay rejection, successful nonce recording, and invalid/unavailable gate distinctions.
- NormalizationBoundary.lean: UTP-009, source-bound normalized attestation record and explicit parser/canonicalization/signature/trust/nonce provenance obligations.
- RawEnvelopeAdmission.lean: UTP-010, abstract sequential admission transition requiring all non-nonce gates and a fresh nonce reservation before an admission receipt can exist; replay keys are scoped by trust domain, issuer, protocol, audience and nonce.
- AtomicAdmissionRefinement.lean: UTP-010E, digest-bound replay records and distinct new-commit, exact-receipt-recovery, replay-conflict and uncertain/unavailable outcomes. Theorems now constrain the decision function: an existing replay key blocks fresh admission; exact retries recover the existing receipt; mismatched retries are conflicts.

UTP-008 is documented in `docs/formal/UTP-008-CROSS-LANGUAGE-CONFORMANCE.md`. It defines the normalized attestation decision interface and links it to CAL's shared Python/Rust fixture catalogue. CAL-VERIFY-001 run #127 and general CI run #989 passed on CAL head `849374f...`; the 24-vector UTP-007 decision catalogue agreed across Python and Rust. CAL-CRT-parity run #107 also passed its Rust, Python and Lean proof/build jobs.

UTP-009 is documented in `docs/formal/UTP-009-NORMALIZATION-PROVENANCE.md`. It makes the trust boundary explicit: the normalized facts accepted by UTP-008 must be bound to the exact serialized source, canonical signed payload, trust decision, revision policy and committed nonce reservation.

UTP-010 is specified in `docs/formal/UTP-010-RAW-ENVELOPE-ADAPTER.md`. Its first CAL runtime slice is documented in `docs/formal/UTP-010A-CAL-RAW-ENVELOPE-PARSER.md` and has independent Python and Rust parser/canonicalizer prototypes, a shared raw-byte vector catalogue and a CI differential runner on CAL PR #47. The profile rejects duplicate keys, unsupported fields/profiles, invalid UTF-8, BOM, floats, malformed signature shape and invalid Unicode scalar values. It does not verify Ed25519 signatures, resolve trust, bind an expected revision or reserve a nonce. CAL-VERIFY-001 run #141 passed 13/13 parser vectors; expanded run #147 passed 16/16 parser and Ed25519 signature vectors across Python/Rust on code head `c403459cfb05fa25d5d1f80e1e8e4e4331e5ae52`. This is finite fixture conformance only.

## Scope boundary

These are formal policy and assurance-interface contracts. They do not prove the soundness of a structural solver, a design-code interpretation, a numerical enclosure, a cryptographic implementation, or the completeness of engineering requirements.

Digest fields are currently represented as strings to keep the mathematical identity interface transparent. Production integration must replace this representation with the canonical, validated digest type supplied by a pinned CAL/CRT protocol. Do not treat string equality as cryptographic verification.

An external CAL PASS is evidence data, not a Lean proof term. UTP-006 formalizes a conditional import boundary: parser and verifier contracts must establish faithful parsing, exact protocol/schema/revision matching, trusted signer, fresh nonce, canonical payload, valid signature, PASS verdict and claim scope. The adapter's soundness is part of the trusted computing base.

UTP-007 adds a sequential nonce-ledger reference model. It does not prove production atomicity, linearizability, persistence, or crash recovery.

UTP-008 tests a finite reduced decision interface over normalized gate facts. It does not prove that the normalizer, parser, cryptographic verifier, trust registry, or nonce store is correct.

UTP-009 defines the proof obligations that the normalization adapter must carry. The opaque predicates are contracts; they are not implementations or independently established facts until a verified runtime adapter and its evidence are supplied.

UTP-010 specifies the implementation obligations for the raw-envelope path. UTP-010E refines the sequential model to distinguish new admission, exact receipt recovery, conflicting replay and ABSTAIN on unavailable or uncertain ledger outcomes. The model does not establish production atomicity, durability, linearizability or crash recovery; these remain obligations until a selected ledger backend and deployment configuration pass independent concurrency, durability and recovery tests.

## Build status

The Struvera branch still has no pinned Lean/Mathlib environment and its Lean sources have not been compiled. CAL's separate CRT Lean CI passing does not compile these Struvera modules. Pin the toolchain and Mathlib revision before treating this branch as build-verified.


## Reproducible build setup

- `lean-toolchain` pins Lean 4.37.0.
- `lakefile.lean` pins Mathlib to release tag `v4.37.0`.
- `formal/Struvera/Certification/` contains module bridge files for the import paths used by the existing `formal/Certification/` source files.
- `.github/workflows/lean.yml` resolves dependencies, fetches Mathlib's cache, and runs `lake build`.

The first CI build is pending. The workflow generates the Lake manifest using `lake update`; until that generated manifest is reviewed and committed, transitive dependency revisions are not frozen in the repository. Do not treat the source as compiler-verified until this workflow passes.


### CI bootstrap correction

The first workflow attempt failed before compilation because `lean-action` requires `lake-manifest.json` during its configuration step. The original workflow generated the manifest afterwards. The workflow has been reordered: bootstrap the pinned Lean toolchain with Elan, run `lake update`, retain the generated manifest as a short-lived artifact, then invoke `lean-action` to build. The corrected run remains pending; no proof is compiler-verified until it succeeds. The manifest artifact must be reviewed and committed to freeze exact dependency revisions.


### Manifest pinning and explicit target correction

The Lake manifest generated by CI was retrieved, reviewed and committed as `lake-manifest.json` (commit `72a8bfba2ec14917e4e4c977228eb2250cbc3dd3`). It pins Mathlib and all transitive dependencies to exact Git revisions. Normal PR CI now consumes this committed manifest; it does not run `lake update` on every build.

The first apparently successful workflow run did not compile anything: its log reported `no targets specified and no default targets configured` and `Nothing to build`. The workflow was corrected to pass the explicit library target `Struvera` through `build-args`. The corrected target build is pending. Until that run succeeds, these Lean sources remain **not compiler-verified**.


### First explicit Lean build and initial proof correction

The explicit `Struvera` target was built in CI run #11. Lean compiled 18,486 of 18,487 build tasks and identified one actual proof error in `aggregate_fail_head_not_pass` (`Verdict.lean:79:39`). The original `simp` proof left a dependent match unreduced. It has been replaced with an equation-labelled case split on `aggregate vs`, committed as `29af7527baa204f3b6267584455d0de49e6b7131`. CI run #12 for that fix is queued. The build is not yet green and the formal modules are not yet collectively compiler-verified.
