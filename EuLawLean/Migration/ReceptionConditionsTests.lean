import EuLawLean.Migration.ReceptionConditions

/-!
# Directive (EU) 2024/1346 (Reception Conditions Directive, recast): tests

Invented but realistic applicants in December 2026, checked with `#guard`: scope, information
within three days of the making of the application, freedom of movement, detention grounds and
the 15 and 21 days of judicial review, access to education and to the labour market, Art. 21
and Art. 23 sanctions, the special-needs assessment and the representative of an unaccompanied
minor. Holidays are hypothetical inputs.
-/

namespace EuLaw.Migration.ReceptionConditions.Tests

open EuLaw.Time EuLaw.Migration.ReceptionConditions

/-- Test helper: the day number of a calendar date. -/
def day (y m d : Nat) : Nat := (Date.mk y m d).toDays

/-- Test fixture: hypothetical public holidays of a Member State over the 2026 year end. -/
def hol : List Date := [⟨2026, 12, 25⟩, ⟨2027, 1, 1⟩]

-- An application made on Friday 11 December 2026.
/-- Test fixture: the day the application is made. -/
def made : Date := ⟨2026, 12, 11⟩

/-! ## Dates (Arts. 32, 34 to 37) -/

#guard entryIntoForceDate == ⟨2024, 6, 11⟩
#guard regimeOn ⟨2026, 6, 11⟩ == .directive2013_33 && regimeOn ⟨2026, 6, 12⟩ == .directive2024_1346
#guard transposedArticle 1 && transposedArticle 13 && transposedArticle 17 && transposedArticle 34
#guard !transposedArticle 14 && !transposedArticle 15 && !transposedArticle 30 && !transposedArticle 37
#guard reportDue 0 == ⟨2028, 6, 12⟩ && reportDue 1 == ⟨2033, 6, 12⟩
#guard informationDue 0 == ⟨2027, 6, 12⟩ && informationDue 1 == ⟨2030, 6, 12⟩
-- A plan notified on 11 April 2025 is reviewed by Tuesday 11 April 2028 at the latest.
#guard contingencyReviewDue [] ⟨2025, 4, 11⟩ == ⟨2028, 4, 11⟩

/-! ## Arts. 2 and 3: scope -/

/-- Test fixture: an applicant at an airport transit zone, allowed to remain. -/
def transitApplicant : Person :=
  { thirdCountryOrStateless := true, madeApplication := true, finalDecision := false,
    place := .transitZone, allowedToRemain := true }

/-- Test fixture: a request for diplomatic asylum at an embassy. -/
def embassyRequest : Person := { transitApplicant with place := .representation }

#guard transitApplicant.inScope && !embassyRequest.inScope
#guard !({ transitApplicant with finalDecision := true } : Person).inScope
#guard familyMemberInScope transitApplicant true && !familyMemberInScope transitApplicant false
#guard isUnaccompaniedMinor 15 false && !isUnaccompaniedMinor 18 false && !isUnaccompaniedMinor 15 true

/-! ## Art. 5: information -/

-- Three days from Friday 11 December end on Monday 14, but Art. 3(5) of Reg 1182/71 requires
-- two working days: Tuesday 15 December 2026.
#guard informationEnd [] made == day 2026 12 15
#guard informationInTime [] made none ⟨2026, 12, 15⟩ && !informationInTime [] made none ⟨2026, 12, 16⟩
-- A longer registration timeframe (hypothetical end 18 December) also satisfies Art. 5(1).
#guard informationInTime [] made (some ⟨2026, 12, 18⟩) ⟨2026, 12, 16⟩

/-- Test fixture: written information to an adult. -/
def writtenInfo : InfoFacts :=
  { form := .written, rareLanguage := false, writtenImpossible := false,
    confirmsUnderstanding := false, unaccompaniedMinor := false, representativePresent := false }

/-- Test fixture: an oral translation for a rare language, understanding confirmed. -/
def oralRare : InfoFacts :=
  { form := .oral, rareLanguage := true, writtenImpossible := true,
    confirmsUnderstanding := true, unaccompaniedMinor := false, representativePresent := false }

#guard writtenInfo.formAllowed && oralRare.formAllowed
#guard !({ oralRare with rareLanguage := false } : InfoFacts).formAllowed
#guard !({ writtenInfo with unaccompaniedMinor := true } : InfoFacts).formAllowed
#guard ({ writtenInfo with unaccompaniedMinor := true, representativePresent := true } : InfoFacts).formAllowed

/-! ## Arts. 6 to 9: documents, residence and freedom of movement -/

#guard travelDocumentAllowed true false true && !travelDocumentAllowed false false true
#guard materialConditionsDue true true && !materialConditionsDue true false && materialConditionsDue false false
#guard areaAllocationApplies .swiftProcessing true true && !areaAllocationApplies .other true true
#guard !areaAllocationApplies .distribution false true
#guard areaLeave .medicalUnavailable == .mustGrant && placeLeave .medicalUnavailable == .discretionary
#guard areaLeave .appointment == .notRequired && placeLeave .appointment == .notRequired

/-- Test fixture: residence in a specific place for a risk of absconding. -/
def placeOrder : PlaceFacts :=
  { necessary := true, publicOrder := false, riskOfAbsconding := true, proportionate := true,
    reasoned := true }

#guard placeOrder.allowed && !({ placeOrder with riskOfAbsconding := false } : PlaceFacts).allowed
-- Applied from 1 October 2026: ex officio review once applied for more than two months.
#guard !exOfficioReviewRequired .exOfficio ⟨2026, 10, 1⟩ ⟨2026, 12, 1⟩
#guard exOfficioReviewRequired .exOfficio ⟨2026, 10, 1⟩ ⟨2026, 12, 2⟩
#guard !exOfficioReviewRequired .onRequest ⟨2026, 10, 1⟩ ⟨2027, 3, 1⟩

/-! ## Arts. 10 to 13: detention -/

/-- Test fixture: no conditional ground facts. -/
def noFacts : GroundFacts :=
  { priorNonCompliance := false, riskOfAbsconding := false, returnSubstantiated := false }

/-- Test fixture: an adult detained in a specialised facility with all safeguards. -/
def adultDetention : DetentionFacts :=
  { groundsInNationalLaw := true, individualAssessment := true, alternativesIneffective := true,
    writtenReasoned := true, seriousHealthRisk := false, minor := .adult,
    lastResortBestInterests := false, parentDetained := false, safeguardsMinor := false,
    facility := .specialised, separatedFromPrisoners := false }

#guard detentionLawful [.identity] noFacts adultDetention
#guard !detentionLawful [] noFacts adultDetention
-- Ground (c) needs prior non-compliance and a continuing risk of absconding.
#guard !detentionLawful [.nonCompliance] { noFacts with priorNonCompliance := true } adultDetention
#guard detentionLawful [.nonCompliance] { noFacts with priorNonCompliance := true, riskOfAbsconding := true } adultDetention
#guard !detentionLawful [.returnDelay] noFacts adultDetention
#guard !detentionLawful [.identity] noFacts { adultDetention with alternativesIneffective := false }
#guard !detentionLawful [.identity] noFacts { adultDetention with facility := .prison }
#guard detentionLawful [.identity] noFacts { adultDetention with facility := .prison, separatedFromPrisoners := true }

/-- Test fixture: an accompanied child whose mother is detained, last resort and best interests. -/
def childDetention : DetentionFacts :=
  { adultDetention with minor := .accompanied, lastResortBestInterests := true, parentDetained := true }

#guard detentionLawful [.identity] noFacts childDetention
#guard !detentionLawful [.identity] noFacts { childDetention with parentDetained := false }
#guard !detentionLawful [.identity] noFacts { childDetention with facility := .prison, separatedFromPrisoners := true }
#guard !detentionLawful [.securityOrder] noFacts { adultDetention with seriousHealthRisk := true }

-- Detention from Friday 11 December 2026: 15 days end Saturday 26 December, postponed to
-- Monday 28 December; 21 days end on the holiday of 1 January 2027, postponed to 4 January.
#guard reviewNormalEnd hol made == day 2026 12 28
#guard reviewOuterEnd hol made == day 2027 1 4
#guard reviewOuterEnd [] made == day 2027 1 1
#guard reviewTimely hol made false ⟨2026, 12, 28⟩ && !reviewTimely hol made false ⟨2026, 12, 29⟩
#guard reviewTimely hol made true ⟨2026, 12, 29⟩
#guard mustRelease hol made none ⟨2027, 1, 5⟩ && !mustRelease hol made none ⟨2027, 1, 4⟩
#guard !mustRelease hol made (some ⟨2026, 12, 30⟩) ⟨2027, 1, 5⟩
#guard mustRelease hol made (some ⟨2027, 1, 8⟩) ⟨2027, 1, 5⟩
#guard borderDerogationAllowed true false && !borderDerogationAllowed true true

/-! ## Arts. 16 and 17: education and employment -/

-- Lodged on 11 December 2026: schooling by Thursday 11 February 2027.
#guard educationEnd hol made == day 2027 2 11
#guard maxMonthsOutsideGeneralSystem == 1

/-- Test fixture: an application registered on Monday 15 June 2026, no decision yet. -/
def worker : EmploymentFacts :=
  { registered := ⟨2026, 6, 15⟩, firstDecision := none, delayAttributable := false,
    accelerated := false, appealRightToRemain := false, negativeAppealNotified := none }

-- Six months from registration end on Tuesday 15 December 2026.
#guard labourMarketEnd [] worker.registered == day 2026 12 15
#guard accessDue [] worker ⟨2026, 12, 15⟩ && !accessDue [] worker ⟨2026, 12, 14⟩
#guard !accessDue [] { worker with accelerated := true } ⟨2027, 1, 15⟩
#guard !accessDue [] { worker with delayAttributable := true } ⟨2027, 1, 15⟩
-- A first-instance decision within the six months: no mandatory access.
#guard !accessDue [] { worker with firstDecision := some ⟨2026, 10, 1⟩ } ⟨2026, 12, 15⟩
-- A decision after the six months, appealed with a right to remain: access kept until a
-- negative appeal decision is notified (Art. 17(9)).
/-- Test fixture: a decision on 10 January 2027 appealed with a right to remain. -/
def appellant : EmploymentFacts :=
  { registered := ⟨2026, 6, 15⟩, firstDecision := some ⟨2027, 1, 10⟩,
    delayAttributable := false, accelerated := false, appealRightToRemain := true,
    negativeAppealNotified := some ⟨2027, 3, 1⟩ }

#guard accessDue [] appellant ⟨2027, 2, 1⟩ && !accessDue [] appellant ⟨2027, 3, 2⟩
#guard !accessDue [] { appellant with appealRightToRemain := false } ⟨2027, 2, 1⟩
-- Art. 17(4)(c): qualifications restriction during the first three months (to 15 September).
#guard qualificationRestrictionAllowed [] worker.registered ⟨2026, 9, 15⟩
#guard !qualificationRestrictionAllowed [] worker.registered ⟨2026, 9, 16⟩

/-! ## Arts. 19 to 23: material reception conditions -/

#guard materialAvailable made made && !materialAvailable made ⟨2026, 12, 10⟩
#guard differentConditionsAllowed false true && !differentConditionsAllowed false false
#guard entitled true true .material && !entitled true false .housing && entitled true false .healthCare
#guard entitled false false .employment && entitled true false .education

/-- Test fixture: a reasoned decision in the Member State where the applicant must be present. -/
def sanction : SanctionFacts :=
  { requiredPresentHere := true, justifiedProportionate := true, beyondControl := false,
    reasonedDecision := true }

#guard measureAllowed [.subsequentApplication] sanction .withdrawAllowance
#guard measureAllowed [.subsequentApplication] sanction .reduceOther
#guard !measureAllowed [.subsequentApplication] sanction .withdrawOther
#guard measureAllowed [.seriousBreach] sanction .withdrawOther
#guard !measureAllowed [.seriousBreach] { sanction with requiredPresentHere := false } .reduceAllowance
#guard !measureAllowed [.integrationRefusal] { sanction with beyondControl := true } .reduceAllowance
#guard !measureAllowed [.absconding] { sanction with reasonedDecision := false } .reduceAllowance
#guard !measureAllowed [.nonCooperation] { sanction with justifiedProportionate := false } .reduceOther
#guard reinstatementReview .absconding && !reinstatementReview .concealedResources

/-! ## Arts. 24 to 27: special reception needs and minors -/

#guard allVulnerabilities.length == 11 && allVulnerabilities.contains .lgbti
-- Assessment within 30 days: Sunday 10 January 2027, postponed to Monday 11 January.
#guard assessmentEnd hol made none == day 2027 1 11
#guard assessmentEnd hol made (some ⟨2026, 12, 21⟩) == day 2026 12 21
-- Representative: 15 working days, skipping 25 December and 1 January: Tuesday 5 January
-- 2027; with the ten-working-day delay: Tuesday 19 January 2027.
#guard representativeEnd hol made false == day 2027 1 5
#guard representativeEnd hol made true == day 2027 1 19
#guard representativeEnd [] made false == day 2027 1 1
#guard representativeRequired true false false && !representativeRequired true false true
#guard representativeRequired false true false
#guard caseloadOk false 30 && !caseloadOk false 31 && caseloadOk true 50 && !caseloadOk true 51
#guard adultCentreAllowed 16 true && !adultCentreAllowed 15 true && !adultCentreAllowed 17 false

/-! ## Art. 29: remedies -/

#guard legalAidRefusable true false && legalAidRefusable false true && !legalAidRefusable false false
#guard remedyAgainstRefusal false true && !remedyAgainstRefusal true true

end EuLaw.Migration.ReceptionConditions.Tests
