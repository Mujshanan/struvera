# UTP-005 — Compositional Soundness and the Trusted Computing Base

## Purpose

UTP-005 makes the assumptions behind the unified certification theorem explicit.
The formal system must distinguish:

1. a proposition recorded in an evidence object;
2. a proof that the proposition follows from a trusted contract; and
3. the external engineering fact that the proposition is intended to represent.

A Lean proof can establish an implication from supplied assumptions. It does not,
by itself, establish that a solver, code checker, parser, cryptographic library,
CAL deployment, or physical structure is correct.

## Four assurance layers

- **ProjectSoundness:** project identity, declared requirements, code applicability,
  and uncertainty claims preserve their intended semantics.
- **DesignSoundness:** geometry, topology, candidate traceability, system
  applicability, and model claims preserve their intended semantics.
- **ComputationSoundness:** execution authenticity, response interpretation,
  numerical checks, code calculations, detailing, and system composition are
  sound for their declared scope.
- **GovernanceSoundness:** evidence completeness, CAL admission, engineer
  authorization, and revision integrity are correctly bound and interpreted.

The TrustedComputingBase structure requires all four contracts.
The compositional_soundness theorem then derives the declared semantic
obligations from CertifiedDecision.

## TCB inventory

| Component | Required assurance |
|---|---|
| Lean kernel and pinned environment | Formal terms are checked under a recorded toolchain and Mathlib revision |
| Schema/parser | Canonical parsed representation preserves schema semantics |
| Canonicalization and digest layer | Deterministic encoding and digest computation match the pinned protocol |
| Signature/trust layer | Key identity, signature verification, revocation and trust policy are correct |
| CAL/CRT verifier | Admission, reuse, invalidation and withdrawal follow the pinned contract |
| Solver/checker producers | Numerical and engineering claims are sound within declared assumptions |
| Adapters | Model, revision, units, coordinates, load cases and output identity are preserved |
| Authorization | Approval is attributable to a properly authorized engineer |

The table is an assurance inventory, not a claim that these components have
already been verified.

## External CAL attestations

An external CAL PASS is evidence data, not automatically a Lean proof term.
A production bridge must validate the signed envelope, schema, protocol version,
trust chain, nonce/replay policy, revision key, dependency closure, and claim
scope. Only after that validation may an adapter construct the proposition
required by the formal contract. The adapter's soundness is itself part of the
TCB and must be reviewed and tested.

## Important limitation of the current Lean source

The current Soundness.lean separates evidence propositions from distinct
semantic propositions in a SemanticModel. Each of the four layer contracts
provides an explicit implication from the admitted evidence proposition to its
semantic counterpart. The composition theorem uses all four contracts. These
implications remain supplied assumptions: the source does not prove the
implementation soundness of any external producer or establish physical truth.

A stronger next iteration should introduce distinct semantic predicates and
verified refinement relations from serialized evidence to those predicates.
Do not replace these assumptions with untrusted Boolean flags.

## Acceptance criteria

1. Pin Lean and Mathlib; compile all certification modules.
2. Replace the current assumed refinement implications with independently verified or bounded producer-specific soundness results.
3. Define typed, versioned CAL attestation and revision-key schemas.
4. Verify parser/canonicalization/signature correspondence against shared
   adversarial fixtures.
5. Establish solver/checker soundness contracts by independent verification,
   validated numerical methods, or explicit bounded assumptions.
6. Review the complete TCB and its change-control policy.

## Status

Specification and Lean source draft only. Compilation, external correspondence,
cryptographic assurance, solver soundness, and engineering validation are not
established by this milestone.
