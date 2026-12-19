# Roadmap

This roadmap separates research claims from implementation completion. Progress percentages are not assigned until measurable acceptance criteria and evidence exist.

## Gate 0 — Repository specification
- [x] Define framework scope and module boundaries.
- [x] State the generalized engineering problem.
- [x] Record theorem assumptions and known limitations.
- [ ] Review terminology and schema vocabulary.
- [ ] Establish contribution, testing, and citation conventions.

**Exit condition:** specification is internally consistent and reviewed before implementation begins.

## Gate 0.5 — Unified certification kernel
- [x] Define nested project, design, computation, and governance contracts.
- [x] Formalize UTP-002: unresolved or failed mandatory obligations block certification.
- [x] Formalize UTP-003: revision-key mismatch blocks evidence reuse.
- [x] Document the CAL/CRT ownership and conformance boundary.
- [ ] Pin a Lean toolchain and Mathlib revision.
- [ ] Compile all Lean sources and record exact toolchain/commit.
- [ ] Connect the abstract revision key to the pinned CAL/CRT canonical schema.
- [ ] Obtain passing CAL Python, Rust, and cross-language fixture CI.
- [ ] Add malformed/missing revision-key and dependency-closure adversarial vectors.
- [ ] Obtain independent review of the contracts and runtime integration.

**Exit condition:** Lean sources compile; UTP-002 and UTP-003 are proved in the pinned environment; CAL fixture parity passes; revision identity and fail-closed behavior are demonstrated against adversarial inputs. No production certification claim before all conditions pass.

## Gate 1 — Core contracts
- [ ] Canonical project/revision/state identity.
- [ ] Units, dimensions, and normalized parameter representation.
- [ ] Typed outcomes: Pass, Fail, NotApplicable, Unknown.
- [ ] Versioned engineering-unit contract.
- [ ] Dependency/provenance manifest.
- [ ] Schema compatibility and negative tests.

**Exit condition:** malformed, stale, inapplicable, and unknown inputs cannot silently produce PASS.

## Gate 2 — RC-BEAM-001 reference model
- [ ] Freeze benchmark assumptions and code edition.
- [ ] Record source references for every implemented provision.
- [ ] Define load model and analysis assumptions.
- [ ] Define finite section/reinforcement catalogue.
- [ ] Implement transparent reference calculations.
- [ ] Add hand-checkable examples and independent comparisons.

**Exit condition:** benchmark inputs and expected outputs are reproducible and reviewed. No code-compliance claim is made for provisions not implemented and checked.

## Gate 3 — Design-space engine
- [ ] Enumerate discrete configurations.
- [ ] Solve continuous subproblems with declared numerical methods.
- [ ] Preserve original constraint margins and governing-unit identities.
- [ ] Identify active-set and mode changes.
- [ ] Record infeasible and unresolved regions.

**Exit condition:** results agree with the declared reference method within documented tolerances; this is numerical validation, not automatically a global proof.

## Gate 4 — Atlas prototype
- [ ] Define chart, region, transition, and gap schemas.
- [ ] Implement local branch prediction/correction.
- [ ] Recheck original constraints after every correction.
- [ ] Mark singularities and unresolved boundaries explicitly.
- [ ] Compare atlas results against reference enumeration on held-out points.

**Exit condition:** coverage and error metrics are reported, including failures and abstentions.

## Gate 5 — Detailing integration
- [ ] Define discrete detailing configuration model.
- [ ] Add spacing, anchorage, development, and geometric checks as sourced units.
- [ ] Add congestion/constructibility criteria separately from code compliance.
- [ ] Verify selected detailing corresponds to the certified design state.

**Exit condition:** design-to-detailing mapping is reproducible and every claim has an identified source and check.

## Gate 6 — Independent evidence
- [ ] Define certificate claims and verifier inputs.
- [ ] Validate evidence freshness and dependency closure.
- [ ] Implement PASS / FAIL / ABSTAIN policy.
- [ ] Add stale revision, missing unit, false lower bound, invalid method domain, and unresolved-boundary negative tests.
- [ ] Integrate through pinned CAL protocol/schema versions.

**Exit condition:** verifier rejects or abstains on each injected fault; no unsupported claim is accepted.

## Gate 7 — Generalization
Only after RC-BEAM-001 is stable:
- additional RC elements;
- steel members and connections;
- slabs, walls, foundations, trusses, and frames;
- additional code editions;
- system-level interactions.

Each extension requires its own source review, validity conditions, reference examples, and negative tests.

## Research publication sequence

1. Stratified multiparametric solution atlas: mathematical foundation and bounded benchmark.
2. Typed algorithmization of code provisions and feasibility composition.
3. Validity-aware simplified analysis models.
4. Parametric detailing and constructible solution spaces.
5. Integrated framework evaluation across multiple structural systems.

The papers may share infrastructure, but each must make a distinct, defensible contribution.
