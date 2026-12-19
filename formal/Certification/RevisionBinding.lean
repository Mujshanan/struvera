import Mathlib

/-!
UTP-003: revision-bound evidence.

The fields below are typed identity placeholders for the formal contract.
Production digest parsing, canonicalization, hashing, signatures, and trust
resolution belong to the pinned CAL/CRT implementation and must be verified
there. Equality of these fields is an identity condition, not proof that the
underlying engineering claim is correct.
-/

namespace Struvera
namespace Certification

structure RevisionKey where
  projectId : Nat
  revisionId : Nat
  modelDigest : String
  inputDigest : String
  dependencyClosureDigest : String
  schemaVersion : String
  deriving DecidableEq, Repr

structure EvidenceRef where
  boundTo : RevisionKey
  claimId : String
  producerVersion : String
  deriving DecidableEq, Repr

def EvidenceMatches
    (evidence : EvidenceRef)
    (current : RevisionKey) : Prop :=
  evidence.boundTo = current

def ReuseAdmissible
    (evidence : EvidenceRef)
    (current : RevisionKey) : Prop :=
  EvidenceMatches evidence current

/-- UTP-003: evidence bound to a different key cannot be reused. -/
theorem revision_mismatch_blocks_reuse
    (evidence : EvidenceRef)
    (current : RevisionKey)
    (hMismatch : evidence.boundTo ≠ current) :
    ¬ ReuseAdmissible evidence current := by
  intro hReuse
  exact hMismatch hReuse

/-- Reuse admission implies exact equality of the complete revision key. -/
theorem reuse_requires_exact_revision_key
    (evidence : EvidenceRef)
    (current : RevisionKey)
    (hReuse : ReuseAdmissible evidence current) :
    evidence.boundTo = current :=
  hReuse

structure ReCertification where
  previousEvidence : EvidenceRef
  targetRevision : RevisionKey
  authorizationRecorded : Prop
  authorizationEstablished : authorizationRecorded
  fullReverificationRecorded : Prop
  fullReverificationEstablished : fullReverificationRecorded
  newClaimId : String
  newProducerVersion : String

def ReCertification.issue (r : ReCertification) : EvidenceRef :=
  { boundTo := r.targetRevision
    claimId := r.newClaimId
    producerVersion := r.newProducerVersion }

/-- Re-certification creates a new evidence reference bound to the target key. -/
theorem recertified_evidence_is_bound_to_target
    (r : ReCertification) :
    (r.issue).boundTo = r.targetRevision := by
  rfl

end Certification
end Struvera
