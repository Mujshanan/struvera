# UTP-004 — Fail-closed verdict algebra

**Status:** Lean source draft; compilation pending.

## Verdict ordering

\[
ABSTAIN \succ FAIL \succ PASS.
\]

This is an admission ordering, not a ranking of physical severity. ABSTAIN means that the available evidence cannot support a decision; FAIL means a mandatory check has demonstrated non-compliance; PASS means the check's declared obligation is satisfied.

## Binary composition

Define \(a\sqcup b\) as the conservative combination of two check results:

| \(a\) | \(b\) | \(a\sqcup b\) |
|---|---|---|
| PASS | PASS | PASS |
| PASS | FAIL | FAIL |
| FAIL | PASS | FAIL |
| FAIL | FAIL | FAIL |
| Any | ABSTAIN | ABSTAIN |
| ABSTAIN | Any | ABSTAIN |

The operation is:
- commutative;
- associative;
- idempotent;
- fail-closed.

In particular:

\[
a\sqcup b=PASS
\iff
(a=PASS)\land(b=PASS).
\]

Therefore a combined PASS cannot hide a FAIL or ABSTAIN.

## List aggregation

For a finite list of check verdicts:

\[
Aggregate([])=PASS,
\qquad
Aggregate(v::vs)=v\sqcup Aggregate(vs).
\]

The empty list is an algebraic identity only. It is **not** permission to certify a project with no declared checks. Mandatory-check completeness is governed separately by UTP-002 and the project-scope contract.

## Formal source

\`formal/Certification/Verdict.lean\` defines the verdict type, composition, aggregate, and proof obligations for associativity, commutativity, idempotence, ABSTAIN dominance, and the condition that aggregate PASS implies every listed result is PASS.

## Boundary

This theorem proves the behavior of the encoded aggregation policy. It does not prove:
- that all mandatory engineering checks were declared;
- that an external checker computed its verdict correctly;
- that a solver result is physically valid;
- that a CAL response is authentic or correctly scoped.

Those remain separate UTP-001/002/003, CAL, CRT, and engineering-validation obligations.
