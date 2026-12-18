# Architecture

## 1. Design rule

**One framework, shared contracts, domain-specific algorithms.**

Struvera modules exchange versioned engineering states and typed results. They must not collapse analysis validity, code compliance, optimization, detailing, and verification into one undifferentiated Boolean.

## 2. Modules

### Core
Canonical identifiers, units, parameter domains, state/revision identity, typed outcomes, provenance references, and schema compatibility.

### Knowledge
Code provisions, material and section data, source references, applicability guards, interpretation records, and edition-specific implementations.

### Analysis
Structural idealizations and analysis methods: load effects, internal forces, displacements, stability approximations, and method-specific validity contracts. External solvers are adapters, not hidden sources of truth.

### Design
Design variables, typed constraint composition, feasible-space construction, optimization, sensitivity, critical-region discovery, and solution-atlas data structures.

### Detailing
Discrete reinforcement/connection layouts, spacing, anchorage, development, geometric fit, fabrication/erection restrictions, and practical alternatives.

### Evidence
Evidence manifests, deterministic checking interfaces, certificate claims, invalidation rules, coverage records, and PASS / FAIL / ABSTAIN semantics.

## 3. Canonical state

A canonical engineering state should minimally bind:
- project ID and immutable revision ID;
- state/configuration ID;
- code family and exact edition;
- structural system and element type;
- analysis method and version;
- materials and catalogue versions;
- parameter values and units;
- design and detailing configuration;
- policy and constraint-set version.

No result may be reused across a changed input without an explicit dependency check and justified reuse/reverification decision.

## 4. Typed interface flow

1. Knowledge resolves applicable units and records unresolved interpretation questions.
2. Analysis checks method applicability before computing and returns outputs with method/version and validity metadata.
3. Design consumes analysis outputs and applicable code units to construct feasible sets and candidates.
4. Detailing maps candidates into discrete arrangements and evaluates detailing/constructibility predicates.
5. Evidence checks requested claims against immutable inputs and source evidence.

A downstream module may reject or abstain on upstream output. Upstream success does not automatically imply downstream success.

## 5. Shared result envelope

A conceptual result envelope contains:
- subject: canonical state identity;
- producer: module, implementation version, and method;
- inputs: content-addressed dependency references;
- scope: parameter and validity domain;
- outcome: typed result;
- claims: explicit propositions being asserted;
- evidence: reproducible records or certificate references;
- limitations: unresolved assumptions and exclusions.

Schemas will be added only after field semantics and compatibility rules are agreed.

## 6. Cross-cutting rules

- Code edition, method version, catalogue version, and project revision are explicit dependencies.
- Guards are evaluated before method execution.
- Unknown is never treated as false or true without an explicit policy rule.
- Aggregates retain their leaf checks and provenance.
- Candidate generation is separated from independent verification.
- External solver output is evidence input, not proof by itself.
- ML may rank or propose candidates; it cannot issue certification outcomes.
- Missing or stale dependencies invalidate claims or force abstention.

## 7. Relationship to adjacent projects

- **Tessera** orchestrates project workflows, revisions, artifacts, and adapters.
- **CAL / MovingSpace** provides an independent deterministic verification boundary.
- **Struvera** supplies structural-engineering representations, analysis/design/detailing models, solution-space algorithms, and evidence claims.

Struvera should integrate through pinned schemas and protocols. It should not absorb Tessera orchestration or duplicate CAL internals.
