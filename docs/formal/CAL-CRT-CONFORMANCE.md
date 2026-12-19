# CAL/CRT conformance boundary for UTP-002 and UTP-003

**Reference implementation:** `Mujshanan/CAL`, draft PR #47, branch `feature/lsm-at32a-conformance-001`.

**Fixture catalogue:** `cal-verify/vectors/lsm_at32a_golden.json`  
**Fixture schema:** `lsm-at32a-conformance-fixtures/1`  
**Specification:** `LSM-AT32A-SPEC-001@0.1.0` with `AT-32-B-AMENDMENT-001@0.1.0`.

The Struvera formal contracts consume the *meaning* of these interfaces; they do not copy or reimplement CAL's decision evaluator.

## 1. Existing shared conformance path

The CAL PR defines one JSON fixture catalogue consumed by:
- Python: `cal-verify/python/lsm_at32.py`;
- Rust: `cal-verify/rust/src/bin/lsm_at32_vectors.rs`;
- Python/Rust differential runner: `cal-verify/python/run_lsm_at32_vectors.py`;
- pytest fixture test: `cal-verify/tests/test_lsm_at32_vectors.py`.

The inspected Git blob identities are recorded here to make the reviewed source snapshots explicit:

| Artifact | Git blob SHA |
|---|---|
| Fixture catalogue | `a1ea86ec871688e7ce66c78f49a7206df327a4d4` |
| Python evaluator | `7362984682a21efa9ef3348bb0718cf68fb2403b` |
| Rust evaluator | `9e8887fb44a3d730e8f41a019ab87f3a4bd44cf5` |
| Differential runner | `50b33e4cf817a39b1562824b89c078ad1b571db6` |
| Python fixture test | `119c7bd8946cf932be1188ec22586dfaed3c72aa` |

These are Git blob identifiers, not a production cryptographic trust pin or an immutable commit-level protocol lock. The CAL PR description reports 34 illustrative fixtures and explicitly states that successful CI parity has not yet been established. Do not claim parity until the workflow passes.

## 2. UTP-003 fixture mapping

| Fixture ID | Expected behavior | Formal connection |
|---|---|---|
| `AT32B-REUSE-KEY-EXACT` | Exact key plus AT-32 admission PASS permits reuse | Positive case for `ReuseAdmissible` |
| `AT32B-REUSE-KEY-CHANGED-THRESHOLD` | Cache miss; full re-verification | Changed validity input blocks reuse |
| `AT32B-REUSE-KEY-CHANGED-SOURCE-DIGEST` | Cache miss; full re-verification | Changed source/dependency identity blocks reuse |
| `AT32B-AT32-GATE-NEVER-REUSED` | Run AT-32 admission for the current request | Admission is fresh; it is not inherited from a cached certificate |

The Lean theorem establishes the abstract equality condition. The CAL fixtures exercise reduced runtime decision records. They are complementary, not interchangeable proof evidence.

## 3. UTP-002 and fail-closed composition

The current catalogue includes CAL/CRT composition cases:
- `COMPOSE-GATE-ABSTAIN-PERFECT-CAL`: HOLD;
- `COMPOSE-GATE-FAIL-PERFECT-CAL`: REJECT;
- `COMPOSE-NETWORK-CHANGES-AT-COMMIT`: HOLD.

These demonstrate that a downstream positive score cannot override a non-PASS upstream gate or a changed commit-time network state. They do not yet constitute a complete fixture matrix for every Struvera mandatory engineering obligation.

## 4. Required integration rule

1. Struvera emits typed claims and evidence references.
2. Tessera binds those references to the immutable project revision and execution envelope.
3. CRT determines whether prior evidence remains reusable, must be re-certified, withdrawn, or is unknown.
4. CAL independently verifies the submitted evidence against a pinned protocol/schema.
5. Struvera consumes the returned scoped verdict; it does not infer or manufacture CAL admission.

The cross-repository protocol must be pinned to an immutable CAL commit and schema digest before production use. The PR branch name is cited here for development traceability only and is not a production pin.

## 5. Current limitations and gate

The fixture evaluator is explicitly not the production signed-envelope verifier, trust-registry resolver, atomic nonce store, or concurrency/crash-recovery implementation. The 34 fixtures are marked illustrative. UTP-003's abstract Lean proof does not replace those runtime controls.

**Acceptance gate:** compile the Lean files; obtain passing CAL Python tests, Rust tests, and cross-language fixture parity; add negative vectors for missing and malformed revision-key fields, dependency-closure changes, canonicalization ambiguity, and replay/concurrency behavior; then obtain independent review. No production certification claim before these gates pass.
