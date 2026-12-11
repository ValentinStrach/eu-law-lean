import EuLawLean.Migration.SinglePermit

/-!
# Directive (EU) 2024/1233 (Single Permit, recast): tests

Invented but realistic workers and applications, checked with `#guard`: dates of Arts. 17 to 20,
scope under Art. 3, decision deadlines under Arts. 5 and 8, change of employer and unemployment
under Art. 11, and equal treatment under Art. 12. National choices below are hypothetical.
No public holidays are passed unless stated.
-/

namespace EuLaw.Migration.SinglePermit.Tests

open EuLaw.Time EuLaw.Migration.SinglePermit

/-! ## Dates (Arts. 17 to 20) -/

#guard entryIntoForce == ⟨2024, 5, 20⟩
#guard governingAct ⟨2026, 5, 21⟩ == .dir2011_98 && governingAct ⟨2026, 5, 22⟩ == .dir2024_1233
#guard appliesFrom "11(3)" == some ⟨2026, 5, 21⟩ && appliesFrom "12(1)(e)" == some ⟨2026, 5, 22⟩
#guard appliesFrom "19" == some ⟨2024, 5, 20⟩ && appliesFrom "22" == none
-- Arts. 18(1) and 20: no provision is in both lists.
#guard transposedProvisions.all (fun x => !unchangedProvisions.contains x)
#guard transposedProvisions.length == 31 && unchangedProvisions.length == 27
-- Art. 17(2): statistics for 2027 are due on 30 June 2028 (a Friday), the first deadline.
#guard statisticsDeadline [] 2027 == (⟨2028, 6, 30⟩ : Date).toDays
#guard statisticsDue 2027 && !statisticsDue 2026
#guard commissionReportDeadline == ⟨2029, 5, 21⟩

/-! ## Scope (Arts. 2 and 3) -/

-- An engineer admitted for work.
/-- Test fixture: a worker admitted for the purpose of work (Art. 3(1)(c)). -/
def engineer : Person := { route := some .admittedForWork }
-- A student allowed to work part-time, with a residence permit in the uniform format.
/-- Test fixture: a student admitted for study who may work (Art. 3(1)(b)). -/
def student : Person :=
  { route := some .otherPurposeWorker, student := true, admittedUnder2016_801 := true }
-- A seasonal worker under Directive 2014/36/EU.
/-- Test fixture: a seasonal worker (Art. 3(2)(e)). -/
def seasonal : Person := { route := some .admittedForWork, exclusions := [.seasonalWorker] }
-- A beneficiary of national humanitarian protection allowed to work.
/-- Test fixture: a beneficiary of national protection allowed to work (Art. 3(5)). -/
def humanitarian : Person :=
  { route := some .otherPurposeWorker, exclusions := [.nationalProtectionBeneficiary] }
-- An applicant for national protection.
/-- Test fixture: an applicant for national protection (Art. 3(2)(h)). -/
def protectionApplicant : Person :=
  { route := some .otherPurposeWorker, exclusions := [.nationalProtectionApplicant] }
-- A worker allowed to work on the basis of a national long-stay visa.
/-- Test fixture: a worker allowed to work on a visa (Art. 3(4)). -/
def visaWorker : Person := { route := some .admittedForWork, workOnVisa := true }
-- A person admitted for other purposes but without a uniform-format permit.
/-- Test fixture: outside Art. 3(1)(b) for lack of a uniform-format permit. -/
def noPermit : Person := { route := some .otherPurposeWorker, uniformPermit := false }
/-- Test fixture: a Member State using the Art. 3(3) option. -/
def optingState : NationalLaw := { art3_3Option := true }

#guard isThirdCountryWorker false true true true && !isThirdCountryWorker true true true true
#guard inScope engineer && chapterIIApplies {} engineer && chapterIIIApplies engineer
#guard inScope student && chapterIIApplies {} student && !chapterIIApplies optingState student
#guard chapterIIIApplies student
#guard !inScope seasonal && !chapterIIIApplies seasonal
-- Art. 3(5): outside the Directive, but Chapter III applies.
#guard !inScope humanitarian && chapterIIIApplies humanitarian
#guard !chapterIIIApplies { humanitarian with allowedToWork := false }
#guard !chapterIIIApplies protectionApplicant
#guard inScope visaWorker && !chapterIIApplies {} visaWorker && chapterIIIApplies visaWorker
#guard !inArt3_1 noPermit && !inScope noPermit
#guard !inScope { engineer with exclusions := [.posted] }
#guard !inScope { engineer with exclusions := [.longTermResident] }

/-! ## Procedure (Arts. 4, 5 and 8) -/

/-- Test fixture: a Member State where either party applies and permits are issued only on its
    territory (Art. 4(1) and (4)). -/
def eitherState : NationalLaw :=
  { submitters := [.worker, .employer], issuesOnlyOnTerritory := true }

#guard submissionRuleValid eitherState && !submissionRuleValid { submitters := [] }
#guard maySubmit eitherState .employer && !maySubmit {} .employer
#guard examinable {} .outside && examinable {} .residentWithPermit
#guard !examinable {} .otherLegallyPresent && examinable { acceptOtherLegallyPresent := true } .otherLegallyPresent
#guard mustIssueVisa eitherState true .outside && !mustIssueVisa eitherState true .residentWithPermit
-- Complete application on Tuesday 2 March 2027: 90 days end on Monday 31 May 2027.
#guard decisionDeadline [] ⟨2027, 3, 2⟩ == (⟨2027, 5, 31⟩ : Date).toDays
-- Art. 8(3): extended by 30 days, Wednesday 30 June 2027.
#guard decisionDeadline [] ⟨2027, 3, 2⟩ true == (⟨2027, 6, 30⟩ : Date).toDays
-- Art. 5(4): information requested 10 March, received 24 March: 14 days of suspension.
#guard suspensionDays ⟨2027, 3, 10⟩ ⟨2027, 3, 24⟩ == 14
#guard decisionDeadline [] ⟨2027, 3, 2⟩ false 14 == (⟨2027, 6, 14⟩ : Date).toDays
-- 31 May 2027 is a public holiday in this example: the deadline moves to 1 June.
#guard decisionDeadline [⟨2027, 5, 31⟩] ⟨2027, 3, 2⟩ == (⟨2027, 6, 1⟩ : Date).toDays
#guard mayRejectIncomplete ⟨2027, 4, 1⟩ ⟨2027, 4, 2⟩ none
#guard !mayRejectIncomplete ⟨2027, 4, 1⟩ ⟨2027, 4, 2⟩ (some ⟨2027, 3, 30⟩)
#guard permitIssueCompliant { workInfoIndicated := true }
#guard !permitIssueCompliant { workInfoIndicated := true, additionalLabourPermits := 1 }
#guard !noticeCompliant ⟨true, true, true, false⟩ && noticeCompliant ⟨true, true, true, true⟩
-- Art. 10: an employer who paid a EUR 120 fee may not recover it from the worker.
#guard !lawfulFeeRecovery .employer 12000 && lawfulFeeRecovery .employer 0

/-! ## Rights, change of employer and renewal (Art. 11) -/

#guard (rightsOn ⟨2026, 9, 1⟩ ⟨2028, 8, 31⟩ ⟨2027, 1, 15⟩).length == 4
#guard rightsOn ⟨2026, 9, 1⟩ ⟨2028, 8, 31⟩ ⟨2028, 9, 1⟩ == []

/-- Test fixture: a Member State requiring notification, a labour market check and a minimum
    period of nine months (Art. 11(3)). -/
def strictState : NationalLaw :=
  { notifyChange := true, labourMarketCheckOnChange := true, minPeriodMonths := 9 }

-- Nine months and a check on change without a check on applications are not lawful.
#guard !changeConditionsLawful strictState
#guard changeConditionsLawful { strictState with minPeriodMonths := 6, labourMarketCheckOnApplications := true }
-- Employment from 1 September 2026: the nine months are cut to six (1 March 2027).
#guard minPeriodEnd strictState ⟨2026, 9, 1⟩ ⟨2027, 8, 31⟩ ⟨2028, 8, 31⟩ == (⟨2027, 3, 1⟩ : Date).toDays
-- A contract ending 31 December 2026 ends the minimum period earlier.
#guard minPeriodEnd { minPeriodMonths := 6 } ⟨2026, 9, 1⟩ ⟨2026, 12, 31⟩ ⟨2028, 8, 31⟩ == (⟨2026, 12, 31⟩ : Date).toDays
#guard !minPeriodAllowsChange strictState ⟨2026, 9, 1⟩ ⟨2027, 8, 31⟩ ⟨2028, 8, 31⟩ ⟨2027, 1, 10⟩ false
#guard minPeriodAllowsChange strictState ⟨2026, 9, 1⟩ ⟨2027, 8, 31⟩ ⟨2028, 8, 31⟩ ⟨2027, 1, 10⟩ true
#guard minPeriodAllowsChange strictState ⟨2026, 9, 1⟩ ⟨2027, 8, 31⟩ ⟨2028, 8, 31⟩ ⟨2027, 3, 1⟩ false
-- Change notified on Monday 1 February 2027: 45 days end on Thursday 18 March 2027.
#guard oppositionDeadline [] strictState ⟨2027, 2, 1⟩ false == (⟨2027, 3, 18⟩ : Date).toDays
-- Art. 8(4): extended by 15 days, Friday 2 April 2027.
#guard oppositionDeadline [] strictState ⟨2027, 2, 1⟩ true == (⟨2027, 4, 2⟩ : Date).toDays
#guard changeSuspension { strictState with changeSuspensionDays := 90 } false == 45
#guard changeStatus [] strictState ⟨2027, 2, 1⟩ false none ⟨2027, 3, 18⟩ == .suspended
#guard changeStatus [] strictState ⟨2027, 2, 1⟩ false none ⟨2027, 3, 19⟩ == .allowed
#guard changeStatus [] strictState ⟨2027, 2, 1⟩ false (some ⟨2027, 3, 10⟩) ⟨2027, 3, 19⟩ == .opposed
-- An opposition on 22 March comes too late.
#guard changeStatus [] strictState ⟨2027, 2, 1⟩ false (some ⟨2027, 3, 22⟩) ⟨2027, 3, 23⟩ == .allowed
#guard changeStatus [] {} ⟨2027, 2, 1⟩ false none ⟨2027, 2, 2⟩ == .allowed
-- Art. 11(5): renewal applied for before expiry, still pending.
#guard mayStayDuringRenewal ⟨2028, 8, 1⟩ ⟨2028, 8, 31⟩ false
#guard !mayStayDuringRenewal ⟨2028, 9, 2⟩ ⟨2028, 8, 31⟩ false

/-! ## Unemployment (Art. 11(4) and (6)) -/

-- Holder since 1 June 2024: exactly two years on 1 June 2026 is not "more than two years".
#guard !heldMoreThanTwoYears ⟨2024, 6, 1⟩ ⟨2026, 6, 1⟩ && heldMoreThanTwoYears ⟨2024, 6, 1⟩ ⟨2026, 6, 2⟩
#guard allowedUnemploymentMonths {} false false == 3 && allowedUnemploymentMonths {} true false == 6
#guard allowedUnemploymentMonths {} true true == 9
#guard allowedUnemploymentMonths { extraUnemploymentMonths := 2 } false true == 8
#guard unemploymentNotAGround {} false false true 3 && !unemploymentNotAGround {} false false true 4
#guard unemploymentNotAGround {} true false true 5 && !unemploymentNotAGround {} true false false 1
#guard !mayRequireResources 3 && mayRequireResources 4
#guard mayStayPendingVerification true true false && !mayStayPendingVerification true true true
#guard unemploymentLimit ⟨2027, 1, 15⟩ 3 == ⟨2027, 4, 15⟩

/-! ## Equal treatment (Art. 12) -/

/-- Test fixture: a Member State using every restriction of Art. 12(2). -/
def restrictive : Restrictions :=
  { educationEmployedOnly := true, educationExclude2016_801 := true, excludeGrants := true,
    limitSocialSecurity := true, familyBenefitsCarveOut := true, taxFamilyResidence := true,
    goodsEmployedOnly := true, restrictHousing := true }

/-- Test fixture: a worker who lost a job after four months, registered as unemployed. -/
def jobseeker : Person :=
  { route := some .admittedForWork, employed := false, previouslyEmployed := true,
    monthsEmployed := 4, registeredUnemployed := true }

#guard equalTreatmentCovered engineer && !equalTreatmentCovered { engineer with route := some .applicant }
#guard [Field.workingConditions, .association, .diplomas, .employmentAdvice].all (entitled restrictive jobseeker)
#guard entitled restrictive jobseeker .education && !entitled restrictive jobseeker .studyGrants
-- Art. 12(2)(b): four months of employment are not enough for the protected core.
#guard !entitled restrictive jobseeker .socialSecurity
#guard entitled restrictive { jobseeker with monthsEmployed := 7 } .socialSecurity
#guard entitled restrictive engineer .socialSecurity && entitled restrictive engineer .familyBenefits
-- The family benefits carve-out reaches even an employed visa worker.
#guard entitled restrictive visaWorker .socialSecurity && !entitled restrictive visaWorker .familyBenefits
#guard !entitled restrictive student .education && entitled {} student .education
#guard !entitled restrictive { engineer with familyResidesHere := false } .taxBenefits
#guard !entitled {} { engineer with taxResident := false } .taxBenefits
#guard entitled restrictive engineer .privateRental && !entitled restrictive engineer .otherHousing
#guard !entitled restrictive jobseeker .goodsServices && entitled {} jobseeker .goodsServices
-- Art. 3(5): the beneficiary of national protection enjoys equal treatment.
#guard entitled {} humanitarian .workingConditions && !entitled {} seasonal .workingConditions
#guard exportedLikeNationals .oldAge && exportedLikeNationals .death && !exportedLikeNationals .other

/-! ## Inspections and complaints (Arts. 13 and 14) -/

#guard mayInspectAccommodation true true && !mayInspectAccommodation true false
#guard complaintChannels false == [.direct, .thirdParty]
#guard (complaintChannels true).length == 3
#guard !thirdPartyMayAct true false && thirdPartyMayAct true true

end EuLaw.Migration.SinglePermit.Tests
