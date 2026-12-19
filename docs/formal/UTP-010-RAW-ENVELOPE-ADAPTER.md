# UTP-010 — Raw-Envelope Adapter and Atomic Admission

**Status:** protocol and assurance specification draft; no production adapter or implementation proof is claimed.

## 1. Objective

UTP-008 tests the decision function over normalized gate facts. UTP-009 requires provenance on normalized records. UTP-010 specifies the runtime boundary that derives those facts from the exact serialized envelope and commits replay protection before admission is exposed.

The raw envelope is the trust-boundary input. Callers may supply an expected revision and policy context, but may not supply authoritative values for parser validity, canonical payload, signature validity, signer authorization, nonce freshness, or revision matching.

## 2. Typed processing stages

The adapter shall implement the following ordered stages:

1. **Bounded byte intake.** Enforce configured maximum envelope size before parsing. Preserve the exact received bytes and compute a source digest over those bytes for audit correlation; this digest is not a substitute for signature verification.
2. **Strict parse.** Decode only the pinned encoding and schema version. Reject invalid encodings, duplicate object member names, ambiguous numeric forms, unsupported protocol/schema versions, malformed types, and unknown critical fields. Enforce depth, collection-size and string-size limits.
3. **Canonicalization.** Construct the canonical signed representation using the pinned canonicalization profile. The profile identifier and version are part of the protocol. Do not silently normalize fields outside that profile.
4. **Signed-field binding.** Verify that every required signed field is included in the canonical payload. Reject detached or caller-overridden fields and any mismatch between parsed values and the canonical representation.
5. **Cryptographic verification.** Verify the signature over the exact canonical payload bytes with an approved algorithm/key type. Never verify a caller-provided digest in place of the payload. Algorithm negotiation must be allow-listed by policy; reject downgrade and algorithm-confusion cases.
6. **Trust and authorization.** Resolve the signer from a pinned trust snapshot and establish authorization for the attestation claim, protocol, project and scope. A missing, stale or unavailable trust snapshot is not a trusted result. Revoked or unauthorized signers are rejected.
7. **Revision binding.** Compare project identity, immutable revision identity, model/input digests, schema/protocol identifiers and the complete declared dependency closure against the expected revision context. Partial matching is insufficient.
8. **Admission policy.** Require the claim to be allowed, the attestation verdict to be PASS, and every mandatory gate to be established. Preserve the UTP-007 precedence: known invalidity is REJECT even if a later gate is unavailable; otherwise unresolved required evidence is ABSTAIN.
9. **Atomic nonce reservation.** Reserve the nonce in its protocol-defined replay namespace using a durable uniqueness constraint or equivalent linearizable operation. The reservation key shall bind at least issuer/trust domain, protocol, audience or project scope, and nonce. The exact namespace is pinned by the protocol; it must not be caller-selectable.
10. **Normalized output.** Return a UTP-009 provenance-bearing normalized record only after the nonce transaction is durably committed. The record binds the exact source envelope, parsed attestation, canonical payload, verified signer/trust snapshot, expected revision and committed reservation receipt.

## 3. Result model

The adapter exposes three semantically distinct outcomes:

- **ACCEPT:** every required stage succeeded, the attestation verdict is PASS, and the nonce reservation commit is durable.
- **REJECT:** a known violation exists, including malformed/ambiguous input, unsupported critical version, signed-field mismatch, invalid signature, revoked/unauthorized signer, revision/dependency mismatch, disallowed claim, non-PASS attestation, or replay.
- **ABSTAIN:** no known violation has been established, but a mandatory fact or service is unavailable or indeterminate, including parser service failure, unavailable/stale trust state, unavailable cryptographic service, uncertain revision source, or nonce-store uncertainty.

A known violation takes precedence over a later unavailable gate. An unavailable gate must never be coerced into success. The external status vocabulary may map ACCEPT/REJECT/ABSTAIN to the CAL protocol's corresponding decision values, but the mapping must be explicit and versioned.

## 4. Nonce transaction and crash semantics

The nonce reservation is the admission linearization point.

- Concurrent submissions of the same nonce in the same replay namespace must have at most one successful fresh reservation.
- The uniqueness check and durable insertion must be one atomic transaction; a read-then-write sequence without a uniqueness guarantee is insufficient.
- The adapter must not emit ACCEPT or a normalized record before commit acknowledgement with the configured durability level.
- If the commit outcome is uncertain, return ABSTAIN and do not assume the nonce is free. Recovery must query the authoritative ledger.
- If a process crashes after commit but before responding, the nonce remains consumed. A duplicate submission is not a new admission.
- An exact, authenticated lookup of an already committed receipt may support response recovery, but it must be represented as receipt retrieval, not a second ACCEPT event or a new nonce reservation. It must not broaden scope or permit changed bytes, revision, claim, signer, policy or audience.
- Expired records may be pruned only under a protocol-defined retention rule that cannot reopen a still-valid replay window. Clock rollback or uncertain expiry yields ABSTAIN.

The database's claimed transaction and durability semantics are part of the trusted computing base and require independent validation for the selected backend and deployment configuration.

## 5. Cross-language contract

Python and Rust implementations must consume identical raw byte fixtures and produce equivalent typed outcomes, reason codes and provenance bindings. Equality over already-normalized booleans is not sufficient for UTP-010.

The shared fixture format must identify:
- raw envelope bytes (or a lossless byte encoding);
- expected policy and immutable revision context;
- pinned schema and canonicalization profile;
- expected decision and stable reason code;
- expected parser/canonical payload/signer/revision/nonce stage reached;
- expected ledger side effect, including whether a reservation is committed.

The two implementations must not share the same parser/canonicalizer implementation merely to make parity pass. Shared test data and protocol definitions are desirable; independent implementation paths are required for differential value.

## 6. Required adversarial and fault-injection tests

### Parsing and canonicalization
- duplicate keys at nested depths;
- invalid UTF-8, BOM and disallowed encodings;
- reordered keys and canonicalization stability;
- equivalent-looking but byte-distinct numeric and Unicode forms;
- excessive nesting, oversized strings/arrays and integer overflow;
- unknown noncritical versus unknown critical fields;
- unsupported schema/protocol/canonicalization versions.

### Signature and trust
- mutate each signed field independently;
- substitute signer, key ID, algorithm and signature;
- algorithm downgrade and key-type confusion;
- valid signature from an unauthorized signer;
- revoked signer and stale/unavailable trust snapshot;
- trust snapshot substitution between verification and admission.

### Revision and scope
- project/revision/model/input mismatch;
- dependency closure omission, addition, reordering or digest substitution;
- claim, audience, policy and protocol mismatch;
- stale expected-revision context;
- caller-supplied normalized-field injection.

### Nonce and persistence
- two or more concurrent identical submissions;
- same nonce under distinct replay namespaces;
- process termination before transaction, during commit and after commit;
- database timeout with unknown commit outcome;
- restart and recovery after committed reservation;
- failover, replica lag and clock rollback where applicable;
- exact receipt lookup versus altered-envelope receipt lookup.

### Differential and mutation testing
- Python/Rust decisions and reason codes over raw bytes;
- parser differential corpus and canonicalization collision corpus;
- tampering with every field in a purported normalized record;
- property-based generation and fuzzing of malformed envelopes;
- regression vectors for every discovered discrepancy.

## 7. Required implementation evidence

A UTP-010 implementation is not complete until it supplies:

1. pinned protocol, schema, canonicalization profile and algorithm policy;
2. code and dependency versions for parser, cryptography and ledger backend;
3. independent tests for the actual parser/canonicalizer/signature/trust/revision/nonce path;
4. Python/Rust raw-input differential results;
5. concurrency and crash-recovery test evidence for the selected durable ledger;
6. a documented threat model, deployment assumptions and key/trust lifecycle;
7. independent review of the implementation and its correspondence to UTP-009;
8. a reproducible CI workflow with immutable test fixtures.

## 8. Assurance boundary and non-claims

UTP-010 specifies obligations; it does not itself implement a secure parser, prove a cryptographic library, establish trust in a key registry, prove database linearizability, or secure the host operating system. A passing finite test suite is evidence about the tested implementation and environment, not a mathematical proof of all executions.

The Lean layer may formalize the abstract state transition and safety properties, such as uniqueness of fresh nonce commitment and the rule that ACCEPT implies a committed reservation. Those theorems remain conditional on a refinement relation connecting the implementation and storage system to the abstract model.

UTP-010 does not establish solver correctness, code compliance, physical adequacy, or professional engineering approval.


## 9. Initial CAL parser prototype status

CAL PR #47 adds independent Python and Rust parser/canonicalization prototypes plus a shared raw-byte fixture catalogue and differential runner, described in `docs/formal/UTP-010A-CAL-RAW-ENVELOPE-PARSER.md`. They are intended to enforce bounded UTF-8 input, recursive duplicate-key rejection, a strict envelope/payload field allowlist, an integer-only JSON profile, canonical payload serialization, and Ed25519 signature-shape checks.

This is deliberately not the complete UTP-010 adapter. The parser does not establish signature validity, signer trust or revocation, expected revision/dependency equality, nonce freshness, durable reservation, or admission. Its canonicalization profile still requires independent review and Python/Rust byte-for-byte conformance. The differential runner is wired into CAL-VERIFY-001. Run #141 passed 13/13 raw-envelope Python/Rust vectors on CAL code head `ad11db3e57c40ae1adef56eb88346e3d9bdef1af`; this establishes finite fixture conformance only, not general parser correctness or production security.


## 10. UTP-010B signature-verification prototype

CAL PR #47 adds a separate Python/Rust Ed25519 verification slice. It verifies the signature over the exact canonical payload bytes produced by UTP-010A and receives the public key from an external caller-supplied trust context. Shared fixtures cover a valid signature, a modified signature, and a modified signed payload.

This establishes only finite cross-language cryptographic test behavior. It does not authenticate the trust context, establish signer authorization or revocation, validate trust snapshot freshness, bind the expected revision, or admit the attestation. CAL-VERIFY-001 run #147 is pending for these additions.
