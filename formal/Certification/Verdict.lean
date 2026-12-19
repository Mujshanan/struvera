import Mathlib

/-!
UTP-004: fail-closed verdict algebra.

Aggregation is conservative:
ABSTAIN dominates FAIL, and FAIL dominates PASS.
The algebra governs admission policy only. It does not establish the truth
or completeness of any external engineering check.
-/

namespace Struvera
namespace Certification

inductive Verdict
  | pass
  | fail
  | abstain
  deriving DecidableEq, Repr

/-- Conservative combination of two independently produced verdicts. -/
def combine : Verdict → Verdict → Verdict
  | .abstain, _ => .abstain
  | _, .abstain => .abstain
  | .fail, _ => .fail
  | _, .fail => .fail
  | .pass, .pass => .pass

/-- Empty check sets are neutral; each check is combined conservatively. -/
def aggregate : List Verdict → Verdict
  | [] => .pass
  | v :: vs => combine v (aggregate vs)

def admits (v : Verdict) : Prop :=
  v = .pass

theorem combine_commutative (a b : Verdict) :
    combine a b = combine b a := by
  cases a <;> cases b <;> rfl

theorem combine_associative (a b c : Verdict) :
    combine (combine a b) c = combine a (combine b c) := by
  cases a <;> cases b <;> cases c <;> rfl

theorem combine_idempotent (a : Verdict) :
    combine a a = a := by
  cases a <;> rfl

/-- A single ABSTAIN result cannot be overridden by another verdict. -/
theorem abstain_dominates_right (a : Verdict) :
    combine a .abstain = .abstain := by
  cases a <;> rfl

theorem abstain_dominates_left (a : Verdict) :
    combine .abstain a = .abstain := by
  cases a <;> rfl

/-- A FAIL result dominates PASS, unless ABSTAIN is also present. -/
theorem fail_dominates_pass_right :
    combine .pass .fail = .fail := by
  rfl

theorem fail_dominates_pass_left :
    combine .fail .pass = .fail := by
  rfl

/-- Combined checks admit only when both inputs are PASS. -/
theorem combine_pass_iff (a b : Verdict) :
    combine a b = .pass ↔ a = .pass ∧ b = .pass := by
  cases a <;> cases b <;> simp [combine]

/-- An aggregate beginning with ABSTAIN is ABSTAIN regardless of later checks. -/
theorem aggregate_abstain_head (vs : List Verdict) :
    aggregate (.abstain :: vs) = .abstain := by
  simp [aggregate, combine]

/-- An aggregate beginning with FAIL cannot be PASS. -/
theorem aggregate_fail_head_not_pass (vs : List Verdict) :
    aggregate (.fail :: vs) ≠ .pass := by
  intro h
  cases hTail : aggregate vs <;> simp [aggregate, combine, hTail] at h

/-- Aggregate admission implies that every listed check is PASS. -/
theorem aggregate_pass_implies_all_pass :
    ∀ vs : List Verdict,
      aggregate vs = .pass → ∀ v, v ∈ vs → v = .pass := by
  intro vs
  induction vs with
  | nil =>
      intro h v hv
      simp at hv
  | cons head tail ih =>
      intro h v hv
      have hHeadTail := (combine_pass_iff head (aggregate tail)).mp h
      rcases List.mem_cons.mp hv with hEq | hMem
      · exact hEq.trans hHeadTail.1
      · exact ih hHeadTail.2 v hMem

end Certification
end Struvera
