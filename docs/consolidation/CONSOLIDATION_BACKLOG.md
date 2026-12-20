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