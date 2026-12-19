import Mathlib

/-!
UTP-002: no unsupported certification.

A mandatory obligation is certifiable only when its state is established.
FAIL and UNRESOLVED are both non-admitting states. This file formalizes
admission policy; it does not decide whether an external engineering claim
is true.
-/

namespace Struvera
namespace Certification

inductive ObligationState
  | established
  | failed
  | unresolved
  deriving DecidableEq, Repr

def AllMandatoryEstablished
    (mandatory : List String)
    (stateOf : String → ObligationState) : Prop :=
  ∀ id, id ∈ mandatory → stateOf id = .established

def Certified
    (mandatory : List String)
    (stateOf : String → ObligationState) : Prop :=
  AllMandatoryEstablished mandatory stateOf

/-- UTP-002: an unresolved mandatory obligation blocks certification. -/
theorem unresolved_mandatory_blocks_certification
    (mandatory : List String)
    (stateOf : String → ObligationState)
    (id : String)
    (hMember : id ∈ mandatory)
    (hUnresolved : stateOf id = .unresolved) :
    ¬ Certified mandatory stateOf := by
  intro hCertified
  have hEstablished := hCertified id hMember
  rw [hUnresolved] at hEstablished
  cases hEstablished

/-- A demonstrated failure also blocks certification. -/
theorem failed_mandatory_blocks_certification
    (mandatory : List String)
    (stateOf : String → ObligationState)
    (id : String)
    (hMember : id ∈ mandatory)
    (hFailed : stateOf id = .failed) :
    ¬ Certified mandatory stateOf := by
  intro hCertified
  have hEstablished := hCertified id hMember
  rw [hFailed] at hEstablished
  cases hEstablished

/-- Certification entails that every declared mandatory item is established. -/
theorem certification_has_no_unresolved_mandatory
    (mandatory : List String)
    (stateOf : String → ObligationState)
    (h : Certified mandatory stateOf) :
    ∀ id, id ∈ mandatory → stateOf id = .established :=
  h

end Certification
end Struvera
