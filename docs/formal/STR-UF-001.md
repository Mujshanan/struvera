# STR-UF-001 — Unified Structural Engineering Certification Contract

**Status:** formal specification draft; Lean compilation and engineering soundness review pending.

## 1. Top-level claim

For a declared project scope, a structural decision is admissible only when all mandatory obligations are established, evidence is bound to the exact project revision, CAL independently admits the submitted evidence, and an authorized engineer approves that same revision.

```
ProjectContract
  -> DesignContract
    -> ComputationContract
      -> GovernanceContract
        -> CertifiedDecision
```

The nested Lean structures are in `formal/Certification/Contracts.lean`.

## 2. Proof obligations

### Project contract
- project identity is valid;
- requirements are complete within the declared scope;
- code and jurisdiction applicability are established;
- uncertainty and analysis scope are declared.

### Design contract
- geometry and topology are valid;
- candidate derivation and provenance are traceable;
- structural-system applicability is established;
- the analysis model is valid for its declared purpose.

### Computation contract
- execution identity and inputs are authentic;
- response extraction and interpretation are verified;
- numerical checks are valid within their declared contracts;
- code calculations are valid;
- detailing and system composition are verified.

### Governance contract
- evidence dependencies are complete;
- CAL independently admits the evidence;
- engineer approval is authorized and revision-bound;
- revision and evidence integrity are preserved.

## 3. UTP-002 — No unsupported certification

For mandatory obligation set (M) and state function (s):

[
Certified(M,s) iff orall iin M, s(i)=Established.
]

Therefore:

[
iin Mland s(i)=Unresolved
Rightarrow 
eg Certified(M,s).
]

The same exclusion applies to a demonstrated failure. The Lean proof is in `formal/Certification/NoUnsupportedCertification.lean`.

This is a policy theorem: it proves that the admission predicate cannot accept an unresolved mandatory item. It does not prove that the state assigned by an external checker is truthful.

## 4. UTP-003 — Revision-bound evidence

A revision key contains:

[
K=(project,revision,modelDigest,inputDigest,dependencyClosureDigest,schemaVersion).
]

Evidence reuse requires exact equality:

[
Reuse(e,K)Rightarrow e.key=K.
]

Consequently:

[
e.key
e KRightarrow 
eg Reuse(e,K).
]

Changed dependencies, model inputs, or schema identity therefore force a cache miss and full re-verification. A re-certification creates a new evidence reference bound to the target key; it does not mutate or silently transfer the old evidence.

The Lean proof is in `formal/Certification/RevisionBinding.lean`.

The Lean identity record is an abstract contract, not a cryptographic implementation. Production admission must validate canonical encoding, digest algorithm, signatures, signer authority, freshness, nonce/replay policy, and complete dependency closure through the pinned CAL/CRT protocol.

## 5. Proof composition

The top-level theorem is conditional on the soundness of each layer's evidence producer and checker. In particular:

- formal proof of a proposition about an encoded model is not proof that the model captures the physical structure;
- test parity is not proof of code interpretation correctness;
- a digest match establishes identity, not engineering truth;
- solver convergence is not proof of stability or code compliance;
- CAL admission is limited to the claims and scope of its verification contract.

## 6. Ownership boundaries

- Struvera owns structural-engineering semantics and typed design claims.
- Tessera owns project workflow, task execution, revision identity, and artifact binding.
- CAL/MovingSpace independently verifies evidence under pinned protocols.
- CRT controls evidence lifecycle, reuse, invalidation, and withdrawal.
- The engineer retains final professional authority.

Struvera does not duplicate Tessera orchestration or CAL internals.

## 7. UTP-004 — Fail-closed verdict composition

The verdict algebra is defined in `formal/Certification/Verdict.lean` and documented in [UTP-004](UTP-004-VERDICT-ALGEBRA.md).

For two check verdicts (a,b), their conservative combination is PASS only when both are PASS. ABSTAIN dominates FAIL, and FAIL dominates PASS. The operation is associative, commutative, and idempotent. Consequently, aggregation order and grouping cannot change the result, and no FAIL or ABSTAIN can be hidden by a passing check.

This is an aggregation-policy theorem only. It does not establish completeness of the mandatory check set or correctness of the underlying checkers; those remain separate obligations.
