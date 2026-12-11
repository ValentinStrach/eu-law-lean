import EuLawLean.Migration.StudentsResearchers

/-!
# Directive (EU) 2016/801 (students and researchers): tests

Invented but realistic applicants checked with `#guard`: admission of a researcher, a student, a
trainee, a volunteer and an au pair; the C-14/23 abuse refusal and the C-525/23 resources rule;
validity periods (Art. 18); job search (Art. 25); the 180/360-day mobility rule (Art. 28);
decision deadlines (Arts. 26, 29, 34) and remedies (Art. 34(5)).
-/

namespace EuLaw.Migration.StudentsResearchers.Tests

open EuLaw.Time EuLaw.Migration.StudentsResearchers
open EuLaw.Migration.SchengenBorders (Stay)

/-! ## Dates (Arts. 38 to 42) -/

#guard entryIntoForce == ⟨2016, 5, 22⟩
#guard !recastApplies ⟨2018, 5, 23⟩ && recastApplies ⟨2018, 5, 24⟩
#guard statisticsDue firstReferenceYear == ⟨2020, 6, 30⟩
#guard transpositionDeadline.toDays + 1 == repealDate.toDays

/-! ## National laws -/

-- The minimum transposition: no optional category, no option used.
def minimal : NationalLaw := {}

-- A fuller transposition: optional categories, approval procedures, the options of Art. 25.
def generous : NationalLaw :=
  { pupils := true, auPairs := true, otherVolunteers := true, researchApproval := true,
    researchExemptions := [.resources, .sickness], otherApproval := true,
    studentExemptions := [.language], requireLanguage := true, auPairAgeException := true,
    optionalGroundsTransposed := [.volumes, .hostSanctioned], studentWorkHoursPerWeek := 20,
    minDegreeEQF := some 6, jobSearchApplyDaysBefore := some 30, genuineChanceCheckMonths := some 3,
    longTermMobilityMaxDays := some 540, requireEarlyMobilityApplication := true }

#guard minimal.compliant && generous.compliant
-- An approval procedure without any exemption breaches Art. 8(3).
#guard !({ researchApproval := true } : NationalLaw).compliant
-- A 10-hour cap on student work breaches Art. 24(3); a six-month job-search stay breaches Art. 25(1).
#guard !({ studentWorkHoursPerWeek := 10 } : NationalLaw).compliant
#guard !({ jobSearchMonths := 6 } : NationalLaw).compliant
-- A degree requirement at EQF level 8 (doctorate) breaches Art. 25(2).
#guard !({ minDegreeEQF := some 8 } : NationalLaw).compliant
-- A long-term mobility maximum of 300 days breaches Art. 29(1).
#guard !({ longTermMobilityMaxDays := some 300 } : NationalLaw).compliant

/-! ## Arts. 2, 5, 7, 8 and 20: admission -/

-- A postdoctoral researcher with a fellowship of EUR 30 000 for needs assessed at EUR 24 000.
def researcher : Applicant :=
  { category := .researcher, age := 31,
    general := { resources := [⟨.scholarship, 3000000, false⟩], needCents := 2400000 } }

#guard inScope minimal researcher && generalMet minimal researcher && specificMet minimal researcher
#guard entitled minimal researcher && !mustReject minimal researcher

-- The same researcher without resources: rejected (Art. 20(1)(a)) ...
def poorResearcher : Applicant := { researcher with general := { needCents := 2400000 } }
#guard mustReject minimal poorResearcher
-- ... unless hosted by an approved research organisation exempted from Art. 7(1)(e) (Art. 8(3)).
#guard entitled generous { poorResearcher with approvedHost := true }

-- A hosting agreement silent on a mobility known at the time of application (Art. 10(2)(e)).
#guard !specificMet minimal { researcher with researcher := { agreement := { mobilityKnown := true } } }

-- Art. 7(6): a threat to public security is always rejected.
#guard mustReject generous { researcher with general := { researcher.general with threat := true } }

-- Art. 2(2)(d): a long-term resident is outside the Directive.
#guard !entitled minimal { researcher with exclusions := [.longTermResident] }

-- A master's student accepted by a university, insured through enrolment (Art. 11(2)).
def student : Applicant :=
  { category := .student, age := 22,
    general := { sicknessInsurance := false, resources := [⟨.own, 1000000, false⟩],
                 needCents := 900000 },
    student := { insuredByEnrolment := true } }

#guard entitled minimal student
-- Without the enrolment insurance the student fails Art. 7(1)(c).
#guard mustReject minimal { student with student := {} }
-- Language evidence required (Art. 11(1)(c)) but waived for an approved institution (Art. 11(3)).
#guard mustReject generous { student with student := { insuredByEnrolment := true, language := false } }
#guard entitled generous
  { student with student := { insuredByEnrolment := true, language := false }, approvedHost := true }

-- C-14/23: no genuine intention of studying; Art. 20(2)(f) not transposed, refusal still lawful.
def sham : Applicant := { student with genuineIntention := false }
#guard !minimal.applies .otherPurpose
#guard !entitled minimal sham && !mustReject minimal sham
#guard (permittedGrounds minimal sham).contains .otherPurpose
-- For a trainee the same facts are no ground unless Art. 20(2)(f) is transposed.
def trainee : Applicant :=
  { category := .trainee, applicationDate := ⟨2026, 9, 1⟩,
    trainee := { degreeDate := some ⟨2024, 10, 1⟩ } }
#guard entitled minimal trainee
#guard entitled minimal { trainee with genuineIntention := false }
#guard !entitled { optionalGroundsTransposed := [.otherPurpose] } { trainee with genuineIntention := false }

-- Art. 13(1)(b): a degree of 1 October 2024 is within two years of 1 September 2026;
-- one of 1 August 2024 is not, unless the trainee is still studying.
#guard degreeRecent ⟨2026, 9, 1⟩ ⟨2024, 10, 1⟩ && degreeRecent ⟨2026, 9, 1⟩ ⟨2024, 9, 1⟩
#guard !degreeRecent ⟨2026, 9, 1⟩ ⟨2024, 8, 1⟩
#guard mustReject minimal { trainee with trainee := { degreeDate := some ⟨2024, 8, 1⟩ } }
#guard entitled minimal { trainee with trainee := { pursuingStudies := true } }

-- Art. 6: volumes of admission reached, employment relationship: a trainee may be refused,
-- a student may not.
#guard !entitled generous { trainee with employment := true, volumesReached := true }
#guard entitled generous { student with employment := true, volumesReached := true }

-- Art. 20(2)(c): a host sanctioned for undeclared work, ground transposed by `generous` only.
#guard entitled minimal { trainee with host := { sanctioned := true } }
#guard !entitled generous { trainee with host := { sanctioned := true } }

-- European Voluntary Service: no third-party insurance needed (Art. 14(3)), and C-525/23:
-- an undertaking of the sending organisation counts even if not "owned permanently".
def volunteer : Applicant :=
  { category := .volunteerEVS, age := 24,
    general := { resources := [⟨.undertaking, 600000, false⟩], needCents := 550000 },
    volunteer := { thirdPartyInsurance := false } }
#guard entitled minimal volunteer
#guard !entitled generous { volunteer with category := .volunteerOther }
#guard !inScope minimal { volunteer with category := .volunteerOther }
-- Art. 14(3): the introduction requirement of Art. 14(1)(d) does not apply to the EVS.
#guard entitled { requireVolunteerIntroduction := true } { volunteer with volunteer := { thirdPartyInsurance := false, introduction := false } }
def otherVolunteer : Applicant :=
  { volunteer with category := .volunteerOther, volunteer := { introduction := false } }
#guard !entitled { otherVolunteers := true, requireVolunteerIntroduction := true } otherVolunteer

/-! ## Art. 16: au pairs -/

def auPair : Applicant :=
  { category := .auPair, age := 23, auPair := { weeklyHours := 25, freeDaysPerWeek := 1 } }

-- Optional category: outside the minimal transposition, admitted under `generous`.
#guard !entitled minimal auPair && entitled generous auPair
#guard auPairAgeOk minimal 18 false && auPairAgeOk minimal 30 false
#guard !auPairAgeOk minimal 17 false && !auPairAgeOk minimal 31 true
#guard auPairAgeOk generous 31 true && !auPairAgeOk generous 31 false
-- 26 hours a week, or no free day, breach Art. 16(5).
#guard !entitled generous { auPair with auPair := { weeklyHours := 26 } }
#guard !entitled generous { auPair with auPair := { freeDaysPerWeek := 0 } }

-- A school pupil aged 16 in a state where the pupil option is used.
#guard entitled { pupils := true, pupilMinAge := 15, pupilMaxAge := 18 } { category := .schoolPupil, age := 16 }
#guard !entitled { pupils := true, pupilMinAge := 15, pupilMaxAge := 18 } { category := .schoolPupil, age := 19 }

/-! ## Art. 18: validity -/

-- Researcher with a three-year hosting agreement: at least one year; two years in a programme.
#guard floorMonths minimal .researcher ⟨36, false, true, 120⟩ == 12
#guard floorMonths minimal .researcher ⟨36, true, true, 120⟩ == 24
-- Programme, but Art. 7 not met for two years: back to one year.
#guard floorMonths minimal .researcher ⟨36, true, false, 120⟩ == 12
-- An eight-month agreement: eight months.
#guard floorMonths minimal .researcher ⟨8, false, true, 120⟩ == 8
-- Art. 18(8): a passport valid ten more months caps a programme student at ten months.
#guard floorMonths { travelDocCap := true } .student ⟨36, true, true, 10⟩ == 10
#guard validityOk { travelDocCap := true } .student ⟨36, true, true, 10⟩ 10
#guard !validityOk { travelDocCap := true } .student ⟨36, true, true, 10⟩ 12
#guard validityOk minimal .student ⟨36, true, true, 10⟩ 24
-- Trainee with a ten-month traineeship: six months, or ten under national law (Art. 18(6)).
#guard floorMonths minimal .trainee ⟨10, false, true, 120⟩ == 6
#guard standardCeiling minimal .trainee ⟨10, false, true, 120⟩ == some 6
#guard standardCeiling { longerTraineeValidity := true } .trainee ⟨10, false, true, 120⟩ == some 10
#guard !validityOk minimal .trainee ⟨10, false, true, 120⟩ 10
-- Au pair with an 18-month agreement: at most one year, renewable once by up to six months.
#guard validityOk minimal .auPair ⟨18, false, true, 120⟩ 12
#guard !validityOk minimal .auPair ⟨18, false, true, 120⟩ 18
#guard validityOk { moreFavourableValidity := true } .auPair ⟨18, false, true, 120⟩ 18
#guard renewalAvailable { auPairRenewal := true } .auPair 0 && !renewalAvailable generous .auPair 0 && !renewalAvailable { auPairRenewal := true } .auPair 1
#guard auPairRenewalOk 6 && !auPairRenewalOk 7
#guard renewalAvailable minimal .researcher 5
-- Pupil with a six-month exchange: exactly six months.
#guard validityOk minimal .schoolPupil ⟨6, false, true, 120⟩ 6
#guard !validityOk minimal .schoolPupil ⟨6, false, true, 120⟩ 5
#guard !validityOk minimal .schoolPupil ⟨6, false, true, 120⟩ 7
-- Four-month traineeship: exactly four months.
#guard validityOk minimal .trainee ⟨4, false, true, 120⟩ 4
#guard !validityOk minimal .trainee ⟨4, false, true, 120⟩ 5
-- Art. 18(3): national maximum of 72 months of study residence; Art. 18(9): visa then permit.
#guard studyResidenceOk (some 72) 72 && !studyResidenceOk (some 72) 73 && studyResidenceOk none 120
#guard permitApplicationTimely ⟨2027, 8, 15⟩ ⟨2027, 8, 31⟩ && !permitApplicationTimely ⟨2027, 8, 31⟩ ⟨2027, 8, 31⟩
#guard programmeReferenceRequired .student true && !programmeReferenceRequired .trainee true

/-! ## Art. 17: remarks -/

#guard Category.remark .schoolPupil == "school pupil" && Category.remark .volunteerEVS == "volunteer"
#guard longTermMobilityRemark == "researcher-mobility"

/-! ## Art. 21: withdrawal -/

#guard !mustWithdraw { threat := true } && mayWithdraw .researcher { threat := true }
#guard mayWithdraw .student { noProgress := true } && !mayWithdraw .trainee { noProgress := true }
#guard mayChangeInstitution .student { hostDefault := true }
#guard !mayChangeInstitution .student { employmentTerms := true }
#guard !labourMarketTestOnRenewal .researcher true && labourMarketTestOnRenewal .researcher false

/-! ## Arts. 22 to 25: rights -/

#guard equalTreatment .student false == .singlePermit
#guard equalTreatment .auPair false == .goodsAndServices && equalTreatment .auPair true == .singlePermit
#guard equalTreatment .schoolPupil true == .goodsAndServices
#guard familyBenefitsRestrictable .researcher 6 && !familyBenefitsRestrictable .researcher 7
#guard teachingOk minimal 40 && !teachingOk { teachingCapHours := some 6 } 8
#guard studentWorkOk generous 20 && !studentWorkOk generous 21
#guard studentActivityOk generous 15 true true false false
#guard !studentActivityOk generous 15 false true false false
#guard !studentActivityOk generous 15 true true true false

-- Art. 25: master's graduate (EQF 7), authorisation expiring 30 June 2027.
#guard jobSearchEligible generous .student 7 && !jobSearchEligible generous .student 5
#guard jobSearchEligible generous .researcher 0
#guard jobSearchApplyBy generous ⟨2027, 6, 30⟩ == ⟨2027, 5, 31⟩
#guard jobSearchApplyBy minimal ⟨2027, 6, 30⟩ == ⟨2027, 6, 30⟩
#guard jobSearchEnd minimal ⟨2027, 7, 1⟩ == ⟨2028, 4, 1⟩
#guard genuineChanceFrom generous ⟨2027, 7, 1⟩ == some ⟨2027, 10, 1⟩
#guard genuineChanceFrom minimal ⟨2027, 7, 1⟩ == none

-- Art. 8(2): hosting agreement terminated 31 March 2027: responsibility until 30 September 2027,
-- or until 1 July 2027 if a job-search permit starts then.
#guard responsibilityEnd ⟨2027, 3, 31⟩ none == ⟨2027, 9, 30⟩
#guard responsibilityEnd ⟨2027, 3, 31⟩ (some ⟨2027, 7, 1⟩) == ⟨2027, 7, 1⟩

/-! ## Arts. 9 and 10: research organisations -/

#guard approvalPeriodOk 5 false && !approvalPeriodOk 3 false && approvalPeriodOk 3 true
#guard reapplyBanOk 5 && !reapplyBanOk 6
-- Hosting agreement expiring Friday 30 April 2027: confirmation by Wednesday 30 June 2027.
#guard Date.ofDays (confirmationDeadline [] ⟨2027, 4, 30⟩) == ⟨2027, 6, 30⟩

/-! ## Art. 26: family members (Directive 2003/86) -/

#guard familySponsorEligible { prospectsOfPermanentResidence := false }
#guard !FamilyReunification.inScope { prospectsOfPermanentResidence := false }
-- Complete application on Tuesday 1 September 2026: 90 days (Monday 30 November 2026) instead
-- of nine months (Tuesday 1 June 2027).
#guard Date.ofDays (familyDecisionDeadline [] ⟨2026, 9, 1⟩) == ⟨2026, 11, 30⟩
#guard Date.ofDays (FamilyReunification.decisionDeadline [] ⟨2026, 9, 1⟩) == ⟨2027, 6, 1⟩
#guard familyPermitAllowed true true && !familyPermitAllowed true false
#guard !integrationMeasuresAllowed false

/-! ## Art. 2(2)(d): Directive 2003/109 -/

#guard ltrBasis .student == some .study && ltrBasis .auPair == some .temporaryGrounds
#guard ltrBasis .trainee == none

/-! ## Art. 28: short-term mobility of researchers (one list per second Member State) -/

-- Stays in Germany: 10 January to 30 June 2026 (172 days), then 1 to 30 September 2026.
def berlin : List Stay :=
  [{ entryDate := ⟨2026, 1, 10⟩, exitDate := ⟨2026, 6, 30⟩ },
   { entryDate := ⟨2026, 9, 1⟩, exitDate := ⟨2026, 9, 30⟩ }]

#guard (berlin.map Stay.length) == [172, 30]
#guard daysUsed360 berlin ⟨2026, 6, 30⟩ == 172
#guard daysUsed360 berlin ⟨2026, 9, 8⟩ == 180 && remainingDays360 berlin ⟨2026, 9, 8⟩ == 0
#guard daysUsed360 berlin ⟨2026, 9, 9⟩ == 181
-- Each stay is under 180 days, yet the rule is breached from 9 September 2026.
#guard !shortTermCompliant berlin

-- The second stay moved to 5 to 31 January 2027: the 360-day window ending on 31 January 2027
-- starts on 6 February 2026 and holds 145 + 27 = 172 days.
def berlinLater : List Stay :=
  [{ entryDate := ⟨2026, 1, 10⟩, exitDate := ⟨2026, 6, 30⟩ },
   { entryDate := ⟨2027, 1, 5⟩, exitDate := ⟨2027, 1, 31⟩ }]
#guard daysUsed360 berlinLater ⟨2027, 1, 31⟩ == 172
#guard shortTermCompliant berlinLater

-- Art. 28(7): notification received Monday 2 March 2026: objection by Wednesday 1 April 2026.
#guard Date.ofDays (objectionDeadline [] ⟨2026, 3, 2⟩) == ⟨2026, 4, 1⟩

/-! ## Arts. 29 and 31: long-term mobility, students -/

#guard !longTermMobility 180 && longTermMobility 181
#guard longTermWithinMax generous 540 && !longTermWithinMax generous 541
#guard longTermWithinMax minimal 1000
#guard Date.ofDays (longTermDecisionDeadline [] ⟨2026, 9, 1⟩) == ⟨2026, 11, 30⟩
#guard earlyApplicationOk generous ⟨2026, 8, 2⟩ ⟨2026, 9, 1⟩
#guard !earlyApplicationOk generous ⟨2026, 8, 3⟩ ⟨2026, 9, 1⟩
#guard earlyApplicationOk minimal ⟨2026, 8, 31⟩ ⟨2026, 9, 1⟩
#guard studentRoute true 300 == .mobility && studentRoute true 360 == .mobility
#guard studentRoute true 361 == .beyondCap && studentRoute false 100 == .fullApplication

/-! ## Art. 34: procedure -/

-- Complete application on Tuesday 1 September 2026: 90 days end on Monday 30 November 2026;
-- 60 days end on Saturday 31 October, moved to Monday 2 November 2026.
#guard Date.ofDays (decisionDeadline [] ⟨2026, 9, 1⟩ false) == ⟨2026, 11, 30⟩
#guard Date.ofDays (decisionDeadline [] ⟨2026, 9, 1⟩ true) == ⟨2026, 11, 2⟩
-- Suspended for 14 days while a missing certificate is awaited (Art. 34(3)).
#guard Date.ofDays (decisionDeadline [] ⟨2026, 9, 1⟩ false 14) == ⟨2026, 12, 14⟩

-- Remedies: annulment-only review with quick re-decision suffices (C-14/23, C-299/23);
-- no judicial stage does not (C-949/19).
#guard remedyOk { annulmentOnly := true }
#guard !remedyOk { judicialStage := false }
#guard !remedyOk { quickNewDecision := false }

end EuLaw.Migration.StudentsResearchers.Tests
