import Mathlib
import Struvera.Certification.RevisionBinding
import Struvera.Certification.Verdict

/-!
UTP-006: evidence-to-proposition refinement and verified attestation import.

This module specifies a typed import boundary. Parser and verifier soundness
remain explicit TCB contracts; serialized bytes and external PASS labels are
never proof terms by themselves.
-/

namespace Struvera
namespace Certification

/-- Serialized bytes are untrusted input. -/
structure SerializedEnvelope where
  bytes : String
  contentDigest : String
  deriving DecidableEq, Repr

/-- Parsed fields carried by a CAL-style attestation. -/
structure RawAttestation where
  protocolVersion : String
  schemaVersion : String
  revision : RevisionKey
  claimId : String
  verdict : Verdict
  signerId : String
  nonce : String
  payloadDigest : String
  signature : String
  deriving DecidableEq, Repr

/-- Meaning-preservation obligation for the parser. -/
opaque FaithfulParse : SerializedEnvelope → RawAttestation → Prop

/-- A parser is trusted only through an explicit parse-preservation contract. -/
structure AttestationParser where
  parse : SerializedEnvelope → Option RawAttestation
  sound : ∀ (input : SerializedEnvelope) (raw : RawAttestation),
    parse input = some raw → FaithfulParse input raw

/-- Verification policy is pinned to a protocol, schema and complete revision. -/
structure AttestationPolicy where
  protocolVersion : String
  schemaVersion : String
  expectedRevision : RevisionKey
  claimAllowed : String → Prop
  signerTrusted : String → Prop
  nonceFresh : String → Prop
  canonicalPayloadValid : RawAttestation → Prop
  signatureValid : RawAttestation → Prop

/-- Every required envelope gate must hold before an attestation is accepted. -/
def EnvelopeAccepted (policy : AttestationPolicy)
    (raw : RawAttestation) : Prop :=
  raw.protocolVersion = policy.protocolVersion ∧
  raw.schemaVersion = policy.schemaVersion ∧
  raw.revision = policy.expectedRevision ∧
  policy.claimAllowed raw.claimId ∧
  policy.signerTrusted raw.signerId ∧
  policy.nonceFresh raw.nonce ∧
  policy.canonicalPayloadValid raw ∧
  policy.signatureValid raw ∧
  raw.verdict = Verdict.pass

/-- The verifier returns a proposition, not an untrusted Boolean flag. -/
structure AttestationVerifier (policy : AttestationPolicy) where
  verifies : RawAttestation → Prop
  verificationSound :
    ∀ raw, verifies raw → EnvelopeAccepted policy raw
  claimMeaning : RevisionKey → String → Prop
  claimSound :
    ∀ raw, EnvelopeAccepted policy raw →
      claimMeaning raw.revision raw.claimId

/-- An import exists only when parsing and verifier admission both have proofs. -/
structure VerifiedImport
    (policy : AttestationPolicy)
    (parser : AttestationParser)
    (verifier : AttestationVerifier policy)
    (input : SerializedEnvelope) where
  raw : RawAttestation
  parsed : parser.parse input = some raw
  verified : verifier.verifies raw

/-- UTP-006: successful import yields faithful parsing, accepted envelope,
and the claim proposition, conditional on parser/verifier soundness. -/
theorem verified_import_refines_claim
    (policy : AttestationPolicy)
    (parser : AttestationParser)
    (verifier : AttestationVerifier policy)
    (input : SerializedEnvelope)
    (imported : VerifiedImport policy parser verifier input) :
    FaithfulParse input imported.raw ∧
    EnvelopeAccepted policy imported.raw ∧
    verifier.claimMeaning imported.raw.revision imported.raw.claimId := by
  exact
    ⟨ parser.sound input imported.raw imported.parsed
    , verifier.verificationSound imported.raw imported.verified
    , verifier.claimSound imported.raw
        (verifier.verificationSound imported.raw imported.verified)
    ⟩

/-- A stale or otherwise mismatched revision cannot satisfy the acceptance gate. -/
theorem revision_mismatch_rejected
    (policy : AttestationPolicy)
    (raw : RawAttestation)
    (hMismatch : raw.revision ≠ policy.expectedRevision) :
    ¬ EnvelopeAccepted policy raw := by
  intro hAccepted
  rcases hAccepted with ⟨_, _, hRevision, _, _, _, _, _, _⟩
  exact hMismatch hRevision

/-- A non-PASS verdict cannot satisfy the acceptance gate. -/
theorem nonpass_rejected
    (policy : AttestationPolicy)
    (raw : RawAttestation)
    (hNonpass : raw.verdict ≠ Verdict.pass) :
    ¬ EnvelopeAccepted policy raw := by
  intro hAccepted
  rcases hAccepted with ⟨_, _, _, _, _, _, _, _, hVerdict⟩
  exact hNonpass hVerdict

end Certification
end Struvera
