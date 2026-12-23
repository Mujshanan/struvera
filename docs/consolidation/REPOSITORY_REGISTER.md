# Account-wide repository register

Version: 1.0-draft  
Snapshot: 2026-12-20  
Account: Mujshanan  
Inventory: 22 repositories (GitHub account listing; all default branches reported as main; none archived at snapshot).

> This is a responsibility and consolidation register, not a repository-merger plan. GitHub remains canonical for code, tests, issues, pull requests, releases and accepted specifications. Proposed boundaries remain subject to source/CI validation.

## Operating rules

1. Keep repository identities separate unless a deliberate migration decision is approved.
2. Give every capability one canonical owner; consumers use pinned releases, schemas, fixtures or adapters.
3. Separate research theory, numerical implementation, orchestration, proof construction and independent assurance.
4. A green CI run is not a mathematical proof; a proof is not independent review; neither alone grants engineering certification.
5. Preserve fail-closed semantics: ABSTAIN takes precedence over FAIL, which takes precedence over PASS.
6. Do not publish completion percentages without named evidence and an explicit gate change.
7. Contracta v1 remains the selected baseline; V2 work is not adopted unless explicitly re-authorized.
8. cogito-ergo-mutor remains frozen unless explicitly reactivated.

## Repository register

| Repository | Workstream | Canonical responsibility | Disposition | Priority |
|---|---|---|---|---|
| [Tessera](https://github.com/Mujshanan/Tessera) | Product / orchestration | Project identity, workflow graph execution, adapters, agent execution and evidence handoff | Retain; primary product | P0 |
| [CAL](https://github.com/Mujshanan/CAL) | Assurance | Independent evidence admission, deterministic verification, trust policy and PASS/FAIL/ABSTAIN | Retain; canonical assurance implementation | P0 |
| [MovingSpace](https://github.com/Mujshanan/MovingSpace) | Mathematical research | Moving-domain/moving-Galerkin theory, sensitivity identities and producer implementations | Retain; independent from CAL | P0 |
| [GHRS-SCALE](https://github.com/Mujshanan/GHRS-SCALE) | Formal controller | Geometric admissibility, refinement and formal execution gates | Retain; formal gate owner | P0 |
| [Parametric-FFD](https://github.com/Mujshanan/Parametric-FFD) | Structural research | FFD geometry representation, parameterization and structural sensitivity research | Retain; research foundation | P0 |
| [KInverse](https://github.com/Mujshanan/KInverse) | Mathematical research | Constitutive tangent/coercivity, equilibrium linearization and identifiability theory | Retain; focused theory module | P1 |
| [AG-FEM-Solver](https://github.com/Mujshanan/AG-FEM-Solver) | Numerical computation | Validated FEM solver implementation and numerical bounds | Retain provisionally; clarify scope vs MovingSpace | P1 |
| [ParametricCert](https://github.com/Mujshanan/ParametricCert) | Formal optimization | General parametric optimization, KKT and optimality certificates | Retain; separate formal module | P1 |
| [Structural-Certificate-Lifecycle](https://github.com/Mujshanan/Structural-Certificate-Lifecycle) | Certification research | History-first CDP, certificate persistence, selective withdrawal and lifecycle theorems | Retain; theory/benchmark home | P0 |
| [GATTS](https://github.com/Mujshanan/GATTS) | Adaptive computation | Adaptive computational action selection and effort allocation | Retain; proposer/selector, not certifier | P1 |
| [CAP](https://github.com/Mujshanan/CAP) | Proof infrastructure | Proof construction/checking, Lean comparator and trust audits | Retain; proof support, not assurance authority | P1 |
| [Contracta](https://github.com/Mujshanan/Contracta) | Contract language | Standalone v1 contract grammar, semantics and runtime | Retain; v1 only as current baseline | P1 |
| [struvera](https://github.com/Mujshanan/struvera) | Framework / integration | Cross-domain structural engineering algorithms, typed constraints and integration architecture | Retain; framework and consolidation-document home | P1 |
| [structural-engineering-dataset](https://github.com/Mujshanan/structural-engineering-dataset) | Data / benchmarks | Versioned engineering datasets, model fixtures, benchmark provenance and licensing | Retain; canonical data source | P1 |
| [STR-Workflow](https://github.com/Mujshanan/STR-Workflow) | Engineering knowledge | Human-led structural procedures, learning material and reusable workflows | Retain; link into Tessera rather than duplicate runtime logic | P2 |
| [CalcpadCE](https://github.com/Mujshanan/CalcpadCE) | Supporting tool | Calculation worksheet authoring and presentation | Retain as optional external-tool integration | P3 |
| [mathblocks](https://github.com/Mujshanan/mathblocks) | Supporting library | Reusable mathematical UI components | Retain as optional library | P3 |
| [marimo](https://github.com/Mujshanan/marimo) | Supporting tool | Reactive Python notebooks / fork | Retain conditionally; document upstream and divergence policy | P3 |
| [RMC](https://github.com/Mujshanan/RMC) | Predictive computation | Research into predictive computation, certificate bridges and isolated execution | Retain provisionally; freeze scope and validation claims | P2 |
| [Curia](https://github.com/Mujshanan/Curia) | Governance research | Trusted resolution/adjudication concept | Hold for scope definition; no authority overlapping CAL | P2 |
| [NS-3D-Research](https://github.com/Mujshanan/NS-3D-Research) | Independent science | Navier–Stokes observation/reconstruction and predictive-sufficiency experiments | Retain independently; no structural product dependency | P2 |
| [cogito-ergo-mutor](https://github.com/Mujshanan/cogito-ergo-mutor) | Creative research | Scholarly manuscript and generative publishing experiment | Frozen; no scheduled consolidation work | Hold |

## Canonical capability ownership

| Capability | Owner | Consumers / boundary |
|---|---|---|
| Project/revision identity and workflow execution | Tessera | All engineering adapters; CAL receives immutable evidence packages |
| Independent assurance and verdict semantics | CAL | Tessera, solvers, proof tools and lifecycle producers |
| FFD geometry and parameterization | Parametric-FFD | GHRS-SCALE, MovingSpace, KInverse, ParametricCert |
| Geometric admissibility/refinement | GHRS-SCALE | Parametric-FFD supplies candidate geometry; solvers consume gate result |
| Moving-space sensitivity theory/producer | MovingSpace | AG-FEM-Solver and research workflows through pinned contracts |
| Constitutive tangent/coercivity theory | KInverse | Parametric-FFD and ParametricCert |
| Numerical FEM and validated bounds | AG-FEM-Solver | Tessera orchestrates; CAL independently evaluates evidence |
| General parametric optimization/KKT | ParametricCert | Parametric-FFD and struvera |
| History-first certification theory | Structural-Certificate-Lifecycle | CAL implements operational assurance boundary; no duplicate CAL runtime |
| Proof construction/checking | CAP | Proof artifacts passed to CAL |
| Contract language/runtime | Contracta v1 | CAP/CAL integration through versioned schemas |
| Adaptive computational action selection | GATTS | Tessera and solver workflows; cannot issue CAL verdicts |
| Engineering data/benchmarks | structural-engineering-dataset | Tessera, solvers, assurance and research |
| Engineering procedures/learning | STR-Workflow | Tessera links or imports controlled templates |

## Review status and evidence policy

All repository roles above are architectural dispositions, not claims that every source tree, branch or CI workflow has been audited. The inventory was checked against GitHub account metadata on 2026-12-20. Open PR summaries were inspected for the active consolidation workstreams; the PR backlog file records selected integration-critical PRs and their disposition.

Track these dimensions independently: ownership approved; interface frozen; implementation; tests/CI; formal proof; independent review; security/admission; release readiness. Keep unknown states explicit.

## Change log

- 2026-12-20: v1.0-draft. Reconciled the existing 21-repository Notion inventory with the live GitHub account listing; added Structural-Certificate-Lifecycle as repository 22. Updated canonical ownership and pointed to the dependency register and consolidation backlog.