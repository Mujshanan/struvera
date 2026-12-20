# Cross-repository consolidation backlog

Version: 1.0-draft  
Snapshot: 2026-12-20  
Status: planning baseline; PR dispositions are recommendations, not merge/close actions.

## P0 — assurance, revision integrity and repository boundaries

### CONS-P0-01 — Establish CAL as independent assurance source of truth
- Repositories: CAL, MovingSpace, Tessera.
- Actions: preserve CAL as its own repository; remove legacy dependency assumptions that bind CAL to a MovingSpace commit; pin Tessera to a released CAL contract/package; classify CAL-like MovingSpace artifacts as historical/fixtures/consumers.
- PRs/issues to reconcile: [CAL #48](https://github.com/Mujshanan/CAL/pull/48), [CAL #46](https://github.com/Mujshanan/CAL/pull/46), [CAL #44](https://github.com/Mujshanan/CAL/pull/44), [MovingSpace #71](https://github.com/Mujshanan/MovingSpace/pull/71), [MovingSpace #74](https://github.com/Mujshanan/MovingSpace/pull/74), [MovingSpace issue #75](https://github.com/Mujshanan/MovingSpace/issues/75), [Tessera issue #90](https://github.com/Mujshanan/Tessera/issues/90).
- Acceptance: one published ownership note; versioned CAL package/schema; no MovingSpace commit used as CAL implementation dependency; clean producer/consumer integration test.

### CONS-P0-02 — Close revision-transfer and evidence-integrity exceptions
- Repositories: CAL, MovingSpace, Tessera, Structural-Certificate-Lifecycle.
- Actions: enforce authenticated revision binding, dependency closure, slack debit where required, replay protection, atomic state transition and fail-closed handling.
- PRs: [CAL #50](https://github.com/Mujshanan/CAL/pull/50), [CAL #48](https://github.com/Mujshanan/CAL/pull/48), [CAL #44](https://github.com/Mujshanan/CAL/pull/44), [MovingSpace #74](https://github.com/Mujshanan/MovingSpace/pull/74), [Structural-Certificate-Lifecycle #6](https://github.com/Mujshanan/Structural-Certificate-Lifecycle/pull/6), [Structural-Certificate-Lifecycle #8](https://github.com/Mujshanan/Structural-Certificate-Lifecycle/pull/8).
- Acceptance: adversarial revision-transfer fixtures; stale/replay/forged-dependency tests; shared Python/Rust results; explicit ABSTAIN paths; no unreviewed transfer exception.

### CONS-P0-03 — Finish shared CRT/CPC conformance fixtures
- Repositories: CAL, Parametric-FFD, Structural-Certificate-Lifecycle, MovingSpace.
- Actions: establish one versioned fixture catalogue; Python and Rust consume the same raw fixture bytes; Lean theorem names and assumptions map to fixture cases; bound candidate dependency lists and reject overflow.
- PRs: [CAL #50](https://github.com/Mujshanan/CAL/pull/50), [CAL #47](https://github.com/Mujshanan/CAL/pull/47), [CAL #44](https://github.com/Mujshanan/CAL/pull/44), [Parametric-FFD #19](https://github.com/Mujshanan/Parametric-FFD/pull/19), [Structural-Certificate-Lifecycle #7](https://github.com/Mujshanan/Structural-Certificate-Lifecycle/pull/7).
- Acceptance: deterministic fixture parser/evaluator; shared cross-language test report; malformed and hostile vectors; reproducible exact-head CI.

### CONS-P0-04 — Reconcile Tessera project container and revision model
- Repository: Tessera.
- PRs: [#86](https://github.com/Mujshanan/Tessera/pull/86), [#88](https://github.com/Mujshanan/Tessera/pull/88), [#89](https://github.com/Mujshanan/Tessera/pull/89), [#87](https://github.com/Mujshanan/Tessera/pull/87).
- Actions: choose one portable project format; preserve the existing revision store as authority (do not create a second VCS); bind immutable project revision, artifacts and execution envelope; resolve linear-history limitation versus revision DAG/branches; keep foundation documentation consistent with the chosen format.
- Acceptance: schema/lockfile validation; revision DAG tests; artifact integrity tests; migration fixture; exact-head CI; one documented canonical project layout.

### CONS-P0-05 — Reconcile Tessera graph-runtime integration chain
- Repository: Tessera.
- PRs: [#83](https://github.com/Mujshanan/Tessera/pull/83), [#84](https://github.com/Mujshanan/Tessera/pull/84), [#60](https://github.com/Mujshanan/Tessera/pull/60), [#61](https://github.com/Mujshanan/Tessera/pull/61), [#62](https://github.com/Mujshanan/Tessera/pull/62), [#63](https://github.com/Mujshanan/Tessera/pull/63), [#64](https://github.com/Mujshanan/Tessera/pull/64), [#65](https://github.com/Mujshanan/Tessera/pull/65), [#66](https://github.com/Mujshanan/Tessera/pull/66), [#67](https://github.com/Mujshanan/Tessera/pull/67).
- Actions: select one canonical graph-runtime chain; avoid parallel PRs with near-identical integration goals; validate typed/unit-aware ports, project binding and execution fingerprint binding.
- Acceptance: one merged canonical chain; duplicate branches closed or explicitly superseded; end-to-end graph test with revision-bound evidence.

### CONS-P0-06 — Resolve GHRS-SCALE formal build gate
- Repository: GHRS-SCALE.
- PRs: [#6](https://github.com/Mujshanan/GHRS-SCALE/pull/6), [#5](https://github.com/Mujshanan/GHRS-SCALE/pull/5), [#4](https://github.com/Mujshanan/GHRS-SCALE/pull/4), [#1](https://github.com/Mujshanan/GHRS-SCALE/pull/1).
- Actions: recheck current exact-head Lean build and axiom audit; reconcile older compilation repair with current geometry-to-tangent and execution-contract branches; keep benchmark claims separate from theorem claims.
- Acceptance: full Lean build, declared axiom/trust audit, exact-head CI, documented assumptions and independent review.

## P1 — mathematical and certification interfaces

### CONS-P1-01 — Freeze structural mathematical ownership map
- Repositories: Parametric-FFD, MovingSpace, GHRS-SCALE, KInverse, ParametricCert, AG-FEM-Solver.
- PRs: [Parametric-FFD #19](https://github.com/Mujshanan/Parametric-FFD/pull/19), [KInverse #1](https://github.com/Mujshanan/KInverse/pull/1), [KInverse #2](https://github.com/Mujshanan/KInverse/pull/2), [ParametricCert #1](https://github.com/Mujshanan/ParametricCert/pull/1), [AG-FEM-Solver #7](https://github.com/Mujshanan/AG-FEM-Solver/pull/7), [AG-FEM-Solver #8](https://github.com/Mujshanan/AG-FEM-Solver/pull/8), [MovingSpace #63–#70](https://github.com/Mujshanan/MovingSpace/pulls).
- Acceptance: one ownership map; theorem/API assumptions explicit; solver and theory interfaces versioned; duplicate implementations classified.

### CONS-P1-02 — Complete history-first CDP vertical slice
- Repositories: Structural-Certificate-Lifecycle, CAL, Tessera.
- PRs: [Structural-Certificate-Lifecycle #1](https://github.com/Mujshanan/Structural-Certificate-Lifecycle/pull/1), [#2](https://github.com/Mujshanan/Structural-Certificate-Lifecycle/pull/2), [#3](https://github.com/Mujshanan/Structural-Certificate-Lifecycle/pull/3), [#4](https://github.com/Mujshanan/Structural-Certificate-Lifecycle/pull/4), [#5](https://github.com/Mujshanan/Structural-Certificate-Lifecycle/pull/5), [#6](https://github.com/Mujshanan/Structural-Certificate-Lifecycle/pull/6), [#7](https://github.com/Mujshanan/Structural-Certificate-Lifecycle/pull/7), [#8](https://github.com/Mujshanan/Structural-Certificate-Lifecycle/pull/8), [#9](https://github.com/Mujshanan/Structural-Certificate-Lifecycle/pull/9).
- Actions: order normative contracts, benchmark specification, Python exact evaluator, Lean theorem and lifecycle/withdrawal tests; keep P0–P3 multiparametric optimization as a distinct contract.
- Acceptance: exact evaluator fixtures; Lean theorem compiles; history projection and selective withdrawal tests; no claim of certification until CAL integration validates evidence.

### CONS-P1-03 — Freeze GATTS–CAP–CAL protocol
- Repositories: GATTS, CAP, CAL, Contracta.
- PRs: [GATTS #1](https://github.com/Mujshanan/GATTS/pull/1), [#2](https://github.com/Mujshanan/GATTS/pull/2), [#3](https://github.com/Mujshanan/GATTS/pull/3), [#4](https://github.com/Mujshanan/GATTS/pull/4), [#7](https://github.com/Mujshanan/GATTS/pull/7), [#8](https://github.com/Mujshanan/GATTS/pull/8), [#9](https://github.com/Mujshanan/GATTS/pull/9), [CAP #1](https://github.com/Mujshanan/CAP/pull/1), [CAP #2](https://github.com/Mujshanan/CAP/pull/2), [CAP #3](https://github.com/Mujshanan/CAP/pull/3), [CAL #43](https://github.com/Mujshanan/CAL/pull/43).
- Actions: GATTS proposes/selects actions; CAP constructs/checks proofs; CAL adjudicates evidence and policy; align JSON envelope schemas and version ownership.
- Acceptance: schema conformance fixtures; proof trust-base metadata; no GATTS self-certification; CAL independent decision tests.

### CONS-P1-04 — Enforce Contracta v1 baseline
- Repository: Contracta.
- PRs: [#1](https://github.com/Mujshanan/Contracta/pull/1), [#2](https://github.com/Mujshanan/Contracta/pull/2), [#3](https://github.com/Mujshanan/Contracta/pull/3), [#4](https://github.com/Mujshanan/Contracta/pull/4), [#5](https://github.com/Mujshanan/Contracta/pull/5).
- Actions: preserve the user's standalone v1 direction; do not promote V2 branches/PRs as baseline; reconcile security review findings against v1 grammar/runtime; isolate optional anchor-provider extensions.
- Acceptance: frozen v1 grammar and semantics; v1 conformance suite; explicit disposition of v2 PRs; no breaking semantic drift.

## P2 — product and research integration

### CONS-P2-01 — First integrated engineering vertical slice
- Repositories: Tessera, structural-engineering-dataset, AG-FEM-Solver, CAL, GHRS-SCALE.
- Candidate PRs: [Tessera #28](https://github.com/Mujshanan/Tessera/pull/28), [Tessera #68](https://github.com/Mujshanan/Tessera/pull/68), [dataset #3](https://github.com/Mujshanan/structural-engineering-dataset/pull/3), [dataset #2](https://github.com/Mujshanan/structural-engineering-dataset/pull/2).
- Acceptance: one reproducible three-member truss workflow from input to solver result, independent check, CAL evidence verdict and revision-bound report.

### CONS-P2-02 — Adaptive proposer integration
- Repositories: Tessera, GATTS, CAP, CAL.
- PRs: [Tessera #93](https://github.com/Mujshanan/Tessera/pull/93), [GATTS #7–#9](https://github.com/Mujshanan/GATTS/pulls), [CAP #3](https://github.com/Mujshanan/CAP/pull/3).
- Actions: keep TAPE as candidate proposal architecture; define GATTS action-selection boundary; ensure proposals cannot mutate trusted evidence or authorize their own claims.
- Acceptance: bounded proposal schema, deterministic audit log, adversarial proposer tests, CAL decision independent of proposer output.

### CONS-P2-03 — Clarify Curia and RMC
- Repositories: Curia, RMC, CAL, CAP.
- PRs: [Curia #1](https://github.com/Mujshanan/Curia/pull/1), [RMC #4–#8](https://github.com/Mujshanan/RMC/pulls).
- Actions: define unique authority/input/output and claim domain; do not create duplicate CAL verdict or CAP proof-checking functions; keep finite-grid numerical claims distinct from continuum claims.
- Acceptance: signed-off charter and explicit non-overlap matrix before production integration.

## P3 / hold — supporting and independent projects

- [STR-Workflow #2](https://github.com/Mujshanan/STR-Workflow/pull/2): review course lesson structures; link controlled procedures into Tessera only where useful.
- [mathblocks #1–#5](https://github.com/Mujshanan/mathblocks/pulls): finish staged release chain; keep UI library optional.
- [marimo #1](https://github.com/Mujshanan/marimo/pull/1): establish upstream/fork maintenance policy before additional divergence.
- [NS-3D-Research #1–#17](https://github.com/Mujshanan/NS-3D-Research/pulls): preserve independent research; reconcile the GATTS-CMI PRs (#16–#17) against the decision to keep fluid research independent before treating them as structural-framework dependencies.
- [cogito-ergo-mutor #1–#4](https://github.com/Mujshanan/cogito-ergo-mutor/pulls): frozen by prior direction; do not advance or schedule these PRs without explicit reactivation.
- CalcpadCE: no open PRs returned in the current listing; define adapter only after Tessera vertical slice.

## PR reconciliation rules

1. Do not merge a PR because it appears in this backlog. Inspect diff, base/head, exact-head CI, dependencies and comments first.
2. Where multiple PRs implement the same path, choose one canonical chain and mark the others superseded only after verifying their unique changes are preserved.
3. Respect branch dependencies. Merge the base/foundation PR before dependent PRs; do not rebase dependent branches blindly.
4. Preserve open PRs and branches until their content has been reviewed. No automatic closure is authorized by this document.
5. Update this backlog with the chosen action: merge, rebase, split, hold, supersede or close—with rationale and evidence.
6. Record exact-head CI separately from Lean proof status, independent review, security review and engineering validation.

## First execution order

1. CONS-P0-01 and CONS-P0-02: CAL ownership and revision-transfer integrity.
2. CONS-P0-03: shared fixtures and Python/Rust parity.
3. CONS-P0-04 and CONS-P0-05: Tessera project/revision and graph-runtime consolidation.
4. CONS-P0-06: GHRS-SCALE formal gate.
5. CONS-P1-02 and CONS-P1-03: CDP and GATTS/CAP/CAL interfaces.
6. CONS-P1-01 and CONS-P1-04: mathematical ownership and Contracta v1.
7. Only then expand TAPE and broad engineering adapters.

## Evidence and status tracking

Each task should track: not started; in progress; blocked; ready for review; accepted. Add links to exact PR heads, workflow runs, fixtures, theorem declarations and review records. Do not assign percentage completion without a denominator and evidence.

## P0 PR source/CI audit — batch 1 (2026-12-20)

Scope: exact diffs, PR base/head metadata, exact-head GitHub Actions runs, failed-job logs, and review threads for the selected CAL, Tessera, MovingSpace and GHRS-SCALE P0 PRs. This is a targeted audit, not a review of every open PR or every production path. All selected PRs currently have no submitted reviews or inline review threads. No PR was merged, closed, rebased or modified.

| Repository / PR | Exact-head evidence | Audit disposition |
|---|---|---|
| CAL #44 — CRT conformance / sidecar | Python CRT vectors, Rust CRT, Lean CRT, and ledger-adapter jobs passed. Rootless-Podman integration failed at container creation: Podman reported that at least one UID or GID mapping must be supplied for the private user namespace. | **Blocked.** Fix and rerun the real sandbox integration; do not skip it. This is the security-boundary test, not a cosmetic CI issue. PR is stacked on CAL #10's `feature/cal-verify-formal-002` base; resolve that dependency before mainline integration. |
| CAL #50 — CPC-STRUCT fixtures | CAL-VERIFY-001 and CI passed. | **Candidate for review, not domain verification.** The 24 matched fixtures and hashes are consumed by Python/Rust tests, but tests validate fixture structure, pairs, verdict/lifecycle oracle consistency and digest integrity—not physical, numerical, optimality or economic verifiers. |
| CAL #48 — freeze/release binding | Exact-head CI passed. | **Prototype only.** The implementation uses `cal-python-json-v1`, accepts caller-supplied anchor status/current sequence, and depends on truthful caller-supplied measurements. Standardize cross-language canonicalization and independently obtain/verify anchor and monotonic sequence before production use. |
| CAL #46 — Rust verdict-core / Aeneas pilot | General CI, Rust shared-fixture workflow and Aeneas translation smoke workflow passed. | **Research pilot.** Successful translation smoke is not a proof that the generated Lean is compiled/checked or equivalent to the Rust implementation. Keep separate from the operational CAL verifier until translation output, equivalence obligations and exact trusted boundary are independently checked. |
| Tessera #86 — project container | Exact-head Python tests passed. | **Prototype candidate.** Round-trip identity, artifact tamper and unsafe path cases are useful. Format remains a proposal; signatures, migrations, crash recovery, collaboration and production resource limits are not yet defined. |
| Tessera #87 — foundation pack | Exact-head Python tests passed. | **Documentation only.** Keep subordinate to the chosen T01/T02 format and revision model; no independent implementation promotion. |
| Tessera #88 — T01 manifest/lockfile validation | No workflow run returned for this exact head SHA. | **Validation missing.** Strict parser/schema checks are useful, but obtain reproducible exact-head CI before acceptance. |
| Tessera #89 — T02 revision/envelope binding | No workflow run returned for this exact head SHA. | **Validation missing / scope limited.** Correctly adapts the existing revision store rather than creating a second VCS. Current adapter validates a linear history, not a revision DAG/branches; it does not make database rows immutable or add signatures/external anchoring. Add exact-head CI and branch-aware tests before acceptance. |
| MovingSpace #71 — CAL sidecar integration | Exact-head Python and general test workflows passed. | **Integration branch only.** Preserve the CAL/MovingSpace ownership boundary; review this as a dependency base for #74, not as evidence that CAL is owned by MovingSpace. |
| MovingSpace #74 — CRT transfer guard | Exact-head CAL Python tests passed. | **Blocked for production.** This branch adds CAL implementation modules under MovingSpace `src/cal/`, which conflicts with CAL being the canonical assurance repository. Extract/replace with a pinned CAL package or contract before accepting. Python-only success does not establish Rust/Lean parity; the PR itself documents outstanding key custody, external anchoring, ledger immutability and production release-path integration. |
| MovingSpace #80 — TrustLedger acceptance | Python tests passed; Lean verification failed. | **Blocked.** Lean acceptance commands resolve unqualified `pureThm`, `gapThm` and `compilerThm` as root constants, although the declarations are namespaced under `TrustLedgerAcceptance`. Fix namespace-aware name resolution and rerun the exact-head Lean build. Reassess whether this trust-ledger tooling belongs in MovingSpace's mathematical research repository. |
| GHRS-SCALE #6 — partition-tree repair and axiom audit | Exact-head Lean CI passed, including the custom partition-tree axiom audit. The audit accepted only the declared `propext` dependency for the audited declarations. | **Candidate for formal-build integration.** This establishes compilation and the scope of the custom axiom audit only; it is not independent mathematical review or structural engineering validation. |

### Dependency and sequencing corrections

1. CAL #44 is stacked on CAL #10; do not treat #44 as a mainline-ready independent PR.
2. Tessera's project/revision chain is #86 → #88 → #89. Keep the dependency order; #88 and #89 still need exact-head CI.
3. MovingSpace #74 is stacked on #71. Preserve the stack only if the CAL implementation is extracted from MovingSpace and replaced by the pinned CAL interface.
4. GHRS-SCALE #6 can be reviewed independently from the blocked MovingSpace TrustLedger work.
5. Empty review-thread results mean there is no submitted GitHub review evidence for these selected PRs; they do not mean the diffs have been approved.

### Next corrective actions

- [ ] CAL #44: repair private-user-namespace UID/GID mapping in the sandbox runner; rerun the real Podman integration and retain the fail-closed policy.
- [ ] CAL #44: verify dependency PR #10 and its exact-head status before deciding the stacked integration sequence.
- [ ] CAL #48: define an independently verified anchor interface and a cross-language canonicalization profile before production use.
- [ ] Tessera #88/#89: trigger or otherwise obtain exact-head CI; add DAG/branch and immutable-revision-store acceptance tests.
- [ ] MovingSpace #74: remove duplicated CAL implementation ownership from MovingSpace; consume a pinned CAL release/interface.
- [ ] MovingSpace #80: repair namespace-aware Lean name resolution; decide repository ownership of TrustLedger.
- [ ] Request/perform independent reviews for the selected PRs after the above blockers are resolved.

Audit rule: passing CI is recorded separately from mathematical proof, runtime security, independent review, engineering validation and release readiness. No validation status is promoted by this audit.


## P0 corrective execution — CAL #44 Podman namespace fix (2026-12-20)

The first corrective action has been applied to the existing CAL #44 draft branch `feature/cal-crt-conformance-003`:

- Replaced explicit `--userns=private` with `--userns=auto` in the rootless Podman launcher. Podman 5.4.2 rejects the explicit private mode when no UID/GID mappings are passed; automatic mode allocates mappings from the runner's configured subordinate UID/GID ranges.
- Podman normalizes an auto-created namespace to `HostConfig.UsernsMode=private` in inspect. The launcher therefore requires the requested `--userns=auto` mode and independently checks that the inspected `IDMappings.UidMap` and `IDMappings.GidMap` are both non-empty.
- Updated unit fixtures and policy-argument assertions to require `auto`.
- New source commit: `bd6e2bdfa82e929a86bf8775440ab3b6b4d88197`; test commit / current PR head: `f998bdfd5b65d07538a726ea0fae06e2a2edef6c`.
- [CAL #44](https://github.com/Mujshanan/CAL/pull/44) remains draft. Exact-head CAL-CRT-parity run [#132](https://github.com/Mujshanan/CAL/actions/runs/50683931982), CAL-VERIFY-001 [#156](https://github.com/Mujshanan/CAL/actions/runs/50683932034), and general CI [#1059](https://github.com/Mujshanan/CAL/actions/runs/50683932005) were queued/in progress at audit time.

**Status: in progress, not accepted.** The critical rootless-Podman integration test must pass on the updated head; if it fails, inspect its exact logs and correct the underlying runtime configuration. This change does not close the separate CAL #10 dependency, independent security review, release anchoring, or production deployment gates.


## P0 corrective execution — second exact-head results (2026-12-20)

### CAL #44 follow-up

The first `--userns=auto` change allowed Podman to create the container, but the first post-change integration run failed at effective-policy inspection. Podman reports the created namespace as `HostConfig.UsernsMode=private` and exposes the actual maps under `HostConfig.IDMappings`; checking for the literal string `auto` was incorrect. This is a runtime-inspection normalization, not permission to accept an unmapped namespace.

The launcher now:
- requests `--userns=auto`;
- accepts Podman's normalized `UsernsMode=private` only when both `IDMappings.UidMap` and `IDMappings.GidMap` are non-empty;
- fails closed if either mapping is absent;
- includes a unit negative case for empty effective maps.

Current CAL #44 head: `9d422ca7498a4de83beec379846a9beb703bde1c`. Exact-head runs #133 (CAL-CRT-parity), #157 (CAL-VERIFY-001), and #1062 (general CI) were in progress at the latest check. The previous head's CI passed except for the now-corrected inspection mismatch; the new head still needs a green real Podman integration.

### MovingSpace #80 Lean acceptance fix

Updated [MovingSpace #80](https://github.com/Mujshanan/MovingSpace/pull/80) to use fully qualified theorem names in the TrustLedger acceptance commands. The command elaborator received raw identifiers and attempted to resolve `pureThm`, `gapThm`, and `compilerThm` at the root namespace; qualifying them as `TrustLedgerAcceptance.*` fixes the actual lookup failure without weakening the acceptance checks.

- New head: `2f7dbaad01a6c1a079f6e6f99aefb63302836262`.
- Lean 4 verification run #166: passed.
- Tests run #167: passed.

This verifies the acceptance harness compiles and its expected verdict cases execute. It does not certify the underlying trust-ledger design or remove the deliberately open-gap fixture. PR #80 remains open; no merge action taken.


## P0 corrective execution — Tessera T01/T02 CI activation (2026-12-20)

The absence of exact-head CI for Tessera #88/#89 was caused by `.github/workflows/tests.yml` filtering `pull_request.branches` to a fixed list that omitted the actual stacked target branches (`feat/tessera-project-container-ci-fix` for #88 and `t01/project-format-schema-validation` for #89). The push branch list also omitted the feature branches.

Updated the workflow branch filters on the three linked branches so the test workflow covers `feat/tessera-project-container-ci-fix`, `t01/**`, and `t02/**` for both push and pull-request events. This keeps the chain's CI definition consistent across the base/head stack and avoids changing the PR target branches.

Exact-head results:
- Tessera #86 head `272fc896f36c52514e69fec51f32ec48313ac2ee`: Python tests run #1670 passed; push run #1668 passed.
- Tessera #88 head `3f18fcf901002c185149b2716bdec1d55dedfa42`: Python tests run #1672 passed; push run #1669 passed.
- Tessera #89 head `71acfd9f5bf4016c22f9c335829db6c7b30eb77f`: Python tests run #1673 passed; push run #1671 passed.

This is test-workflow activation and passing regression evidence; it does not by itself establish schema completeness, revision-DAG support, cryptographic authenticity, or production readiness. All three PRs remain open/draft and unmerged.

### CAL #44 diagnostic follow-up

The effective-policy mismatch persisted after switching to `--userns=auto` and checking the actual UID/GID mappings. A diagnostic-only commit now reports which effective policy predicates fail, while retaining the stable fail-closed rejection code. Current head `47ad524f86438e4a2cf4c6ae630417d63a155696`; exact-head runs #134, #158 and #1064 were in progress. This diagnostic is not a policy relaxation; wait for the real Podman job output before changing any further acceptance condition.


### MovingSpace #74 ownership review comment

Added an account-wide consolidation comment to [MovingSpace #74](https://github.com/Mujshanan/MovingSpace/pull/74): retain draft status; move authoritative CRT transfer implementation and operational tests to CAL (or consume a pinned CAL release), keep MovingSpace-specific mathematics/research fixtures under a distinct namespace, and replace duplicate CAL engine/ledger/governance paths with a narrow consumer/conformance adapter. This is an explicit ownership blocker, not a rejection of the current Python tests. No files or PR state were changed in #74.


### CAL #44 sandbox-policy inspection correction — current head

The Podman diagnostic from run #134 identified three failed inspection assumptions: rootless Podman left `HostConfig.UsernsMode` empty while exposing non-empty UID/GID mappings; `CapDrop` did not serialize the literal `ALL`; and `HostConfig.Ulimits` did not reflect the requested rlimits. The launcher has been updated without weakening the runtime policy:

- accepts the rootless inspect representation `UsernsMode` empty or `private`, while still requiring non-empty effective UID and GID maps;
- checks `EffectiveCaps` and `BoundingCaps` are empty in the inspect payload;
- verifies `CapEff` and `CapBnd` are zero from inside the exact image;
- verifies `/proc/self/limits` reports the requested nofile (64/64) and fsize (16777216/16777216) limits from inside the same sandbox;
- adds unit tests for successful and fail-closed runtime capability/rlimit checks.

Current CAL #44 head: `adee0373956f39983bd7321ba420c452748f57a4`. Exact-head CAL-CRT-parity run #137, CAL-VERIFY-001 #161 and general CI #1070 were queued at the latest check. This correction remains unaccepted until the real rootless Podman integration passes and the other exact-head checks finish. No merge or security approval has been made.


### CAL #44 rootless integration — protocol assertion correction (2026-12-20)

The next real rootless Podman run passed the launcher’s effective-policy inspection and in-sandbox capability/rlimit checks, then reached the verifier. The integration test failed afterward because it expected host/container telemetry fields (`uid`, `gid`, `cap_eff`, mount/network flags) in the verifier JSON. The verifier protocol intentionally returns only `{verdict, reason, evidence}`; those runtime properties are enforced independently before dispatch. Updated the integration test to assert the actual decision envelope for its deliberately incomplete request (`ABSTAIN`, `INVALID_OR_INCOMPLETE_EVIDENCE`, empty evidence), rather than inventing telemetry fields in the verifier API.

Current CAL #44 head: `99e42c98a4d274aee083ba53060a02365038a7b9`. Exact-head CAL-CRT-parity #140: Python vectors and Rust passed; rootless Podman integration and Lean were still running at last check; ledger adapter was still running. CAL-VERIFY-001 #164 and general CI #1076 were still running. The prior rootless run's policy gate did pass, but the corrected integration assertion has not yet been validated on a completed exact-head run. CAL #44 remains unaccepted and unmerged.


### CAL #44 exact-head validation update — rootless gate passed (2026-12-20)

On head `99e42c98a4d274aee083ba53060a02365038a7b9`, the corrected real rootless Podman integration passed: workflow #140, job `rootless-podman-integration` #156398263526. The run built the pinned verifier image, configured subordinate UID/GID mappings and cgroup v2, and completed the real enforcement test successfully.

Also passed on the same head:
- Python CRT vectors #156398263435;
- Rust CRT #156398263364;
- CRT ledger adapter #156398263145;
- Python/Rust parity #156398262906;
- CAL general CI Python 3.11 #156398262968, Python 3.12 #156398263006, and Tessera sidecar compatibility #156398262668;
- CAL-VERIFY-001 parity job #156398262906.

Lean CRT job #156398263442 was still in progress at the latest check. Therefore the rootless sandbox blocker is resolved for this exact head, but CAL #44 remains unaccepted pending Lean completion and review of the complete PR contract; no merge or security certification is implied.


### CAL / MovingSpace ownership split — actionable disposition (2026-12-20)

Created [CAL #51](https://github.com/Mujshanan/CAL/issues/51) to port the signed authorization boundary from MovingSpace #74 into CAL. Scope: Ed25519 authorization-event signing/verification, pre-dispatch checks, external-assurance admission and recovery validation, signature-aware ledger closure, adversarial tests and CAL-014 documentation.

Added an explicit file-level disposition comment to [MovingSpace #74](https://github.com/Mujshanan/MovingSpace/pull/74):
- Port `src/cal/governance.py`, `src/cal/engine.py`, `src/cal/external_assurance.py`, required ledger authorization-hash changes, tests and CAL-014 docs into CAL under issue #51.
- Do not port `src/cal/revision_transfer.py`, its tests, or the generic `EvidenceLedger.append_once` path as competing Python CRT/ledger implementations. CAL #44 owns the Rust CRT verifier, conformance vectors, Podman boundary and CRT-specific replay guard.
- Keep MovingSpace #74 draft; retain mathematical moving-space/sensitivity research there and remove/relocate the duplicate operational `src/cal/` package only after the CAL port is reviewed and validated.

No code was moved between repositories in this step. The ownership decision and porting issue are now explicit; implementation remains open.


### CAL #44 all exact-head workflows passed (2026-12-20)

Final exact-head validation for `99e42c98a4d274aee083ba53060a02365038a7b9` is green:
- CAL-CRT-parity #140: passed, including Python CRT vectors, Rust CRT, Lean CRT, ledger adapter and real rootless Podman integration;
- CAL-VERIFY-001 #164: passed;
- general CI #1076: passed, including Python 3.11, Python 3.12 and Tessera sidecar compatibility.

This closes the identified P0 rootless-sandbox validation blocker on this PR head. It does not itself approve merge or certify production deployment/key custody. CAL #44 remains draft pending full PR review and explicit merge authorization.


### CAL signed authorization port — staged in CAL and Tessera (2026-12-20)

Created [CAL #52](https://github.com/Mujshanan/CAL/pull/52), tracked by [CAL #51](https://github.com/Mujshanan/CAL/issues/51), stacked on the validated CAL #44 CRT branch. The port now covers:
- Ed25519-signed authorization events with an explicit independently supplied public-key trust map;
- CALEngine pre-dispatch signature and binding verification;
- external-assurance admission and persisted-history signature revalidation;
- atomic authorization sequence/replay checks; generic ledger append cannot create `cal.authorization`;
- signed override context binding: task input, evidence hash, original verdict, reason, principal, action and scope; generic ledger append cannot create `cal.override`;
- run-closure verification with required authority trust pins;
- fail-closed rejection of unsigned legacy authorization history.

Created [Tessera #94](https://github.com/Mujshanan/Tessera/pull/94) as the consumer update. It provisions the private key to the isolated sidecar through the child process environment (not the JSON config/request), carries the public-key pin in host configuration, and switches the optional CAL dependency from MovingSpace to the canonical CAL repository. The branch is temporarily pinned to CAL #52 for stacked integration validation.

**Exact-head validation for CAL #52 head `836db2fffd087752948c8097b4cbb2b1df86b9af`:**
- General Python 3.11 and 3.12: 216 passed, 6 skipped on each; lint passed.
- Tessera sidecar compatibility: passed.
- Signed authorization/override tests on Python 3.11 and 3.12: passed.
- Rootless Podman integration: passed.
- Rust CRT, Python CRT vectors and CRT ledger adapter: passed.
- Lean CRT verification was still running at the latest check.

**Tessera #94 head `f1af4b0202f866010ae9026356e66c4ee3371fe2`:** Python 3.12, Python 3.13 and IFC integration passed.

No PR was merged. CAL #52 and Tessera #94 remain draft. MovingSpace #74 remains draft; its duplicate operational `src/cal/` implementation has not been removed. Reconcile or retire #74 only after CAL #52 is fully validated and merge sequencing is explicitly approved. Production key custody, rotation/revocation, HSM integration and external ledger anchoring remain open deployment obligations.


### CAL #52 final exact-head gate closed (2026-12-20)

Final validation on `836db2fffd087752948c8097b4cbb2b1df86b9af` is fully green. CAL-CRT-parity #178 passed all jobs, including Lean CRT, Rust CRT, Python CRT vectors, CRT ledger adapter, signed authorization/override suites on Python 3.11 and 3.12, and real rootless Podman integration. General CI #1114 passed Python 3.11 and 3.12 full suites (216 passed, 6 skipped each), lint, and Tessera sidecar compatibility.

Updated [CAL #52](https://github.com/Mujshanan/CAL/pull/52) description with final results and [CAL #51](https://github.com/Mujshanan/CAL/issues/51) with acceptance status. [Tessera #94](https://github.com/Mujshanan/Tessera/pull/94) remains green on its exact head: Python 3.12, Python 3.13 and IFC integration passed. Both PRs remain draft and unmerged. CAL #52 is stacked on CAL #44; the MovingSpace #74 duplicate implementation remains untouched pending explicit merge sequencing.


### CAL mainline lineage reconciliation — integration blocker found (2026-12-20)

A follow-up ancestry review found that the green CAL feature stack is not yet a clean mainline integration:

- [CAL #10](https://github.com/Mujshanan/CAL/pull/10) is currently `mergeable=false` / `dirty`. Its base `feature/cal-verify-formal-001` and head `feature/cal-verify-formal-002` are from a long-lived lineage diverged from current `main` (the formal-002 head compares as 232 commits ahead / 128 behind main).
- [CAL #44](https://github.com/Mujshanan/CAL/pull/44) is clean only against the #10 feature branch. It carries the validated CRT/conformance and rootless Podman patch set, but is not mainline-ready while its parent lineage is unresolved.
- [CAL #52](https://github.com/Mujshanan/CAL/pull/52) is green on its exact feature head but stacked on #44; treat it as a validated signed-authorization/override patch, not yet a clean mainline integration.
- [CAL #39](https://github.com/Mujshanan/CAL/pull/39) is a clean mainline Lean-only subset (six files; mergeable/clean). Its five Lean proof files match the corresponding files in the #10/#44/#52 stack. Its CI passed on the PR head, but current main has advanced two commits beyond its base, so rerun validation against current main before integration.
- The #10/#44 stack includes additional Rust CRT and shared-vector work not contained in #39. That work must be ported/reconciled separately; do not assume #39 subsumes #10.

**Recommended integration path (no merges performed):**
1. Use current CAL main (`dc5d26538261b38ac0868270165510ddc7c1ee76`) as the clean integration base.
2. Revalidate/refresh the #39 Lean-only candidate against current main.
3. Build a new clean mainline candidate that reconciles the #10 Rust CRT/formal prerequisites, #44 CRT transfer/conformance patch and #52 signed authorization/override patch. Preserve current mainline source changes when reconciling workflow, README and package-export files; do not retarget #44 or #52 directly to main because their branch heads include unrelated inherited history.
4. Run full Python 3.11/3.12, Rust, shared fixtures, Lean, rootless Podman, ledger-adapter and sidecar tests on the clean candidate.
5. Only after CAL clean candidate passes, retarget Tessera #94's optional CAL dependency from `feat/cal-signed-authorization-boundary` to the approved CAL mainline branch/immutable commit and rerun Python 3.12/3.13, IFC and cross-repository sidecar tests.
6. Re-scope MovingSpace #74 after the CAL integration path is settled; do not merge its duplicate operational `src/cal/` package.

Comments documenting this blocker and sequencing were added to CAL #10, #39, #44, #52 and Tessera #94. All PRs remain open; no branches were merged, rebased, retargeted or closed. The prior green checks remain valid for their tested feature heads, not for a future clean mainline candidate.
