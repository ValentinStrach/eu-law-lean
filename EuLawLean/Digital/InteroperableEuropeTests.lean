import EuLawLean.Digital.InteroperableEurope

/-!
# Tests for Regulation (EU) 2024/903 (Interoperable Europe Act)

Dates of the Regulation are checked against the Official Journal (OJ L, 2024/903, 22.3.2024) and
Art. 23. Services, decisions, solutions, sandboxes and votes are illustrative. Holiday lists are
empty (weekends only). 2 March 2026 is a Monday; 28 February 2026 is a Saturday.
-/

namespace EuLaw.Digital.InteroperableEuropeTests

open EuLaw.Time EuLaw.Digital.InteroperableEurope
open EuLaw.Institutions (MemberState)

/-! ## Timeline (Arts. 3(5), 12(10), 20(5), 23) -/

#guard entryIntoForce = ⟨2024, 4, 11⟩
#guard appliesFrom 4 1 = ⟨2024, 7, 12⟩
#guard appliesFrom 3 1 = ⟨2025, 1, 12⟩
#guard appliesFrom 3 4 = ⟨2025, 1, 12⟩
-- Art. 3(5) is not deferred: the Board's guidelines duty applies from 12 July 2024.
#guard appliesFrom 3 5 = ⟨2024, 7, 12⟩
#guard appliesFrom 17 5 = ⟨2025, 1, 12⟩
#guard appliesFrom 15 4 = ⟨2024, 7, 12⟩
#guard !applies 4 1 ⟨2024, 7, 11⟩
#guard applies 4 1 ⟨2024, 7, 12⟩
#guard !applies 3 1 ⟨2025, 1, 11⟩
#guard applies 3 1 ⟨2025, 1, 12⟩
#guard !designationDue ⟨2024, 12, 31⟩
#guard designationDue ⟨2025, 1, 12⟩
#guard assessmentGuidelinesDue = ⟨2025, 1, 12⟩
#guard sandboxImplementingActsDue = ⟨2025, 4, 12⟩
#guard applicationReportDue 0 = ⟨2028, 1, 12⟩
#guard applicationReportDue 1 = ⟨2032, 1, 12⟩
#guard applicationReportDue 2 = ⟨2036, 1, 12⟩
-- Art. 20(7): the annual report and the application report coincide in 2028 and 2032.
#guard reportsMayBeCombined 2028
#guard !reportsMayBeCombined 2030
#guard reportsMayBeCombined 2032

/-! ## Scope (Arts. 1(2), 2(2), 2(15), 18) -/

-- A cross-border e-procurement platform run by a German public sector body.
def eProcurement : Service :=
  { provider := .publicSectorBody .germany, digital := true, recipientsInUnion := true,
    interaction := .acrossMemberStateBorders, viaNetworkAndInformationSystems := true }

-- A purely domestic municipal parking app.
def parkingApp : Service := { eProcurement with interaction := .domesticOnly }

-- A Commission system exchanging data among Union agencies.
def agencyExchange : Service :=
  { eProcurement with provider := .unionEntity, interaction := .amongUnionEntities }

-- A private provider's service.
def privateService : Service := { eProcurement with provider := .other }

#guard eProcurement.isTransEuropean
#guard !parkingApp.isTransEuropean
#guard agencyExchange.isTransEuropean
#guard !privateService.isTransEuropean
#guard inScope (.publicSectorBody .france) eProcurement
#guard !inScope .other eProcurement
#guard coordinatorRequired .unionEntity agencyExchange .manages
-- Art. 18 lists "regulates, provides or manages", not "implements".
#guard !coordinatorRequired .unionEntity agencyExchange .implements
#guard !coordinatorRequired (.publicSectorBody .italy) eProcurement .provides

-- A technical data-format requirement for cross-border tenders.
def formatRule : Requirement :=
  { form := .obligation, nature := .technical, setBy := .publicSectorBody .germany,
    services := [eProcurement], affectsCrossBorderInteroperability := true }

-- The same rule for the domestic app only.
def domesticRule : Requirement := { formatRule with services := [parkingApp] }

#guard formatRule.isBinding
#guard !domesticRule.isBinding
#guard !({ formatRule with affectsCrossBorderInteroperability := false } : Requirement).isBinding

/-! ## Interoperability assessment (Art. 3 and the Annex) -/

def decision : Decision :=
  { author := .publicSectorBody .germany, requirements := [formatRule], change := .new,
    date := ⟨2026, 3, 2⟩, alreadyAssessed := false, implementedByUnionEntitySolutions := false }

#guard assessmentRequired decision
#guard assessmentRequired { decision with change := .substantiallyModified }
#guard !assessmentRequired { decision with change := .minorModification }
#guard !assessmentRequired { decision with requirements := [domesticRule] }
-- Art. 23(2): no duty for a decision taken before 12 January 2025.
#guard !assessmentRequired { decision with date := ⟨2024, 11, 4⟩ }
-- Art. 3(1), second subparagraph: the public sector body need not repeat the assessment.
#guard !assessmentRequired { decision with alreadyAssessed := true }
#guard !assessmentRequired { decision with implementedByUnionEntitySolutions := true }
-- Read literally, the exemption does not cover Union entities.
#guard assessmentRequired { decision with author := .unionEntity, alreadyAssessed := true }
#guard assessmentPermitted .unionEntity
#guard !assessmentPermitted .other

def assessment : Assessment :=
  { effectsAssessed := true, stakeholdersIdentified := true, solutionsIdentified := true,
    recipientsConsulted := true, completedOn := ⟨2026, 2, 20⟩ }

def report : Report :=
  { items := annexChecklist, otherSolutionsApplicable := true, machineReadable := true,
    facilitatesAutomatedTranslation := true, onOfficialWebsite := true, sharedWithBoard := true }

-- A report without "other relevant solutions" where none are applicable.
def shortReport : Report :=
  { report with items := annexChecklist.filter (· != .otherSolutions),
                otherSolutionsApplicable := false }

#guard report.compliant
#guard shortReport.compliant
#guard !({ shortReport with otherSolutionsApplicable := true } : Report).compliant
#guard !({ report with sharedWithBoard := false } : Report).compliant
#guard !({ report with items := [.reportingBody, .initiative] } : Report).complete
#guard assessmentCompliant decision assessment report
-- Art. 3(4): the recipients must be consulted.
#guard !assessmentCompliant decision { assessment with recipientsConsulted := false } report
-- Art. 3(1): the assessment must come before the decision.
#guard !assessmentCompliant decision { assessment with completedOn := ⟨2026, 3, 3⟩ } report
#guard art3Satisfied decision (some (assessment, report))
#guard !art3Satisfied decision none
#guard art3Satisfied { decision with change := .unchanged } none

/-! ## Sharing and reuse (Art. 4) -/

def solution : Solution :=
  { owner := .publicSectorBody .austria, supportsTransEuropeanService := true,
    withinPublicTask := true, publicTaskDefinedByLaw := false, publicTaskScopeTransparent := true,
    thirdPartyIPRRestrictsSharing := false, thirdPartyIPRRestrictsAdaptation := false,
    restrictedCriticalInfrastructure := false, restrictedDefenceOrSecurity := false,
    publishedOnPortal := false }

#guard mustShare solution (.publicSectorBody .slovenia)
#guard mustShare solution .unionEntity
#guard !mustShare solution .other
#guard exceptions solution = []
#guard !mustShare { solution with thirdPartyIPRRestrictsSharing := true } .unionEntity
#guard !mustShare { solution with restrictedDefenceOrSecurity := true } .unionEntity
#guard exceptions { solution with restrictedCriticalInfrastructure := true } =
  [.criticalInfrastructureInformation]
-- Art. 4(1)(a): outside the public task; an administrative-practice task must be transparent.
#guard !mustShare { solution with withinPublicTask := false } .unionEntity
#guard mustShare { solution with withinPublicTask := false, publicTaskScopeTransparent := false } .unionEntity
#guard !mustShare { solution with withinPublicTask := false, publicTaskDefinedByLaw := true, publicTaskScopeTransparent := false } .unionEntity
-- Art. 4(3): publication on the portal fulfils the duty and lifts Art. 4(2).
#guard shareDutyFulfilled { solution with publishedOnPortal := true } false
#guard !shareDutyFulfilled solution false
#guard mustSpecifyConditions solution
#guard !mustSpecifyConditions { solution with publishedOnPortal := true }
-- Art. 4(4): adaptation, and publication of the adapted version.
#guard mayAdapt solution
#guard !mayAdapt { solution with thirdPartyIPRRestrictsAdaptation := true }
#guard adaptedMustBePublished { solution with publishedOnPortal := true }
#guard !adaptedMustBePublished solution
-- Art. 4(6): open source first, among equivalent solutions.
#guard prioritised ⟨false⟩ ⟨true⟩ true
#guard !prioritised ⟨false⟩ ⟨true⟩ false
#guard !prioritised ⟨true⟩ ⟨false⟩ true

/-! ## Enablers (Arts. 5 to 8) -/

#guard translationsComplete EuLaw.Institutions.OfficialJournal.officialLanguages
#guard !translationsComplete [.en, .fr, .de]
#guard eifProcedureValid [.developedByBoard, .submittedToCommission, .adoptedByCommission, .publishedInOJ]
#guard eifProcedureValid [.developedByBoard, .submittedToCommission]
#guard !eifProcedureValid [.adoptedByCommission, .publishedInOJ]
#guard specialisedFrameworkValid true true
#guard !specialisedFrameworkValid false true
#guard !labelled []
#guard labelled [.recommend]
#guard !labelled [.recommend, .withdraw]
#guard labelled [.recommend, .withdraw, .recommend]
#guard portalCompliant portalFunctions true
#guard !portalCompliant portalFunctions false
#guard !portalCompliant [.interoperableEuropeSolutions] true

def portalSolution : PortalSolution :=
  { thirdPartyRightsPreventUse := false, containsPersonalOrConfidentialData := false,
    highAlignment := true, reuseLicence := false, openSource := true, regularlyMaintained := true }

#guard portalAdmissible portalSolution
#guard !portalAdmissible { portalSolution with openSource := false }
#guard portalAdmissible { portalSolution with openSource := false, reuseLicence := true }
#guard !portalAdmissible { portalSolution with regularlyMaintained := false }

/-! ## Support measures and sandboxes (Arts. 9, 11, 12, 14) -/

#guard supportProjectComplete [.existingSolutions, .missingSolutions, .otherSupportMeasures]
#guard !supportProjectComplete [.existingSolutions]

-- Three public sector bodies (two Belgian, one Dutch) and a private company, processing
-- personal data. Art. 11(4) sets no condition on the Member States involved.
def sandbox : Sandbox :=
  { participants := [.publicSectorBody .belgium, .publicSectorBody .netherlands,
      .publicSectorBody .belgium, .other],
    processesPersonalData := true, established := ⟨2025, 2, 15⟩ }

-- Two public sector bodies only.
def smallSandbox : Sandbox :=
  { sandbox with participants := [.publicSectorBody .estonia, .publicSectorBody .finland] }

-- Led by a Union entity with a public sector body.
def euSandbox : Sandbox :=
  { sandbox with participants := [.unionEntity, .publicSectorBody .portugal] }

#guard supervisors sandbox = [.nationalDPA .belgium, .nationalDPA .netherlands]
#guard supervisors euSandbox = [.edps, .nationalDPA .portugal]
#guard supervisors { sandbox with processesPersonalData := false } = []
#guard authorisationRequired sandbox
#guard validJointRequest sandbox
#guard mayBeEstablished sandbox true true
#guard !mayBeEstablished sandbox false true
#guard !mayBeEstablished smallSandbox true true
#guard !authorisationRequired euSandbox
#guard mayBeEstablished euSandbox false false
#guard maxParticipationEnd sandbox false = ⟨2027, 2, 15⟩
#guard maxParticipationEnd sandbox true = ⟨2028, 2, 15⟩
#guard participationWithinLimit sandbox false ⟨2027, 2, 15⟩
#guard !participationWithinLimit sandbox false ⟨2027, 2, 16⟩
#guard participationWithinLimit sandbox true ⟨2027, 12, 31⟩
#guard planComplete sandbox (requiredPlanElements true)
#guard !planComplete sandbox (requiredPlanElements false)
#guard planComplete { sandbox with processesPersonalData := false } (requiredPlanElements false)
#guard furtherProcessingAllowed furtherProcessingConditions
#guard !furtherProcessingAllowed (furtherProcessingConditions.filter (· != .logs))

-- Art. 14: peer review of a Croatian body.
#guard expertsEligible .croatia [.slovenia, .hungary]
#guard !expertsEligible .croatia [.croatia, .hungary]
#guard !expertsEligible .croatia []
#guard peerReviewReportDue [] ⟨2026, 3, 2⟩ = ⟨2026, 4, 2⟩
-- Finalised 31 January 2026: the month ends on Saturday 28 February, so the report is due on
-- Monday 2 March (Reg 1182/71 Art. 3(4)).
#guard peerReviewReportDue [] ⟨2026, 1, 31⟩ = ⟨2026, 3, 2⟩

/-! ## Governance (Arts. 15 to 17) -/

#guard boardMembers.length = 28
#guard mandatoryObservers.length = 3
#guard boardAdopts ⟨15, 0, 13⟩
#guard !boardAdopts ⟨14, 0, 0⟩
-- A majority of votes cast is not a majority of the component members.
#guard !boardAdopts ⟨10, 5, 13⟩
#guard boardAdopts ⟨28, 0, 0⟩
#guard (⟨15, 13, 0⟩ : BoardVote).valid
#guard !(⟨15, 14, 0⟩ : BoardVote).valid
#guard boardTasks.length = 22
#guard mayRegister .academic true
#guard !mayRegister .privateStakeholder false

def designation : NationalDesignation :=
  { competentAuthorities := ["Digital Agency", "Interior Ministry"],
    singlePointOfContact := some "Digital Agency", notified := true, madePublic := true }

#guard designationCompliant designation
#guard !designationCompliant { designation with singlePointOfContact := some "Statistics Office" }
#guard !designationCompliant { designation with singlePointOfContact := none }
#guard !designationCompliant { designation with notified := false }

/-! ## Planning and costs (Arts. 19 to 21) -/

#guard agendaCompliant true agendaContents
#guard !agendaCompliant false agendaContents
#guard !agendaCompliant true [.needsAssessment, .synergies]
#guard monitoringTopics.length = 5
#guard budgetCosts.length = 3

end EuLaw.Digital.InteroperableEuropeTests
