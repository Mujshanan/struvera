# RC-BEAM-001 — first integrated benchmark

## Purpose

Exercise the complete Struvera path on one bounded structural problem:

**declared beam idealization → analysis actions → code-unit evaluation → design alternatives → detailing configurations → evidence checks.**

This is a research specification, not a completed or approved design example.

## Seed scenario

- Element: simply supported reinforced-concrete rectangular beam.
- Span: 6.0 m.
- Section width: 300 mm (initial reference value).
- Concrete compressive strength: 30 MPa (initial reference value).
- Reinforcement yield strength: 420 MPa (initial reference value).
- Uniformly distributed factored load: 35 kN/m (initial reference value).
- Code policy: ACI 318-25, subject to exact provision/source review.
- Units: SI.

These values are seed inputs, not sufficient design documentation. Self-weight treatment, load-combination derivation, cover, exposure, support/bearing details, material definitions, effective depth, and all relevant code assumptions must be explicitly frozen before results are reported.

## Analysis reference

For the idealized simply supported beam under a uniform factored line load:

\[
M_u=\frac{w_uL^2}{8},\qquad V_u=\frac{w_uL}{2}.
\]

For the seed values, these give 157.5 kN·m and 105 kN respectively. These are idealization-dependent actions, not a complete analysis of a real beam.

The benchmark must record when this model is applicable and what effects it omits.

## Design variables

A first design state may include:

\[
x=(b,h,A_s,A'_s,s_v,\mathfrak b),
\]

where \(\mathfrak b\) is a discrete reinforcement/bar arrangement. Additional variables may be introduced only with documented semantics.

Candidate checks may include flexure, shear, minimum/maximum reinforcement, spacing, serviceability, anchorage, and development. Each check must have its own sourced, versioned implementation and applicability guard. This list is not a claim that all checks have been implemented.

## Reference and atlas paths

### Reference path
1. Enumerate the declared finite detailing/bar catalogue.
2. Solve each continuous subproblem using a documented method.
3. Record infeasible, unresolved, and feasible candidates.
4. Preserve solver tolerances and convergence diagnostics.

### Atlas path
1. Discover candidate parameter regions.
2. Continue local solution branches where regularity assumptions hold.
3. Detect and record mode/active-set transitions.
4. Re-evaluate original constraints at corrected points.
5. Compare against the reference path at held-out points.

Neither path may claim global optimality unless a valid global lower bound or exhaustive argument supports it.

## Required outputs

- frozen input manifest and version identifiers;
- calculation and analysis records;
- individual code-unit results and source references;
- candidate and selected configurations;
- detailing geometry and constructibility results;
- certificate claims and verifier outcomes;
- coverage, optimality-gap, runtime, and abstention metrics;
- known limitations and unresolved checks.

## Negative tests

At minimum:
- remove a mandatory check;
- change the code edition or unit version;
- use the analysis method outside its validity domain;
- inject an invalid lower bound;
- alter a bar arrangement without rechecking detailing;
- submit an out-of-atlas parameter point;
- create an unresolved active-set transition;
- change the project revision without dependency revalidation.

Expected behavior is rejection or ABSTAIN, never an unsupported PASS.
