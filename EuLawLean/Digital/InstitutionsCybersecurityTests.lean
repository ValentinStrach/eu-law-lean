import EuLawLean.Digital.InstitutionsCybersecurity

/-!
# Tests for Regulation (EU, Euratom) 2023/2841 (cybersecurity at the Union entities)

Dates of the Regulation are checked against the Official Journal text. Entities, votes, times
and incidents are illustrative. Holiday lists are empty (weekends only) unless stated. 2 March
2026 is a Monday; 8 January 2028 is a Saturday; 8 April 2029 and 5 April 2026 are Sundays.
-/

namespace EuLaw.Digital.InstitutionsCybersecurityTests

open EuLaw.Time EuLaw.Digital.InstitutionsCybersecurity
open EuLaw.GDPR.Breach (minuteOf)

/-! ## Timeline (Arts. 5 to 9, 10(14), 21(9), 22(4), 25, 26) -/

#guard entryIntoForce = ⟨2024, 1, 7⟩
#guard reportingGuidelinesDue = ⟨2024, 7, 8⟩
#guard implementationGuidelinesDue = ⟨2024, 9, 8⟩
#guard responseGuidelinesDue = ⟨2025, 1, 8⟩
#guard frameworkDue = ⟨2025, 4, 8⟩
#guard firstMaturityDue = ⟨2025, 7, 8⟩
#guard measuresDue = ⟨2025, 9, 8⟩
#guard planDue = ⟨2026, 1, 8⟩
#guard iicbReportDue 0 = ⟨2025, 1, 8⟩
#guard iicbReportDue 2 = ⟨2027, 1, 8⟩
#guard commissionReportDue 0 = ⟨2027, 1, 8⟩
#guard commissionReportDue 1 = ⟨2029, 1, 8⟩
#guard evaluationDue = ⟨2029, 1, 8⟩

/-! ## Extensions (Art. 12(5)) -/

#guard deadline .framework none = ⟨2025, 4, 8⟩
-- A small agency obtains six more months for its Framework.
#guard deadline .framework (some ⟨2025, 10, 8⟩) = ⟨2025, 10, 8⟩
-- An "extension" to an earlier date leaves the deadline unchanged.
#guard deadline .framework (some ⟨2025, 1, 1⟩) = ⟨2025, 4, 8⟩
-- Arts. 7(1) and 9(1) cannot be extended.
#guard deadline .maturity (some ⟨2025, 12, 31⟩) = ⟨2025, 7, 8⟩
#guard deadline .plan (some ⟨2026, 6, 1⟩) = ⟨2026, 1, 8⟩
-- Counterexample: measures extended to 1 March 2026 fall after the plan deadline, which stays.
#guard deadline .measures (some ⟨2026, 3, 1⟩) = ⟨2026, 3, 1⟩
#guard decide (deadline .plan (some ⟨2026, 3, 1⟩) < deadline .measures (some ⟨2026, 3, 1⟩))

/-! ## Framework and local officer (Art. 6) -/

def fw : Framework :=
  { established := ⟨2025, 3, 31⟩, initialReview := true, overseenByHighestManagement := true,
    coversEntireICT := true, allHazards := true, policies := true, effectivenessMechanisms := true,
    budgetMechanism := true }

def fwLate : Framework := { fw with established := ⟨2025, 6, 2⟩ }
def fwCloudless : Framework := { fw with coversEntireICT := false }

#guard fw.compliant frameworkDue
#guard !fwLate.compliant frameworkDue
#guard fwLate.compliant (deadline .framework (some ⟨2025, 7, 1⟩))
#guard !fwCloudless.compliant frameworkDue
-- Art. 6(4): review every four years; 8 April 2029 is a Sunday.
#guard nextFrameworkReview [] ⟨2025, 4, 8⟩ = ⟨2029, 4, 9⟩
#guard highestManagementLiable true

def lco : LocalOfficer := { appointed := true, notifiedToCertEu := true }
def lcoSla : LocalOfficer := { lco with tasksDelegatedToCertEu := true, serviceLevelAgreement := true }
def lcoNoSla : LocalOfficer := { lco with tasksDelegatedToCertEu := true }

#guard lco.compliant
#guard lcoSla.compliant
#guard !lcoNoSla.compliant
#guard !({ lco with notifiedToCertEu := false } : LocalOfficer).compliant

/-! ## Maturity assessments (Art. 7) -/

#guard nextMaturityAssessment [] ⟨2025, 7, 8⟩ = ⟨2027, 7, 8⟩
#guard maturityScheduleOk [] [⟨2025, 7, 1⟩, ⟨2027, 6, 30⟩, ⟨2029, 6, 1⟩]
#guard !maturityScheduleOk [] [⟨2025, 7, 9⟩]
#guard !maturityScheduleOk [] [⟨2025, 7, 1⟩, ⟨2027, 9, 1⟩]
#guard !maturityScheduleOk [] []

/-! ## Measures (Art. 8) -/

def allYes (_ : Domain) : Bool := true
def noSourceCode : Domain → Bool
  | .sourceCode => false
  | _ => true
def allMeasuresYes (_ : Measure) : Bool := true
def noMfa : Measure → Bool
  | .multifactor => false
  | _ => true
def noSecuredComms : Measure → Bool
  | .securedCommunications => false
  | _ => true

#guard measuresCompliant ⟨2025, 9, 1⟩ measuresDue allYes allYes allMeasuresYes allMeasuresYes
#guard !measuresCompliant ⟨2025, 9, 9⟩ measuresDue allYes allYes allMeasuresYes allMeasuresYes
-- Point (l): source code transparency not possible, so not addressed.
#guard measuresCompliant ⟨2025, 9, 1⟩ measuresDue noSourceCode noSourceCode allMeasuresYes allMeasuresYes
#guard !measuresCompliant ⟨2025, 9, 1⟩ measuresDue noSourceCode allYes allMeasuresYes allMeasuresYes
-- Point (c) of Art. 8(3), multifactor authentication, is unconditional.
#guard !measuresCompliant ⟨2025, 9, 1⟩ measuresDue allYes allYes noMfa noMfa
#guard measuresCompliant ⟨2025, 9, 1⟩ measuresDue allYes allYes noSecuredComms noSecuredComms

/-! ## Plan (Art. 9) -/

def plan : Plan :=
  { maturityAssessed := ⟨2025, 7, 1⟩, approved := ⟨2025, 12, 15⟩, includesMeasures := true,
    includesCrisisPlan := true, submittedToIICB := true }

#guard plan.compliant
#guard !({ plan with approved := ⟨2026, 1, 9⟩ } : Plan).compliant
#guard !({ plan with maturityAssessed := ⟨2025, 12, 20⟩ } : Plan).compliant
#guard !({ plan with includesCrisisPlan := false } : Plan).compliant
-- 8 January 2028 is a Saturday.
#guard nextPlanRevision [] ⟨2026, 1, 8⟩ = ⟨2028, 1, 10⟩

/-! ## IICB (Arts. 10 to 12, 15(1)) -/

#guard memberCount = 18
#guard designators.length = 15
#guard Participant.member.votes
#guard !Participant.observer.votes
#guard !Participant.invited.votes
#guard adopted { yes := 10, no := 8 }
#guard adopted { yes := 5, no := 2 }
#guard !adopted { yes := 9, no := 9 }
#guard adopted { yes := 9, no := 9, chairCasting := some true }
#guard !adopted { yes := 9, no := 9, chairCasting := some false }
#guard !adopted { yes := 0, no := 0, chairCasting := some true }
#guard Vote.valid { yes := 10, no := 8 } memberCount
#guard !Vote.valid { yes := 10, no := 9 } memberCount
#guard writtenProcedureApproved 0
#guard !writtenProcedureApproved 1
#guard meetingsSufficient 3
#guard !meetingsSufficient 2
#guard chairTermEnd ⟨2024, 2, 29⟩ = ⟨2027, 2, 28⟩
#guard nextStrategyAssessment [] ⟨2025, 3, 1⟩ = ⟨2030, 3, 1⟩
#guard complianceVoters (.represented .commission) = 17
#guard complianceVoters .other = 18
#guard headApproved 12
#guard !headApproved 11
#guard measureAvailable .warning true false
#guard !measureAvailable .warning false false
#guard !measureAvailable .reasonedNotification true false
#guard measureAvailable .reasonedNotification true true

/-! ## CERT-EU (Arts. 13, 14, 16) and scope (Art. 2) -/

#guard funding true .baseline = .commissionBudgetLine
#guard funding false .baseline = .annualContribution
#guard funding true .scanning = .costRecovery
#guard Service.projects.needsIICBApproval
#guard !Service.ictSupport.needsIICBApproval
#guard !Instrument.callForAction.adoptedByIICB
#guard Instrument.recommendation.adoptedByIICB
#guard appliesToSystem false false
#guard !appliesToSystem true false
#guard appliesToSystem true true
#guard reportable false true true
#guard !reportable false true false

/-! ## Incidents (Arts. 3(8), 21) -/

def outage : IncidentFacts := { severeDisruptionOrLoss := true, considerableDamageToOthers := false }
def phishing : IncidentFacts := { severeDisruptionOrLoss := false, considerableDamageToOthers := false }
def campaign : IncidentFacts :=
  { severeDisruptionOrLoss := true, considerableDamageToOthers := true,
    entitiesSignificantlyImpacted := 3 }
def overwhelming : IncidentFacts :=
  { severeDisruptionOrLoss := true, considerableDamageToOthers := false,
    exceedsEntityCapacity := true, exceedsCertEuCapacity := true }

#guard outage.significant
#guard !phishing.significant
#guard !outage.major
#guard campaign.major
#guard overwhelming.major
#guard !({ overwhelming with exceedsCertEuCapacity := false } : IncidentFacts).major

-- Awareness on Monday 2 March 2026 at 14:30.
def aware : Nat := minuteOf ⟨2026, 3, 2⟩ 14 30

#guard earlyWarningDeadline aware = minuteOf ⟨2026, 3, 3⟩ 15 0
#guard memberStateDeadline aware = minuteOf ⟨2026, 3, 3⟩ 15 0
#guard notificationDeadline aware = minuteOf ⟨2026, 3, 5⟩ 15 0
-- Notification on 5 March at 10:00; 5 April 2026 is a Sunday, so the final report is due by
-- the end of Monday 6 April, or of 7 April if 6 April (Easter Monday) is a holiday.
#guard finalReportDeadline [] (minuteOf ⟨2026, 3, 5⟩ 10 0) = minuteOf ⟨2026, 4, 7⟩ 0 0
#guard finalReportDeadline [⟨2026, 4, 6⟩] (minuteOf ⟨2026, 3, 5⟩ 10 0) = minuteOf ⟨2026, 4, 8⟩ 0 0

def reports : Reports :=
  { awareAt := aware, earlyWarningAt := some (minuteOf ⟨2026, 3, 3⟩ 9 0),
    notificationAt := some (minuteOf ⟨2026, 3, 5⟩ 10 0),
    finalAt := some (minuteOf ⟨2026, 4, 6⟩ 17 0) }

#guard reports.timely []
#guard !({ reports with earlyWarningAt := some (minuteOf ⟨2026, 3, 3⟩ 15 0) } : Reports).timely []
#guard !({ reports with finalAt := some (minuteOf ⟨2026, 4, 7⟩ 9 0) } : Reports).timely []
#guard !({ reports with notificationAt := none } : Reports).timely []

-- Ongoing incident: progress report by 6 April, handling ends 20 April, final report by
-- 20 May 2026 (a Wednesday).
def ongoing : Reports :=
  { reports with
    ongoing := true, progressAt := some (minuteOf ⟨2026, 4, 6⟩ 12 0),
    handledAt := some (minuteOf ⟨2026, 4, 20⟩ 18 0),
    finalAt := some (minuteOf ⟨2026, 5, 20⟩ 16 0) }

#guard ongoing.timely []
#guard !({ ongoing with progressAt := none } : Reports).timely []
#guard !({ ongoing with finalAt := some (minuteOf ⟨2026, 5, 21⟩ 8 0) } : Reports).timely []

#guard nextSummaryReport [] ⟨2026, 1, 31⟩ = ⟨2026, 4, 30⟩

/-! ## Information sharing (Arts. 17, 18, 20, 22, 23) -/

def noConsent : IdentityDisclosure := { consent := false, alreadyPublic := false }
def pointB : IdentityDisclosure :=
  { noConsent with
    helpsAvoidIncidents := true, endorsedByHead := true,
    explainedInWriting := true, informedBefore := true }

#guard !noConsent.toMemberStates
#guard pointB.toMemberStates
#guard !pointB.toUnionEntities
#guard ({ noConsent with alreadyPublic := true } : IdentityDisclosure).toMemberStates
#guard !({ pointB with informedBefore := false } : IdentityDisclosure).toMemberStates
#guard ({ noConsent with consent := true } : IdentityDisclosure).toUnionEntities
#guard shareWithOtherCounterparts true true
#guard !shareWithOtherCounterparts true false
#guard mayCallExperts true true true false
#guard !mayCallExperts true false true false
#guard crisisPlanComplete (fun _ => true)
#guard !crisisPlanComplete (fun e => e != .exercises)
#guard nextExpertList [] ⟨2026, 3, 2⟩ = ⟨2027, 3, 2⟩

end EuLaw.Digital.InstitutionsCybersecurityTests
