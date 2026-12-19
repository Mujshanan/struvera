import Mathlib
import Struvera.Certification.RawEnvelopeAdmission

/-!
UTP-010E: refinement of the abstract replay-admission state machine.

The model distinguishes a newly committed admission from exact receipt
recovery, conflicting replay, and an uncertain/unavailable ledger outcome.
It is deliberately sequential and abstract: it does not establish that a
database transaction is durable, linearizable, or correctly implemented.
-/

namespace Struvera
namespace Certification

/-- Immutable replay record. Digests are identifiers in this model; their
cryptographic validity is an external verifier obligation. -/
structure ReplayEntry where
  key : ReplayKey
  rawEnvelopeDigest : String
  canonicalPayloadDigest : String
  provenanceDigest : String
  receiptDigest : String
  deriving DecidableEq, Repr

/-- Replay ledger with one record per replay namespace key. -/
structure DurableReplayLedger where
  entries : List ReplayEntry
  deriving DecidableEq, Repr

/-- Find the prior record for a replay namespace. -/
def findReplayEntry : List ReplayEntry → ReplayKey → Option ReplayEntry
  | [], _ => none
  | entry :: rest, key =>
      if entry.key = key then some entry else findReplayEntry rest key

/-- Exact retry recovery requires the same raw envelope, canonical payload,
provenance, and previously issued receipt. -/
def exactReceiptRecovery (old proposed : ReplayEntry) : Prop :=
  old.key = proposed.key ∧
  old.rawEnvelopeDigest = proposed.rawEnvelopeDigest ∧
  old.canonicalPayloadDigest = proposed.canonicalPayloadDigest ∧
  old.provenanceDigest = proposed.provenanceDigest ∧
  old.receiptDigest = proposed.receiptDigest

/-- Distinct outcomes prevent a recovered receipt from being represented as
a second fresh admission. -/
inductive AtomicAdmissionOutcome where
  | newCommitted (entry : ReplayEntry)
      (ledgerAfter : DurableReplayLedger)
      (entryRecorded : entry ∈ ledgerAfter.entries)
  | recoveredExisting (existing proposed : ReplayEntry)
      (exactMatch : exactReceiptRecovery existing proposed)
  | replayConflict (existing : ReplayEntry)
  | abstainUncertain

/-- Abstract decision procedure.

ledgerAvailable = false represents an unavailable/indeterminate authority.
commitCertain = false represents an unknown transaction outcome. Either
condition fails closed to ABSTAIN. In a real adapter, an unknown commit must
first be resolved by authoritative read-back; this Boolean abstraction does
not model that I/O protocol.
-/
def decideAtomicAdmission
    (ledger : DurableReplayLedger)
    (proposed : ReplayEntry)
    (ledgerAvailable : Bool)
    (commitCertain : Bool) : AtomicAdmissionOutcome :=
  if !ledgerAvailable || !commitCertain then
    .abstainUncertain
  else
    match findReplayEntry ledger.entries proposed.key with
    | none =>
        let next : DurableReplayLedger :=
          ⟨proposed :: ledger.entries⟩
        .newCommitted proposed next (by simp [next])
    | some old =>
        if exactReceiptRecovery old proposed then
          .recoveredExisting old proposed (by simp [exactReceiptRecovery])
        else
          .replayConflict old

/-- The constructor for a fresh-commit outcome carries ledger membership as
an explicit proof field. -/
theorem new_commit_is_recorded
    (entry : ReplayEntry)
    (ledgerAfter : DurableReplayLedger)
    (entryRecorded : entry ∈ ledgerAfter.entries) :
    entry ∈ ledgerAfter.entries :=
  entryRecorded

/-- Recovery preserves the exact receipt identity from the prior record. -/
theorem recovery_preserves_receipt
    (old proposed : ReplayEntry)
    (h : exactReceiptRecovery old proposed) :
    old.receiptDigest = proposed.receiptDigest := by
  rcases h with ⟨_, _, _, _, hReceipt⟩
  exact hReceipt

/-- A replay conflict and a new-commit outcome are distinct constructors. -/
theorem replay_conflict_is_not_new_commit
    (existing : ReplayEntry)
    (ledgerAfter : DurableReplayLedger)
    (hRecorded : existing ∈ ledgerAfter.entries) :
    AtomicAdmissionOutcome.replayConflict existing ≠
      AtomicAdmissionOutcome.newCommitted existing ledgerAfter hRecorded := by
  intro h
  cases h

/-- An unavailable ledger or uncertain commit always yields ABSTAIN. -/
theorem uncertain_state_abstains
    (ledger : DurableReplayLedger)
    (proposed : ReplayEntry) :
    decideAtomicAdmission ledger proposed false true =
        AtomicAdmissionOutcome.abstainUncertain ∧
    decideAtomicAdmission ledger proposed true false =
        AtomicAdmissionOutcome.abstainUncertain := by
  simp [decideAtomicAdmission]

/-- With an empty ledger and a known-available, certain transaction, the
model emits a new-commit outcome containing the proposed entry. -/
theorem empty_ledger_new_commit
    (proposed : ReplayEntry) :
    ∃ next : DurableReplayLedger,
      decideAtomicAdmission ⟨[]⟩ proposed true true =
        AtomicAdmissionOutcome.newCommitted proposed next (by simp) := by
  refine ⟨⟨[proposed]⟩, ?_⟩
  simp [decideAtomicAdmission, findReplayEntry]

end Certification
end Struvera
