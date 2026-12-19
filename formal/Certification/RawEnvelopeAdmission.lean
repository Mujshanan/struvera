import Mathlib
import Struvera.Certification.NormalizationBoundary

/-!
UTP-010 raw-envelope admission and atomic nonce-reservation reference model.

This module specifies an abstract state transition only. The list ledger is
a sequential mathematical model, not a production database. Durability,
linearizability, crash recovery, cryptographic verification and implementation
refinement remain external obligations.
-/

namespace Struvera
namespace Certification

/-- Replay namespace includes the trust domain to prevent cross-domain nonce
collisions or accidental replay equivalence. -/
structure ReplayKey where
  trustDomain : String
  issuer : String
  protocol : String
  audience : String
  nonce : String
  deriving DecidableEq, Repr

/-- Abstract ledger state used by the sequential reference model. -/
structure DurableNonceLedger where
  used : List ReplayKey
  deriving DecidableEq, Repr

/-- One atomic reservation transition in the reference state machine. -/
def reserveAtomic (ledger : DurableNonceLedger) (key : ReplayKey) :
    Option DurableNonceLedger :=
  if key ∈ ledger.used then none else some ⟨key :: ledger.used⟩

/-- A successful reservation records the complete replay key. -/
theorem atomic_reservation_records_key
    (ledger : DurableNonceLedger)
    (key : ReplayKey)
    (next : DurableNonceLedger)
    (hReserve : reserveAtomic ledger key = some next) :
    key ∈ next.used := by
  simp [reserveAtomic] at hReserve
  split at hReserve
  · simp at hReserve
  · cases hReserve
    simp

/-- A key already in the ledger cannot be freshly reserved. -/
theorem atomic_reservation_rejects_replay
    (ledger : DurableNonceLedger)
    (key : ReplayKey)
    (hUsed : key ∈ ledger.used) :
    reserveAtomic ledger key = none := by
  simp [reserveAtomic, hUsed]

/-- All non-nonce admission obligations have been independently established. -/
structure RawAdmissionGates
    (policy : AttestationPolicy)
    (source : SerializedEnvelope)
    (raw : RawAttestation) : Prop where
  faithfulParse : FaithfulParse source raw
  canonicalPayload : CanonicalPayloadBound source raw
  signatureBinding : SignatureBoundToCanonicalPayload raw
  trustedSigner : TrustDecisionDerived policy raw
  revisionMatches : raw.revision = policy.expectedRevision
  claimAllowed : policy.claimAllowed raw.claimId
  passVerdict : raw.verdict = Verdict.pass

/-- Receipt emitted only after all gates and the nonce transition succeed. -/
structure AtomicAdmissionReceipt
    (policy : AttestationPolicy)
    (source : SerializedEnvelope)
    (raw : RawAttestation) where
  replayKey : ReplayKey
  ledgerBefore : DurableNonceLedger
  ledgerAfter : DurableNonceLedger
  gates : RawAdmissionGates policy source raw
  reservation :
    reserveAtomic ledgerBefore replayKey = some ledgerAfter
  nonceCommitted : replayKey ∈ ledgerAfter.used

/-- The abstract admission operation has no success branch without a fresh
reservation. Production code must refine this operation with a durable,
linearizable transaction. -/
def admitAfterGates
    (policy : AttestationPolicy)
    (source : SerializedEnvelope)
    (raw : RawAttestation)
    (key : ReplayKey)
    (ledger : DurableNonceLedger)
    (gates : RawAdmissionGates policy source raw) :
    Option (AtomicAdmissionReceipt policy source raw) :=
  match hReserve : reserveAtomic ledger key with
  | none => none
  | some next =>
      some
        { replayKey := key
          ledgerBefore := ledger
          ledgerAfter := next
          gates := gates
          reservation := hReserve
          nonceCommitted := atomic_reservation_records_key
            ledger key next hReserve }

/-- Every successful admission receipt contains a committed nonce. -/
theorem accepted_admission_has_committed_nonce
    (policy : AttestationPolicy)
    (source : SerializedEnvelope)
    (raw : RawAttestation)
    (key : ReplayKey)
    (ledger : DurableNonceLedger)
    (gates : RawAdmissionGates policy source raw)
    (receipt : AtomicAdmissionReceipt policy source raw)
    (_hAdmit :
      admitAfterGates policy source raw key ledger gates = some receipt) :
    receipt.replayKey ∈ receipt.ledgerAfter.used :=
  receipt.nonceCommitted

/-- A replayed key cannot produce a fresh admission receipt. -/
theorem replay_cannot_be_admitted
    (policy : AttestationPolicy)
    (source : SerializedEnvelope)
    (raw : RawAttestation)
    (key : ReplayKey)
    (ledger : DurableNonceLedger)
    (gates : RawAdmissionGates policy source raw)
    (hUsed : key ∈ ledger.used) :
    admitAfterGates policy source raw key ledger gates = none := by
  simp [admitAfterGates, atomic_reservation_rejects_replay
    ledger key hUsed]

/-- The reference model's accepted record retains exact source identity.
The richer parser/canonicalization provenance is supplied by UTP-009. -/
theorem accepted_record_preserves_source
    (policy : AttestationPolicy)
    (adapter : NormalizationAdapter policy)
    (source : SerializedEnvelope)
    (normalized : NormalizedAttestation policy)
    (hNormalized : adapter.normalize source = some normalized) :
    normalized.source = source :=
  adapter.sourceBinding source normalized hNormalized

end Certification
end Struvera
