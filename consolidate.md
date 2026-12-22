# Struvera — Consolidation Contract

## Ownership
Struvera owns the ecosystem-level structural-engineering contract map and mathematical/computational integration specifications. It is not a monorepo and does not own the implementation authority of participating repositories.

## Responsibility map
| Repository | Authority |
|---|---|
| Tessera | Project identity, workflow graphs, orchestration, adapters and deliverables |
| CAL | Independent admission, verification, evidence integrity and PASS/FAIL/ABSTAIN |
| MovingSpace | Moving finite-element spaces and sensitivity research |
| GHRS-SCALE | Formal enclosure, partition/refinement and controller proofs |
| Structural-Certificate-Lifecycle | Mechanical/design certificate history and lifecycle research |
| Contracta | Contract DSL and cross-runtime contract/evidence IR |
| CAP | Computer-assisted proof evidence |
| GATTS | Adaptive computational effort and evidence-driven action selection |
| Actus | Integration acceptance and TRUSS-001 vertical slice |
| Parametric-FFD / AG-FEM-Solver / ParametricCert | Geometry, solver and optimization research components |

## Rules
- Interfaces are explicit, versioned and hash-pinned.
- Each repository remains independently buildable and independently governed.
- No duplicated source-of-truth schemas or hidden direct dependencies.
- Cross-repository integration is tested through public contracts and fixtures.
- CAL verdict authority is never delegated to a proposer or solver.