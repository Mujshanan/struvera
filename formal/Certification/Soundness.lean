import Mathlib
import Struvera.Certification.Contracts

/-!
UTP-005: compositional soundness and the trusted computing base.

The theorem is conditional on explicit refinement contracts from admitted
evidence propositions to distinct semantic propositions. It does not establish
those contracts for external software or physical systems.
-/

namespace Struvera
namespace Certification

/-- Semantic claims are distinct from the propositions stored in the contract. -/
structure SemanticModel (g : GovernanceContract) where
  projectIdentity : Prop
  requirements : Prop
  codeApplicability : Prop
  uncertainty : Prop
  geometry : Prop
  topology : Prop
  candidateTraceability : Prop
  systemApplicability : Prop
  modelValidity : Prop
  execution : Prop
  response : Prop
  numericalChecks : Prop
  codeCalculations : Prop
  detailing : Prop
  systemComposition : Prop
  evidence : Prop
  calAdmission : Prop
  engineerAuthorization : Prop
  revisionIntegrity : Prop

/-- The intended semantic conclusion of a sound certification. -/
structure SemanticObligations {g : GovernanceContract}
    (s : SemanticModel g) : Prop where
  projectIdentity : s.projectIdentity
  requirements : s.requirements
  codeApplicability : s.codeApplicability
  uncertainty : s.uncertainty
  geometry : s.geometry
  topology : s.topology
  candidateTraceability : s.candidateTraceability
  systemApplicability : s.systemApplicability
  modelValidity : s.modelValidity
  execution : s.execution
  response : s.response
  numericalChecks : s.numericalChecks
  codeCalculations : s.codeCalculations
  detailing : s.detailing
  systemComposition : s.systemComposition
  evidence : s.evidence
  calAdmission : s.calAdmission
  engineerAuthorization : s.engineerAuthorization
  revisionIntegrity : s.revisionIntegrity

/-- Project evidence propositions refine to their declared semantic meanings. -/
structure ProjectSoundness {g : GovernanceContract} (s : SemanticModel g) : Prop where
  identity : g.computation.design.project.projectIdentityValid -> s.projectIdentity
  requirements : g.computation.design.project.requirementsComplete -> s.requirements
  code : g.computation.design.project.codeApplicable -> s.codeApplicability
  uncertainty : g.computation.design.project.uncertaintyDeclared -> s.uncertainty

/-- Design evidence propositions refine to their declared semantic meanings. -/
structure DesignSoundness {g : GovernanceContract} (s : SemanticModel g) : Prop where
  geometry : g.computation.design.geometryValid -> s.geometry
  topology : g.computation.design.topologyValid -> s.topology
  candidate : g.computation.design.candidateTraceable -> s.candidateTraceability
  applicability : g.computation.design.systemApplicable -> s.systemApplicability
  model : g.computation.design.modelValid -> s.modelValidity

/-- Computation evidence propositions refine to engineering semantic meanings. -/
structure ComputationSoundness {g : GovernanceContract} (s : SemanticModel g) : Prop where
  execution : g.computation.executionAuthentic -> s.execution
  response : g.computation.responseVerified -> s.response
  numerical : g.computation.numericalChecksValid -> s.numericalChecks
  code : g.computation.codeCalculationsValid -> s.codeCalculations
  detailing : g.computation.detailingValid -> s.detailing
  composition : g.computation.systemCompositionValid -> s.systemComposition

/-- Governance evidence propositions refine to governance semantic meanings. -/
structure GovernanceSoundness {g : GovernanceContract} (s : SemanticModel g) : Prop where
  evidence : g.evidenceComplete -> s.evidence
  cal : g.calAdmitted -> s.calAdmission
  authorization : g.engineerApproved -> s.engineerAuthorization
  revision : g.revisionIntegrity -> s.revisionIntegrity

/-- Complete TCB: each certification layer supplies its refinement contract. -/
structure TrustedComputingBase (g : GovernanceContract) where
  semantics : SemanticModel g
  project : ProjectSoundness semantics
  design : DesignSoundness semantics
  computation : ComputationSoundness semantics
  governance : GovernanceSoundness semantics

/-- UTP-005: admitted evidence entails semantic obligations only under the
explicit soundness contracts of all four TCB layers. -/
theorem compositional_soundness
    (g : GovernanceContract)
    (tcb : TrustedComputingBase g)
    (h : CertifiedDecision g) :
    SemanticObligations tcb.semantics := by
  rcases h with ⟨hp, hr, hc, hu, hg, ht, hct, ha, hm,
    he, hresp, hn, hcode, hd, hcomp, hev, hcal, hauth, hrev⟩
  exact
    ⟨ tcb.project.identity hp
    , tcb.project.requirements hr
    , tcb.project.code hc
    , tcb.project.uncertainty hu
    , tcb.design.geometry hg
    , tcb.design.topology ht
    , tcb.design.candidate hct
    , tcb.design.applicability ha
    , tcb.design.model hm
    , tcb.computation.execution he
    , tcb.computation.response hresp
    , tcb.computation.numerical hn
    , tcb.computation.code hcode
    , tcb.computation.detailing hd
    , tcb.computation.composition hcomp
    , tcb.governance.evidence hev
    , tcb.governance.cal hcal
    , tcb.governance.authorization hauth
    , tcb.governance.revision hrev
    ⟩

/-- The TCB cannot be constructed without all four layer contracts. -/
theorem tcb_requires_all_layers
    (g : GovernanceContract)
    (tcb : TrustedComputingBase g) :
    ProjectSoundness tcb.semantics ∧
    DesignSoundness tcb.semantics ∧
    ComputationSoundness tcb.semantics ∧
    GovernanceSoundness tcb.semantics :=
  ⟨tcb.project, tcb.design, tcb.computation, tcb.governance⟩

end Certification
end Struvera
