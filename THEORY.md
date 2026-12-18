# Mathematical foundation

## 1. Typed engineering problem

A Struvera problem is \(\mathfrak P=(\Theta,X,\mathcal U,\Phi,C,\mathcal V,\rho)\), where:
- \(\Theta\): declared project/scenario parameter domain;
- \(X\): design and configuration space, possibly hybrid;
- \(\mathcal U\): finite, versioned engineering units;
- \(\Phi\): typed feasibility policy;
- \(C\): objective or preference model;
- \(\mathcal V\): verification/evidence contract;
- \(\rho\): provenance and revision identity.

Code edition, structural system, element, analysis method, material model, catalogue, design variables, detailing variables, and project parameters are explicit inputs.

## 2. Engineering units

Conceptually, a unit is \(u_i=(id_i,version_i,G_i,g_i,source_i,contract_i)\), where \(G_i(\theta,x)\) is an applicability guard and \(g_i(\theta,x)\) is a signed margin.

Typed outcomes:
- **Pass:** the required predicate is established;
- **Fail:** its negation is established;
- **NotApplicable:** the guard is established false;
- **Unknown:** applicability or result cannot be established.

NotApplicable is not a successful check. Unknown is not silently promoted to Pass.

## 3. Feasibility composition

A policy may combine units using distinct operators:

\[
\Phi_\pi=\Phi_{mandatory}\land\Phi_{alternatives}\land\Phi_{forbidden}\land\Phi_{project}.
\]

Mandatory checks all apply; alternatives require at least one permitted route; forbidden conditions exclude prohibited configurations; project policy adds declared owner or constructibility requirements.

A numerical aggregate may summarize feasibility, but must preserve sign semantics and retain original leaf results. A scalar aggregate is not automatically an engineering safety margin.

## 4. Analysis validity

An analysis method is a versioned unit with assumptions, applicability guard, inputs/outputs, declared equations or implementation, validity domain, numerical tolerances, approximation/error contract where claimed, provenance, and validation evidence.

A simplified method outside its validity domain returns NotApplicable or Unknown. Agreement at sampled points does not establish a global error bound.

## 5. Feasible sets and optimization

For policy \(\pi\):

\[
\mathcal F_\pi(\theta)=\{x\in X(\theta):\Phi_\pi(\theta,x)\}.
\]

\[
V_\pi(\theta)=\inf_{x\in\mathcal F_\pi(\theta)}C_\pi(\theta,x),\quad
\mathcal S_\pi(\theta)=\operatorname*{argmin}_{x\in\mathcal F_\pi(\theta)}C_\pi(\theta,x).
\]

Preserve the set-valued optimal correspondence. A deterministic tie-break may select one member but must not erase nonuniqueness. Empty feasible sets and unattained infima must be represented honestly.

## 6. Hybrid and multiparametric structure

Write a design as \(x=(m,z)\), where \(m\) is a finite discrete mode and \(z\) is continuous.

A solution atlas is \(\mathcal A=(\mathcal R,\mathcal T,\mathcal G)\): parameter regions, certified transitions, and explicit gaps. Region labels may include discrete mode, analysis method, active constraints, governing provision, and detailing family. Label changes are first-class boundaries.

## 7. Local solution branches

For a smooth fixed-mode constrained problem, let \(K(\theta,y)=0\) be a KKT map, with \(y\) collecting primal and multiplier variables. If \(K\) is continuously differentiable and \(D_yK\) is nonsingular at a solution, the implicit function theorem gives a local differentiable branch:

\[
D_\theta y^*(\theta)=-(D_yK)^{-1}D_\theta K.
\]

This does not prove global optimality, global uniqueness, or validity after active-set or mode changes.

## 8. Theorem programme

- **T1 — Unit semantics:** typed applicability and result semantics.
- **T2 — Feasibility composition:** sound composition of mandatory, alternative, and forbidden predicates.
- **T3 — Definable solution graph:** under common o-minimal definability, finite modes, continuity, and compact nonempty fibres, establish definability of feasible and optimal correspondences.
- **T4 — Compatible finite stratification:** stratify the parameter domain compatibly with definable labels and solution behavior.
- **T5 — Regular branches:** establish local smooth branches under KKT regularity assumptions.
- **T6 — Certificate soundness:** accepted evidence entails the stated feasibility/optimality/robustness claims.
- **T7 — Selective coverage:** distinguish covered, uncovered, and unresolved parameter regions.
- **T8 — Exploration complexity:** specify and analyze an actual atlas-discovery algorithm; no complexity bound follows from o-minimality alone.

For T3, compactness and nonemptiness are needed for optimum attainment. For T4, labels must themselves be definable and included in the compatible decomposition. Finite stratification does not imply few regions or efficient discovery.

## 9. Certificate obligations

A certificate may claim feasibility, an optimality gap, robustness, atlas coverage, or constructibility. For an optimality-gap claim, independently verify a lower bound \(L(\theta)\le V_\pi(\theta)\) and show:

\[
0\le C(\theta,x)-V_\pi(\theta)\le C(\theta,x)-L(\theta)\le\epsilon.
\]

A numeric lower-bound field without independently checkable derivation is not a certificate.

The verifier returns:
- **PASS** only if every obligation in the requested claim is established;
- **FAIL** if a required claim is disproved;
- **ABSTAIN** if evidence is missing, stale, ambiguous, outside scope, or insufficient.

## 10. Explicit limitations

- Formal proof is conditional on encoded assumptions and definitions.
- Code interpretation completeness requires separate review.
- Solver convergence is not proof of feasibility or global optimality.
- A local branch is not a global atlas.
- A mathematical solution is not automatically constructible.
- Geometric volume is not scenario probability without a declared measure.
- A finite atlas may still be too large to compute or use efficiently.
