# Struvera

**From engineering equations to unified, verifiable structural solutions.**

Struvera is a mathematical and computational framework for representing, analyzing, designing, detailing, and verifying structural-engineering problems across declared design codes and structural systems.

Its central abstraction is a **parameterized engineering problem**:

\[
\mathfrak P=(\Theta,X,\mathcal U,\Phi,C,\mathcal V),
\]

where \(\Theta\) is the project-parameter domain, \(X\) is the design/configuration space, \(\mathcal U\) is a versioned collection of engineering units, \(\Phi\) is the typed feasibility policy, \(C\) is an objective or preference model, and \(\mathcal V\) is the verification contract.

Struvera aims to move beyond isolated point calculations toward reusable, policy-relative solution spaces and evidence-backed engineering decisions.

## Scope

Struvera is organized as one framework with distinct modules:

1. **Knowledge** — versioned code provisions, material/section data, applicability guards, provenance, and interpretation records.
2. **Analysis** — structural idealizations, simplified analytical methods, validity domains, and bounded approximation error where claimed.
3. **Design** — typed constraints, feasible-space construction, parametric optimization, critical regions, and solution atlases.
4. **Detailing** — discrete reinforcement/connection configurations, geometric compatibility, constructibility, and practical alternatives.
5. **Evidence** — reproducible calculation records, certificate checking, coverage accounting, and explicit PASS / FAIL / ABSTAIN outcomes.

These modules share canonical state and interfaces. They do **not** share one universal engineering algorithm: each domain retains its own equations, assumptions, and validation obligations.

## Core formulation

For a declared policy \(\pi\) and project parameters \(\theta\), define

\[
\mathcal F_\pi(\theta)=\{x\in X(\theta):\Phi_\pi(\theta,x)\},
\qquad
V_\pi(\theta)=\inf_{x\in\mathcal F_\pi(\theta)}C_\pi(\theta,x).
\]

The optimal-solution correspondence is

\[
\mathcal S_\pi(\theta)=
\operatorname*{argmin}_{x\in\mathcal F_\pi(\theta)}C_\pi(\theta,x).
\]

The framework seeks to characterize this correspondence over parameter regions, including changes in governing constraints, discrete modes, analysis applicability, and detailing configurations.

A scalar aggregate may summarize feasibility, but it never replaces the underlying typed checks or their evidence.

## Unified certification theorem

The top-level admission contract is documented in [STR-UF-001](docs/formal/STR-UF-001.md). Its Lean specification is under `formal/Certification/`.

The theorem composes four nested contracts:

1. Project validity.
2. Structural design validity.
3. Computational and engineering verification.
4. Independent evidence governance and authorized approval.

Two initial formal obligations are implemented as Lean source drafts:

- **UTP-002:** unresolved or failed mandatory obligations block certification.
- **UTP-003:** evidence bound to a different complete revision key cannot be reused.

These are formal policy/identity contracts. They do not, by themselves, prove solver correctness, code interpretation correctness, cryptographic implementation correctness, or physical structural safety.

## Non-goals and safety boundaries

- Struvera is not itself a finite-element solver or a replacement for commercial analysis software.
- A simplified analysis method is admissible only inside its declared validity domain; approximation claims require an error contract.
- Local KKT convergence does not establish global optimality.
- A feasible design is not automatically constructible.
- A formal proof establishes properties of the encoded model, not the completeness or correctness of the source code interpretation.
- AI/ML may propose candidates; it is not the certifier.
- Missing, stale, ambiguous, or insufficient evidence must not be converted into PASS.

## Initial benchmark

The first end-to-end benchmark is **RC-BEAM-001**: a simply supported reinforced-concrete beam with a declared load model, code edition, material assumptions, finite reinforcement catalogue, and detailing rules.

The benchmark will compare:
- a transparent reference workflow (finite catalogue enumeration plus declared continuous subproblem method); and
- a solution-atlas workflow (region discovery, branch continuation, transition handling, and certificate checks).

No benchmark result is considered complete until its code provisions, assumptions, catalogue, numerical tolerances, and independent checks are documented.

## Repository map

- [THEORY.md](THEORY.md) — mathematical objects, assumptions, and theorem roadmap.
- [ARCHITECTURE.md](ARCHITECTURE.md) — module boundaries and data flow.
- [ROADMAP.md](ROADMAP.md) — staged implementation and acceptance gates.
- [STR-UF-001](docs/formal/STR-UF-001.md) — unified certification theorem and proof obligations.
- [CAL/CRT conformance boundary](docs/formal/CAL-CRT-CONFORMANCE.md) — mapping to the shared CAL fixture contract.
- [formal/Certification](formal/Certification/README.md) — Lean contract sources and build limitations.
- [benchmarks/rc-beam-001/README.md](benchmarks/rc-beam-001/README.md) — first benchmark specification.
- [state.md](state.md) — current implementation status and next acceptance gates.

## Development principles

1. Make assumptions explicit and versioned.
2. Preserve the individual engineering checks beneath every aggregate.
3. Separate candidate generation, numerical solution, and independent verification.
4. Treat code edition, analysis method, catalogue, and project revision as inputs to evidence identity.
5. Prefer small reproducible benchmarks before broad code/system coverage.
6. Report unresolved regions and abstentions rather than implying completeness.
7. Keep Tessera orchestration, CRT lifecycle authority, and CAL verification internals outside Struvera; integrate only through pinned contracts.

## Status

Research specification and architecture are being established. The presence of a module or schema does not imply a validated implementation. See [ROADMAP.md](ROADMAP.md) and [state.md](state.md) for current gates.
