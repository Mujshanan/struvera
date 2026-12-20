# Cross-repository dependency register

Version: 1.0-draft  
Snapshot: 2026-12-20

## Design rule

Dependencies are contracts, not shared ownership. A consuming repository must pin an immutable release, commit, schema version or fixture set. No consumer may silently import another repository's internal implementation or treat its own output as independent verification.

## Dependency map

| Producer / owner | Consumer | Interface / artifact | Required control |
|---|---|---|---|
| Parametric-FFD | GHRS-SCALE | Parameterized geometry and geometry identity | Schema version, units, coordinate frame, geometry digest |
| Parametric-FFD | MovingSpace | Geometry/path parameterization and sensitivity inputs | Pinned mathematical definitions and benchmark fixtures |
| Parametric-FFD | KInverse | Structural state/tangent problem definitions | Explicit assumptions, constitutive domain and discretization |
| Parametric-FFD | ParametricCert | Parameterized objective and constraints | Frozen objective/constraint schema and regularity assumptions |
| GHRS-SCALE | AG-FEM-Solver | Admissibility/refinement result | Gate result bound to exact geometry/model revision; fail closed |
| MovingSpace | AG-FEM-Solver | Moving-space operators, identities and sensitivity producer outputs | Versioned numerical contract; producer does not self-certify |
| KInverse | ParametricCert | Coercivity/stability/identifiability assumptions | Theorem interface with named hypotheses and bounds |
| AG-FEM-Solver | Tessera | Solver execution result, residuals, bounds and run manifest | Deterministic input/output manifest, solver version, provenance |
| ParametricCert | GATTS | Optimization certificate/result metadata | Certificate schema; GATTS may select next action but not certify |
| Structural-Certificate-Lifecycle | CAL | History projection, reuse/withdrawal requirements and test vectors | CAL owns operational verdict; lifecycle theory remains independently tested |
| CAP | CAL | Proof artifact, theorem identity, checker and trust-base metadata | Proof validity and artifact authenticity are separate obligations |
| Contracta v1 | CAP / CAL | Parsed contract IR and evaluation result | Frozen v1 grammar/semantics; explicit version and conformance fixtures |
| GATTS | Tessera | Candidate next action / resource allocation proposal | Bounded proposal, policy constraints, deterministic audit trail |
| Tessera | CAL | Revision-bound evidence package and execution envelope | Signed/hashed manifest, dependency closure, replay protection, explicit claim scope |
| structural-engineering-dataset | Tessera / solvers / CAL | Dataset manifests and benchmark fixtures | Source, license, units, schema, checksum, validation status |
| STR-Workflow | Tessera | Human procedure, template description or controlled workflow reference | Link/version reference; do not duplicate canonical calculation logic |
| mathblocks | Tessera / documentation | UI components | Optional dependency; no assurance or solver semantics |
| CalcpadCE | Tessera | Calculation worksheet import/export adapter | Explicit units, formula source, references and revision identity |
| RMC | GATTS / Tessera (provisional) | Predictive-computation proposal/evidence | Narrow charter, declared validity domain and CAL review before operational use |
| Curia | CAL / CAP (unresolved) | No production dependency approved | First prove a distinct non-duplicative role; no parallel verdict authority |

## Protocol boundaries

### Tessera ↔ CAL

- Tessera owns project container, revision graph, workflow execution and evidence packaging.
- CAL owns independent evidence admission, policy evaluation, verdict semantics and assurance decisions.
- A CAL result must bind to the exact project revision, execution envelope, dependency closure, claim and evidence digest.
- Tessera must consume a pinned CAL release/schema. Do not pin CAL to a MovingSpace commit or absorb CAL internals into Tessera.

### MovingSpace ↔ CAL

- MovingSpace owns moving-domain/moving-Galerkin mathematical results and producer implementations.
- CAL owns assurance protocol and verification implementation.
- Historical CAL-related artifacts in MovingSpace are classified as historical, compatibility fixtures or consumers; they do not establish CAL source-of-truth ownership.

### Structural-Certificate-Lifecycle ↔ CAL

- Structural-Certificate-Lifecycle owns CDP/history-first theory, lifecycle theorems and research benchmarks.
- CAL owns operational certificate admission, persistence policy and verdict execution.
- Lean theorem validity, numerical evidence validity, provenance authenticity and policy authorization must remain distinct proof obligations.

### GATTS ↔ CAP ↔ CAL

- GATTS selects or proposes the next computational action.
- CAP constructs/checks proof artifacts and exposes checker/trust-base metadata.
- CAL evaluates evidence and policy independently.
- None of the three may silently assume another's authority.

### Contracta

- Contracta v1 is the current standalone contract-language baseline.
- V2 branches/PRs are not part of the accepted baseline under the prior direction; do not make v2 a dependency without a new decision.

## Cross-language conformance

- Canonical fixture vectors must be language-neutral and versioned.
- Python and Rust implementations must consume the same raw fixtures and produce the same normalized outcomes.
- Lean proofs must identify the exact definitions/assumptions they establish; they do not establish signature authenticity or runtime correctness unless those are explicitly in the theorem and trust base.
- Include positive, negative, malformed, stale, replayed, dependency-overflow and unknown/abstain vectors.
- Keep PASS, FAIL and ABSTAIN mutually explicit; ABSTAIN is not silently converted to FAIL or retried into PASS.

## Dependency acceptance checklist

- [ ] Owner and consumer are named.
- [ ] Schema/protocol version is pinned.
- [ ] Revision and artifact identity are bound.
- [ ] Units, coordinate frame and domain assumptions are explicit where relevant.
- [ ] Dependency closure and provenance are captured.
- [ ] Positive and adversarial fixtures are shared.
- [ ] Consumer tests run against the pinned producer artifact.
- [ ] Failure and ABSTAIN behavior is specified.
- [ ] No circular certification or self-authorization path exists.
- [ ] Migration/deprecation policy is documented.