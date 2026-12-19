# UTP-006 — Evidence-to-Proposition Refinement and Verified Attestation Import

## Objective

Define a fail-closed boundary between serialized external evidence and formal
propositions used by Struvera. Raw bytes, parsed fields, a CAL PASS label, and a
Lean proof are different objects and must not be conflated.

## Import chain

    SerializedEnvelope
          |
          v
    AttestationParser.parse
          |  parser soundness contract
          v
    RawAttestation
          |
          v
    AttestationVerifier.verifies
          |  verifier soundness contract
          v
    EnvelopeAccepted
          |
          v
    claimMeaning(revision, claimId)

## Typed envelope fields

The current Lean draft records:

- protocol version and schema version;
- complete RevisionKey, including model, input, dependency-closure and schema identity;
- claim identifier and verdict;
- signer identifier and nonce;
- payload digest and signature.

The acceptance predicate requires exact protocol/schema/revision matches,
an allowed claim, trusted signer, fresh nonce, valid canonical payload,
valid signature, and verdict PASS. Any failed gate prevents the acceptance
proposition from being established.

## Formal boundary

AttestationParser exposes a parser and an explicit FaithfulParse contract.
AttestationVerifier exposes a proposition-valued verification result and
contracts connecting it to EnvelopeAccepted and the declared claim meaning.
VerifiedImport requires proofs of both successful parsing and verifier
admission.

verified_import_refines_claim derives faithful parsing, accepted-envelope
conditions, and the indexed claim proposition. The theorem is conditional on
the parser and verifier contracts; it does not prove the implementation of
either external component correct.

## Rejection properties

- A revision key different from the policy's expected complete key cannot
  satisfy EnvelopeAccepted.
- A verdict other than PASS cannot satisfy EnvelopeAccepted.
- Missing or malformed serialized data must fail parser construction; this
  needs concrete parser fixtures and implementation tests, not merely the
  abstract proposition.

## Explicitly outside this Lean draft

- Cryptographic algorithms, key custody, trust-root distribution and revocation.
- Canonical byte encoding and collision resistance of the digest function.
- Durable atomic nonce/replay protection under concurrency and crash recovery.
- Actual schema parser implementation and resource-exhaustion limits.
- CAL production verifier correctness and Python/Rust runtime parity.
- The engineering truth of the claim identified by the attestation.

These remain TCB obligations and require pinned protocols, reviewed code,
adversarial fixtures, independent tests and operational controls.

## Acceptance gates

1. Pin protocol/schema versions to immutable CAL contract artifacts.
2. Replace string placeholders with validated digest/signature types.
3. Implement the parser and verifier adapter against the pinned contract.
4. Add negative fixtures for malformed envelopes, unknown schema/protocol,
   untrusted/revoked signers, replayed nonce, invalid signatures, stale
   revision keys, changed dependency closures, non-PASS verdicts and
   out-of-scope claims.
5. Demonstrate identical fixture outcomes in Python and Rust.
6. Compile all Lean modules in a pinned Lean/Mathlib environment and add CI.
7. Independently review the parser/verifier refinement assumptions.

## Status

Specification and Lean source draft committed. No Lean compilation, runtime
adapter implementation, cryptographic validation, fixture parity or external
engineering soundness is claimed.
