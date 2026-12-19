import Mathlib
import Struvera.Certification.Verdict

/-!
UTP-007: adversarial admission and replay-safe nonce reservation.

This is a sequential state-machine specification. It does not implement a
persistent or concurrent nonce store, cryptography, parser, or trust registry.
Those remain external implementation and assurance obligations.
-/

namespace Struvera
namespace Certification

/-- A minimal abstract replay ledger. Production storage must be durable. -/
structure NonceLedger where
  used : List String
  deriving DecidableEq, Repr

/-- Reserve a nonce exactly once in the sequential reference model. -/
def reserveNonce (ledger : NonceLedger) (nonce : String) :
    Option NonceLedger :=
  if nonce ∈ ledger.used then
    none
  else
    some ⟨nonce :: ledger.used⟩

/-- UTP-007: a nonce already present in the ledger is rejected. -/
theorem replayed_nonce_rejected
    (ledger : NonceLedger)
    (nonce : String)
    (hUsed : nonce ∈ ledger.used) :
    reserveNonce ledger nonce = none := by
  simp [reserveNonce, hUsed]

/-- UTP-007: a fresh nonce can be reserved in the sequential model. -/
theorem fresh_nonce_reserved
    (ledger : NonceLedger)
    (nonce : String)
    (hFresh : nonce ∉ ledger.used) :
    reserveNonce ledger nonce = some ⟨nonce :: ledger.used⟩ := by
  simp [reserveNonce, hFresh]

/-- Every successful reservation places the nonce in the resulting ledger. -/
theorem successful_reservation_records_nonce
    (ledger : NonceLedger)
    (nonce : String)
    (next : NonceLedger)
    (hReserve : reserveNonce ledger nonce = some next) :
    nonce ∈ next.used := by
  simp [reserveNonce] at hReserve
  split at hReserve
  · simp at hReserve
  · cases hReserve
    simp

/-- A stage may be valid, invalid, or unavailable; unavailable is not PASS. -/
inductive GateState
  | valid
  | invalid
  | unavailable
  deriving DecidableEq, Repr

/-- Known invalidity is FAIL; missing or unavailable evidence is ABSTAIN. -/
def gateVerdict : GateState → Verdict
  | .valid => .pass
  | .invalid => .fail
  | .unavailable => .abstain

/-- UTP-007: unavailable evidence cannot be admitted. -/
theorem unavailable_gate_abstains :
    gateVerdict .unavailable = Verdict.abstain := by
  rfl

/-- UTP-007: invalid evidence cannot be admitted. -/
theorem invalid_gate_fails :
    gateVerdict .invalid = Verdict.fail := by
  rfl

/-- The admission contract requires every independent gate to PASS. -/
def allGatesPass (gates : List GateState) : Prop :=
  ∀ gate ∈ gates, gate = .valid

/-- If any required gate is unavailable, the gate set is not all-PASS. -/
theorem unavailable_blocks_all_pass
    (gates : List GateState)
    (gate : GateState)
    (hMember : gate ∈ gates)
    (hUnavailable : gate = .unavailable) :
    ¬ allGatesPass gates := by
  intro hAll
  have hValid := hAll gate hMember
  rw [hUnavailable] at hValid
  cases hValid

/-- If any required gate is invalid, the gate set is not all-PASS. -/
theorem invalid_blocks_all_pass
    (gates : List GateState)
    (gate : GateState)
    (hMember : gate ∈ gates)
    (hInvalid : gate = .invalid) :
    ¬ allGatesPass gates := by
  intro hAll
  have hValid := hAll gate hMember
  rw [hInvalid] at hValid
  cases hValid

end Certification
end Struvera
