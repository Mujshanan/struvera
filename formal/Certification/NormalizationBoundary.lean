import Mathlib
import Struvera.Certification.AttestationImport

/-!
UTP-009: trusted normalization and provenance boundary.

This module specifies the obligations an adapter must establish before
normalized admission facts may be consumed by UTP-008. The predicates below
are assurance interfaces; this module does not implement a parser,
canonicalizer, signature verifier, trust registry, or durable nonce store.
-/

namespace Struvera
namespace Certification

/-- The canonical signed payload is derived from this exact source envelope. -/
opaque CanonicalPayloadBound :
  SerializedEnvelope → RawAttestation → Prop

/-- Signature verification is bound to the canonical attestation payload. -/
opaque SignatureBoundToCanonicalPayload :
  RawAttestation → Prop

/-- Signer trust is derived from the policy's pinned trust decision. -/
opaque TrustDecisionDerived :
  AttestationPolicy → RawAttestation → Prop

/-- Freshness is backed by a committed nonce reservation for this policy. -/
opaque NonceReservationCommitted :
  AttestationPolicy → RawAttestation → Prop

/-- A normalized record carries evidence for every source-binding obligation. -/
structure NormalizedAttestation (policy : AttestationPolicy) where
  source : SerializedEnvelope
  raw : RawAttestation
  faithfulParse : FaithfulParse source raw
  canonicalPayloadBound : CanonicalPayloadBound source raw
  signatureBound : SignatureBoundToCanonicalPayload raw
  trustDerived : TrustDecisionDerived policy raw
  nonceCommitted : NonceReservationCommitted policy raw
  accepted : EnvelopeAccepted policy raw

/-- The adapter must preserve exact source identity when returning a record. -/
structure NormalizationAdapter (policy : AttestationPolicy) where
  normalize : SerializedEnvelope → Option (NormalizedAttestation policy)
  sourceBinding :
    ∀ input normalized,
      normalize input = some normalized → normalized.source = input

/-- UTP-009: a successful normalization is bound to the exact input and
carries parser, canonical-payload, signature, trust, nonce and admission
evidence. -/
theorem normalized_output_has_provenance
    (policy : AttestationPolicy)
    (adapter : NormalizationAdapter policy)
    (input : SerializedEnvelope)
    (normalized : NormalizedAttestation policy)
    (hNormalized : adapter.normalize input = some normalized) :
    normalized.source = input ∧
    FaithfulParse input normalized.raw ∧
    CanonicalPayloadBound input normalized.raw ∧
    SignatureBoundToCanonicalPayload normalized.raw ∧
    TrustDecisionDerived policy normalized.raw ∧
    NonceReservationCommitted policy normalized.raw ∧
    EnvelopeAccepted policy normalized.raw := by
  have hSource := adapter.sourceBinding input normalized hNormalized
  subst input
  exact
    ⟨ rfl
    , normalized.faithfulParse
    , normalized.canonicalPayloadBound
    , normalized.signatureBound
    , normalized.trustDerived
    , normalized.nonceCommitted
    , normalized.accepted
    ⟩

/-- A failed or unavailable normalizer cannot yield a normalized record. -/
theorem no_normalized_record_when_normalization_fails
    (policy : AttestationPolicy)
    (adapter : NormalizationAdapter policy)
    (input : SerializedEnvelope)
    (hNone : adapter.normalize input = none) :
    ¬ ∃ normalized, adapter.normalize input = some normalized := by
  intro hSome
  rcases hSome with ⟨normalized, hNormalized⟩
  rw [hNone] at hNormalized
  cases hNormalized

end Certification
end Struvera
