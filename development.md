# Struvera — Development Roadmap

## P0 — Contract inventory
- [ ] Inventory active schemas, APIs, theorem contracts and fixtures.
- [ ] Assign one owning repository to every interface.
- [ ] Mark each interface implemented, draft, deprecated or proposed.
- [ ] Publish dependency graph and version-pinning rules.

## P1 — Executable integration
- [ ] Define canonical project/revision/evidence envelope boundaries.
- [ ] Align Tessera↔CAL and Actus↔CAL contracts.
- [ ] Align Contracta/CAP/GATTS proof-evidence boundaries.
- [ ] Add contract conformance fixtures and compatibility tests.

## P1 — Structural vertical slice
- [ ] Use Actus TRUSS-001 as the first integration acceptance case.
- [ ] Keep solver calculations independent from assurance verification.
- [ ] Demonstrate revision-bound evidence invalidation and re-verification.

## P2 — Governance
- [ ] Publish release/compatibility matrix.
- [ ] Review dependency direction and eliminate circular coupling.
- [ ] Maintain an evidence-backed consolidation shortlist.

## Acceptance
Every cross-repository dependency has an owner, version, schema and test; no repository silently absorbs another's responsibility.