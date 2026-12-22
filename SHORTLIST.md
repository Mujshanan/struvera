# Repository Consolidation Shortlist

**As of:** 2026-12-22  
**Inventory:** 24 repositories visible under `Mujshanan`.  
**Decision:** Keep repositories independent. Prioritize interfaces and one executable vertical slice; do not create a monorepo.

## Tier 1 — Active consolidation core

These six repositories should receive the next coordinated engineering effort.

| Rank | Repository | Primary role | Next decisive milestone |
|---:|---|---|---|
| 1 | [Actus](https://github.com/Mujshanan/Actus) | Integration acceptance and end-to-end demonstration | TRUSS-001 clean-checkout execution with real CAL disposition |
| 2 | [Tessera](https://github.com/Mujshanan/Tessera) | Project/revision identity, workflow orchestration, adapters and deliverables | Complete CAL-governed TRUSS-001 without local assurance fallback |
| 3 | [CAL](https://github.com/Mujshanan/CAL) | Independent admission, verification, evidence integrity and PASS/FAIL/ABSTAIN | Close revision-transfer exceptions and cross-runtime adversarial conformance |
| 4 | [struvera](https://github.com/Mujshanan/struvera) | Ecosystem contract map and structural-engineering integration specifications | Publish owned, versioned interfaces and dependency graph |
| 5 | [GHRS-SCALE](https://github.com/Mujshanan/GHRS-SCALE) | Formal admissibility, enclosure and refinement controller | Exact-head Lean build/axiom audit and executable conformance vectors |
| 6 | [MovingSpace](https://github.com/Mujshanan/MovingSpace) | Moving-FE and sensitivity research; separately governed implementation history | Resolve CAL ownership/interface history and complete sensitivity verification milestones |

**Execution order:** Actus acceptance is the integration target; Tessera and CAL are the critical runtime providers. Struvera coordinates contracts. GHRS-SCALE and MovingSpace supply distinct mathematical capabilities and should not block the first TRUSS-001 slice unless that slice explicitly needs them.

## Tier 2 — Enabling projects; activate by dependency

| Repository | Why retained | Activation gate |
|---|---|---|
| [Contracta](https://github.com/Mujshanan/Contracta) | Versioned contract DSL and cross-runtime evidence IR | Core v1 compatibility; 1.10 remains draft until Python/Lean parity and proof-artifact verification |
| [Structural-Certificate-Lifecycle](https://github.com/Mujshanan/Structural-Certificate-Lifecycle) | Certificate persistence, withdrawal and restoration theory | Exact-head Lean proofs and bounded structural benchmark |
| [Parametric-FFD](https://github.com/Mujshanan/Parametric-FFD) | Geometry parameterization and AG-DDC-RG research | Reproducible benchmarks and stable geometry/sensitivity interfaces |
| [AG-FEM-Solver](https://github.com/Mujshanan/AG-FEM-Solver) | Parametric FEM solver implementation | Source/capability audit and independent numerical validation |
| [ParametricCert](https://github.com/Mujshanan/ParametricCert) | Optimization and sensitivity certificates | Formal claim taxonomy and independently checked certificate core |
| [CAP](https://github.com/Mujshanan/CAP) | Computer-assisted proof evidence | Pinned Lean certificate core and explicit trusted computing base |
| [GATTS](https://github.com/Mujshanan/GATTS) | Adaptive compute allocation and evidence-driven action selection | Migration integrity and stable CAP/CAL interfaces |
| [KInverse](https://github.com/Mujshanan/KInverse) | Constitutive, stability, identifiability and inverse robustness theory | Complete foundational Lean proofs, not just compiling scaffolds |

## Tier 3 — Maintain independently; no immediate integration work

| Repository | Disposition |
|---|---|
| [structural-engineering-dataset](https://github.com/Mujshanan/structural-engineering-dataset) | Maintain as provenance-controlled source data; publish only pinned fixtures to consumers |
| [STR-Workflow](https://github.com/Mujshanan/STR-Workflow) | Maintain as education/training content; keep teaching examples distinct from production design rules |
| [CalcpadCE](https://github.com/Mujshanan/CalcpadCE) | Maintain fork governance and upstream/license compatibility; optional calculation tool |
| [mathblocks](https://github.com/Mujshanan/mathblocks) | Continue as standalone widget library; optional Marimo integration |
| [marimo](https://github.com/Mujshanan/marimo) | Decide fork/mirror/experiment purpose; not a platform dependency |
| [NS-3D-Research](https://github.com/Mujshanan/NS-3D-Research) | Continue independent reconstruction-first research; no structural-platform dependency |
| [Um-Tieor](https://github.com/Mujshanan/Um-Tieor) | Continue independent geotechnical, groundwater, GIS and archaeology study |
| [Curia](https://github.com/Mujshanan/Curia) | Recover precise scope and trust model before assigning integration |
| [RMC](https://github.com/Mujshanan/RMC) | Recover full project identity and purpose; README is currently insufficient |
| [cogito-ergo-mutor](https://github.com/Mujshanan/cogito-ergo-mutor) | Frozen by explicit decision; archival documentation only, no scheduled development |

## Consolidation rules

1. No repository merge or monorepo conversion.
2. Every dependency must have an owner, version, schema and conformance test.
3. Distinguish merged-main evidence from open PRs, drafts and local experiments.
4. CAL alone owns authoritative assurance verdicts; PASS is claim- and scope-bound.
5. AI/ML proposes; engineering solvers calculate; independent checks challenge; engineers retain final approval.
6. Do not expand templates, agents or adapters until the Tier 1 TRUSS-001 acceptance gate passes.
7. Review this shortlist only when a milestone changes or a dependency becomes necessary.

## Next coordinated milestone

**ACTUS-TRUSS-001 — First Reproducible Certified Execution**

A clean checkout must run a bounded three-member 2D truss, execute a production solver and independent reference, bind all evidence to an immutable revision, obtain a real CAL PASS/FAIL/ABSTAIN disposition, reject stale or altered evidence, and produce an engineer-review package. Engineer approval remains separate.
