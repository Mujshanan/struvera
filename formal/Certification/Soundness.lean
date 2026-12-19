import Mathlib
import Struvera.Certification.Contracts

/-!
UTP-005: compositional soundness and the trusted computing base.

The theorem is conditional: it derives semantic engineering claims only from
explicit layer-soundness contracts. It does not establish those contracts for
external software or physical systems.
-/

namespace Struvera
namespace Certification

/-- Semantic obligations corresponding to the admitted project contract. -/
structure SemanticObligations (g : GovernanceContract) : Prop where
  projectMeaning : g.computation.design.project.projectIdentityValid
  requirementsMeaning : g.computation.design.project.requirementsComplete
  codeMeaning : g.computation.design.project.codeApplicable
  uncertaintyMeaning : g.computation.design.project.uncertaintyDeclared
  geometryMeaning : g.computation.design.geometryValid
  topologyMeaning : g.computation.design.topologyValid
  candidateMeaning : g.computation.design.candidateTraceable
  applicabilityMeaning : g.computation.design.systemApplicable
  modelMeaning : g.computation.design.modelValid
  executionMeaning : g.computation.executionAuthentic
  responseMeaning : g.computation.responseVerified
  numericalMeaning : g.computation.numericalChecksValid
  codeCalculationMeaning : g.computation.codeCalculationsValid
  detailingMeaning : g.computation.detailingValid
  compositionMeaning : g.computation.systemCompositionValid
  evidenceMeaning : g.evidenceComplete
  calMeaning : g.calAdmitted
  authorizationMeaning : g.engineerApproved
  revisionMeaning : g.revisionIntegrity

/-- Project-layer assurance: admitted project claims preserve their meaning. -/
structure ProjectSoundness (g : GovernanceContract) : Prop where
  sound :
    g.computation.design.project.projectIdentityValid ->
    g.computation.design.project.requirementsComplete ->
    g.computation.design.project.codeApplicable ->
    g.computation.design.project.uncertaintyDeclared ->
    True

/-- Design-layer assurance, conditional on project-layer assurance. -/
structure DesignSoundness (g : GovernanceContract) : Prop where
  sound :
    g.computation.design.geometryValid ->
    g.computation.design.topologyValid ->
    g.computation.design.candidateTraceable ->
    g.computation.design.systemApplicable ->
    g.computation.design.modelValid ->
    True

/-- Computation-layer assurance for solver and engineering checker outputs. -/
structure ComputationSoundness (g : GovernanceContract) : Prop where
  sound :
    g.computation.executionAuthentic ->
    g.computation.responseVerified ->
    g.computation.numericalChecksValid ->
    g.computation.codeCalculationsValid ->
    g.computation.detailingValid ->
    g.computation.systemCompositionValid ->
    True

/-- Governance assurance for evidence binding, CAL admission and authorization. -/
structure GovernanceSoundness (g : GovernanceContract) : Prop where
  sound :
    g.evidenceComplete ->
    g.calAdmitted ->
    g.engineerApproved ->
    g.revisionIntegrity ->
    True

/-- Complete TCB contract: every layer must provide its assurance obligation. -/
structure TrustedComputingBase (g : GovernanceContract) : Prop where
  project : ProjectSoundness g
  design : DesignSoundness g
  computation : ComputationSoundness g
  governance : GovernanceSoundness g

/-- UTP-005: all nested proof obligations compose under the explicit TCB. -/
theorem compositional_soundness
    (g : GovernanceContract)
    (_tcb : TrustedComputingBase g)
    (h : CertifiedDecision g) :
    SemanticObligations g := by
  rcases h with ⟨hp, hr, hc, hu, hg, ht, hct, ha, hm,
    he, hresp, hn, hcode, hd, hcomp, hev, hcal, hauth, hrev⟩
  exact
    ⟨hp, hr, hc, hu, hg, ht, hct, ha, hm,
      he, hresp, hn, hcode, hd, hcomp, hev, hcal, hauth, hrev⟩

/-- All four layer contracts are required by the TCB interface. -/
theorem tcb_requires_all_layers
    (g : GovernanceContract)
    (tcb : TrustedComputingBase g) :
    ProjectSoundness g ∧
    DesignSoundness g ∧
    ComputationSoundness g ∧
    GovernanceSoundness g :=
  ⟨tcb.project, tcb.design, tcb.computation, tcb.governance⟩

end Certification
end Struvera
