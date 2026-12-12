import EuLawLean.Climate.CarbonCertificationAudits

/-! # Carbon certification scheme cases under Commission Implementing Regulation 2025/2358 -/

namespace EuLaw.Climate.CarbonCertificationAudits.Tests

open EuLaw.Time

#guard entryIntoForce == ⟨2025, 12, 11⟩
#guard (Finding.incorrectDocumentation 10 100).severity == none
#guard (Finding.incorrectDocumentation 11 100).severity == some .major
#guard (Finding.incorrectDocumentation 1 4).severity == some .major
#guard (Finding.incorrectDocumentation 1 0).severity == none
#guard mostSevere [.incorrectDocumentation 10 100, .withheldRelevantInformation] == some .major
#guard mostSevere [.majorBreach, .falsifiedGHGData] == some .critical
#guard initialAction [.isolatedLimitedLapseWithoutSystemicFailure] == .requireMinorRemediation
#guard initialAction [.majorBreach] == .refuse
#guard initialAction [.deliberatelyMisdescribed] == .refuseWithWaitingPeriod

-- The finding is made on 1 January. A 5 January suspension notice puts day 90 on a
-- Sunday. Where the next Monday is a public holiday, the last day is Tuesday 7 April.
private def found : Date := ⟨2026, 1, 1⟩
private def notice : Date := ⟨2026, 1, 5⟩
private def holidays : List Date := [⟨2026, 4, 6⟩]
private def follow (asOf : Date) (remedy : Option Date := none) : FollowUp :=
  existingAction holidays found (some notice) remedy asOf [.undeclaredOtherScheme]
#guard majorDeadline [] notice == ⟨2026, 4, 6⟩
#guard majorDeadline holidays notice == ⟨2026, 4, 7⟩
#guard follow ⟨2025, 12, 31⟩ == .noFinding
#guard follow ⟨2026, 1, 3⟩ == .suspended
#guard follow ⟨2026, 4, 7⟩ == .suspended
#guard follow ⟨2026, 4, 8⟩ == .withdrawn
#guard follow ⟨2026, 4, 8⟩ (some ⟨2026, 4, 7⟩) == .timelyRemedy
#guard follow ⟨2026, 4, 8⟩ (some ⟨2026, 4, 8⟩) == .withdrawn
#guard follow ⟨2026, 4, 3⟩ (some ⟨2026, 4, 7⟩) == .suspended
#guard majorFollowUp [] found none none ⟨2027, 1, 1⟩ == .suspended
#guard existingAction holidays found none none found [.criticalBreach] == .withdrawn
#guard minorDeadlineValid [] notice ⟨2027, 1, 5⟩
#guard !minorDeadlineValid [] notice ⟨2027, 1, 6⟩
#guard !minorDeadlineValid [] notice ⟨2026, 1, 4⟩
#guard operatorRetentionThrough ⟨2035, 5, 21⟩ none == ⟨2040, 5, 21⟩
#guard operatorRetentionThrough ⟨2035, 5, 21⟩ (some ⟨2043, 5, 21⟩) == ⟨2043, 5, 21⟩
#guard (Listing.formerBody ⟨2027, 2, 1⟩).minimumThrough == ⟨2029, 2, 1⟩
#guard (Listing.operator .terminated ⟨2027, 2, 1⟩).minimumThrough == ⟨2030, 2, 1⟩

-- A predecessor failed an initial audit. The exception after *more than* three years
-- changes the scope of the next audit. An independent early exit can still bar admission.
private def disclosed : Disclosure := ⟨true, true, true, true⟩
private def previous : PriorScheme := ⟨some ⟨2027, 6, 15⟩, false, false, false, false⟩
private def afterThree : Date := ⟨2030, 6, 16⟩
#guard admission ⟨2030, 6, 15⟩ disclosed [previous] == .exclude
#guard admission afterThree disclosed [previous] == .auditEarlierShortcomings
#guard admission ⟨2030, 6, 15⟩ disclosed [{previous with ceasedAndPreventedReapplication := true}]
  == .auditEarlierShortcomings
#guard admission afterThree disclosed [{previous with exitedBeforeFirstRecertification := true}] == .exclude
#guard admission afterThree disclosed [{previous with
  exitedBeforeFirstRecertification := true
  unavoidableOrNecessaryReasonProved := true}] == .auditEarlierShortcomings
#guard admission afterThree disclosed [{previous with
  exitedBeforeFirstRecertification := true
  unavoidableOrNecessaryReasonProved := true, exitCausedByCriticalMajorOrNeglect := true}] == .exclude
#guard admission afterThree {disclosed with fiveYearSanctionDecisions := false} [previous] == .exclude
#guard admission afterThree disclosed [previous, {previous with failedCertificationAudit := some ⟨2030, 3, 1⟩}]
  == .exclude
#guard admission afterThree disclosed [] == .audit

private def body : Body := {
  recognisedByNationalAuthorityForScope := false
  nationallyAccreditedForSchemeScopeISO17065 := true
  verifiesInternallyOrUnderDirectControl := true
  verificationStandards17029And14065 := true
  outsideResourcesQualified := true
  priorRelevantAccreditationConsidered := true
  teamAppointedUnderStandardsAndCompetent := true
  singleAuditor := true
  soleAuditorCanLead := true
  independentJudgementByRotationOrOtherBestPractice := true
  frameworkCompetenceIndependenceAndPublicInterest := true
}
private def auditor : Auditor := ⟨true, true, false, 24, false, true, true, true, true, true, true⟩
private def documented : AuditDocuments := ⟨true, true, false, false, false, false⟩
private def audit : InitialAudit := ⟨true, true, true, true, true, true, true, true⟩
private def application : IndividualFile where
  applied := afterThree
  audited := ⟨2030, 7, 1⟩
  recognisedSchemeAndApplicableMethod := true
  currentSchemeReapplicationFrom := none
  disclosure := disclosed
  priorSchemes := [previous]
  earlierShortcomingsAudited := true
  audit := audit
  documents := documented
  body := body
  auditors := [auditor]
  verifiesSoilOrganicCarbon := false
  findings := []

#guard application.mayJoin
#guard !({application with auditors := []} : IndividualFile).mayJoin
private def multi : IndividualFile := {application with
  body := {body with singleAuditor := false}
  auditors := [auditor, {auditor with equivalentCapacityProved := true, lifeCycleExperienceMonths := 12}]}
#guard multi.mayJoin
#guard !({multi with auditors := [auditor, {auditor with freeOfOtherConflicts := false}]} : IndividualFile).mayJoin
#guard !({application with currentSchemeReapplicationFrom := some ⟨2030, 6, 17⟩} : IndividualFile).mayJoin
#guard ({application with currentSchemeReapplicationFrom := some afterThree} : IndividualFile).mayJoin
#guard !({application with documents := {documented with activityPlanInAdvance := false}} : IndividualFile).mayJoin
#guard !({application with earlierShortcomingsAudited := false} : IndividualFile).mayJoin
#guard !({application with findings := [.incorrectDocumentation 11 100]} : IndividualFile).mayJoin
#guard ({application with findings := [.isolatedLimitedLapseWithoutSystemicFailure]} : IndividualFile).mayJoin
#guard !({application with audit := {audit with passedOnSite := false}} : IndividualFile).mayJoin
#guard !({application with audit := {audit with reviewerValidated := false}} : IndividualFile).mayJoin
#guard !({application with body := {body with nationallyAccreditedForSchemeScopeISO17065 := false}} :
  IndividualFile).mayJoin
#guard !teamEligible body {auditor with lifeCycleExperienceMonths := 23} false false
#guard teamEligible body {auditor with lifeCycleExperienceMonths := 12, equivalentCapacityProved := true} false false
#guard !teamEligible {body with soleAuditorCanLead := false} auditor false false
private def recognised : Body := {body with
  nationallyAccreditedForSchemeScopeISO17065 := false, verificationStandards17029And14065 := false
  recognisedByNationalAuthorityForScope := true, soleAuditorCanLead := false}
#guard teamEligible recognised auditor true true
#guard !teamEligible recognised {auditor with soilScienceKnowledge := false} true false
#guard teamEligible recognised {auditor with soilScienceKnowledge := false} false false
#guard !teamEligible recognised {auditor with groupAuditExperience := false} false true
#guard !teamEligible recognised {auditor with consultancyWithOperatorInLastThreeYears := true} false false
#guard !teamEligible recognised {auditor with trainedBeforeAudit := false} false false
#guard !teamEligible {recognised with independentJudgementByRotationOrOtherBestPractice := false} auditor false false

#guard mayCombineWithInitial .recertification true true
#guard !mayCombineWithInitial .recertification true false
#guard !mayCombineWithInitial .recertification false true
#guard !mayCombineWithInitial .monitoring true true
#guard !documented.sufficient .recertification
#guard ({documented with
  monitoringReportInAdvance := true
  netBenefitCalculation := true
  relevantLiabilityAndSustainability := true} : AuditDocuments).sufficient .recertification
#guard !({documented with monitoringReportInAdvance := true, netBenefitCalculation := true} :
  AuditDocuments).sufficient .monitoring
#guard ({documented with monitoringReportInAdvance := true, storedCarbonAndAnyReversals := true} :
  AuditDocuments).sufficient .monitoring
#guard mustProvideAccess .commission true && mustProvideAccess .nationalSupervisor true
#guard !mustProvideAccess .commission false && !mustProvideAccess .other true

-- Sixteen neighbouring agricultural holdings. The risk-based initial sample contains four;
-- one random holding must also account for at least one quarter of their sampled area.
private def method := FarmingMethod.agricultureAndAgroforestryOnMineralSoils
private def farms : List Member := (List.range' 1 16).map (fun id => ⟨id, 100, method⟩)
private def request : GroupRequest := ⟨true, true, true, true, true, true, true, method⟩
private def groupDay : Date := ⟨2027, 4, 13⟩
private def pick (id : Nat) (random : Bool) (visit : Visit := .onSite)
    (findings : List Finding := []) : Pick := ⟨id, random, visit, findings⟩
private def first : Sample := ⟨[pick 1 true, pick 2 false, pick 3 false, pick 4 false], true, true, true⟩
private def next : Sample := ⟨[pick 5 true, pick 6 false, pick 7 false, pick 8 false], true, true, true⟩
private def review (s : Sample) (extra : Option Sample := none) (systemic : SystemicOutcome := .none) :
    GroupResult := groupAudit groupDay request farms .onSite false 4 s extra systemic
#guard !groupAllowed ⟨2026, 12, 16⟩ request farms
#guard groupAllowed ⟨2026, 12, 17⟩ request farms
#guard !groupAllowed groupDay request [⟨1, 100, method⟩]
#guard groupAllowed groupDay request [⟨1, 100, method⟩, ⟨2, 100, method⟩]
#guard !groupAllowed groupDay {request with responsibleLegalEntityRepresentingOperators := false} farms
#guard !groupAllowed groupDay {request with requestedForCarbonFarming := false} farms
#guard !groupAllowed groupDay {request with similarPedoclimaticCharacteristics := false} farms
#guard !groupAllowed groupDay request [⟨1, 100, method⟩, ⟨2, 100, .afforestation⟩]
#guard !groupAllowed groupDay request [⟨1, 100, method⟩, ⟨1, 100, method⟩]
#guard minimumSample 16 false == 4 && minimumSample 17 false == 5 && minimumSample 16 true == 5
#guard review first == .noGroupSanction
#guard groupAudit groupDay request farms .onSite true 4 first none .none == .inadequateAudit
#guard groupAudit groupDay request farms .onSite false 5 first none .none == .inadequateAudit
#guard review {first with picks := [pick 1 true, pick 2 false, pick 2 true, pick 4 false]} == .inadequateAudit
#guard review {first with picks := [pick 1 true, pick 2 false, pick 3 false, pick 17 false]} == .inadequateAudit
#guard review {first with variedSincePriorVerification := false} == .inadequateAudit
#guard review {first with picks := first.picks.map (fun p => {p with randomlySelected := false})} == .inadequateAudit
private def uneven : List Member := farms.map fun m => if m.id == 1 then {m with area := 99} else m
#guard groupAudit groupDay request uneven .onSite false 4 first none .none == .inadequateAudit
#guard groupAudit groupDay request farms (.desk true true false) false 4 first none .none == .inadequateAudit
#guard review {first with picks := first.picks.map (fun p => {p with visit := .desk true true false})} == .noGroupSanction
#guard review {first with picks := first.picks.map (fun p => {p with visit := .desk true true true})} == .inadequateAudit
private def serious : Sample := {first with
  picks := [pick 1 true .onSite [.falsifiedGHGData], pick 2 false, pick 3 false, pick 4 false]}
#guard review serious == .additionalSampleRequired 4
#guard review serious (some first) == .inadequateAudit
#guard review serious (some {next with picks := next.picks.take 3}) == .inadequateAudit
#guard review serious (some next) == .noGroupSanction
private def repeated : Sample := {next with
  picks := [pick 5 true .onSite [.falsifiedGHGData], pick 6 false, pick 7 false, pick 8 false]}
#guard review serious (some repeated) .suspension == .suspendGroup
#guard review serious (some repeated) .withdrawal == .withdrawGroup
#guard existingAction [] groupDay none none groupDay [.falsifiedGHGData] == .withdrawn

end EuLaw.Climate.CarbonCertificationAudits.Tests
