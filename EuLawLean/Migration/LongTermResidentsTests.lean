import EuLawLean.Migration.LongTermResidents
import EuLawLean.Citizenship.Continuity

/-!
# Directive 2003/109/EC: tests

Realistic histories with invented names and facts, checked with `#guard`.
-/

namespace EuLaw.Migration.LongTermResidents.Tests

open EuLaw.Time EuLaw.Migration.LongTermResidents

/-! ## Art. 3: scope -/

#guard inScope true .ordinary
#guard inScope true .internationalProtection
#guard !inScope true .study
#guard !inScope true .temporaryProtection
#guard !inScope true .otherProtection
#guard !inScope true .ipApplicant
#guard !inScope true .temporaryGrounds
#guard !inScope true .diplomatic
#guard !inScope false .ordinary

/-! ## Art. 4(3): absences -/

-- Exactly six months away (1 January to 1 July) is not "shorter than six consecutive months".
#guard !({ firstDay := ⟨2027, 1, 1⟩, returnDay := ⟨2027, 7, 1⟩ } : Absence).short
-- Back one day earlier: shorter.
#guard ({ firstDay := ⟨2027, 1, 1⟩, returnDay := ⟨2027, 6, 30⟩ } : Absence).short

/-- Two absences of five months (150 and 151 days) and a short trip. -/
def trips (back : Date) : List Absence :=
  [{ firstDay := ⟨2022, 2, 1⟩, returnDay := ⟨2022, 7, 1⟩ },
   { firstDay := ⟨2024, 2, 1⟩, returnDay := ⟨2024, 7, 1⟩ },
   { firstDay := ⟨2025, 1, 1⟩, returnDay := back }]

#guard totalAbsence (trips ⟨2025, 1, 5⟩) (⟨2021, 12, 1⟩ : Date).toDays (⟨2026, 12, 1⟩ : Date).toDays == 305
-- 305 days in total: within the ten months.
#guard continuityOk {} tenMonthsDays (trips ⟨2025, 1, 5⟩)
  (⟨2021, 12, 1⟩ : Date).toDays (⟨2026, 12, 1⟩ : Date).toDays
-- One more day: the total exceeds ten months.
#guard !continuityOk {} tenMonthsDays (trips ⟨2025, 1, 6⟩)
  (⟨2021, 12, 1⟩ : Date).toDays (⟨2026, 12, 1⟩ : Date).toDays

-- A seven-month posting abroad breaks continuity, unless the Member State accepts longer absences
-- (Art. 4(3), second subparagraph).
#guard !continuityOk {} tenMonthsDays
  [{ firstDay := ⟨2024, 3, 1⟩, returnDay := ⟨2024, 10, 1⟩, reason := .secondment }]
  (⟨2021, 12, 1⟩ : Date).toDays (⟨2026, 12, 1⟩ : Date).toDays
#guard continuityOk { acceptsLonger := true } tenMonthsDays
  [{ firstDay := ⟨2024, 3, 1⟩, returnDay := ⟨2024, 10, 1⟩, reason := .secondment }]
  (⟨2021, 12, 1⟩ : Date).toDays (⟨2026, 12, 1⟩ : Date).toDays

/-! ## Art. 4: five years -/

/-- Amira, a nurse, arrived on 1 December 2021 and applies on 1 December 2026. -/
def amira (abs : List Absence := []) : Application :=
  { date := ⟨2026, 12, 1⟩
    spells := [{ start := ⟨2021, 12, 1⟩, stop := ⟨2026, 12, 1⟩, basis := .ordinary }]
    absences := abs }

#guard requiredDays ⟨2026, 12, 1⟩ == 1826
#guard (amira).credit {} == 1826
#guard durationMet {} amira
-- One day too early.
#guard !durationMet {} { amira with date := ⟨2026, 11, 30⟩,
                                    spells := [{ start := ⟨2021, 12, 1⟩, stop := ⟨2026, 11, 30⟩,
                                                 basis := .ordinary }] }
-- A gap in the chain of residence (an expired permit for a month) breaks "immediately prior".
#guard !durationMet {} { amira with
  spells := [{ start := ⟨2021, 12, 1⟩, stop := ⟨2023, 1, 1⟩, basis := .ordinary },
             { start := ⟨2023, 2, 1⟩, stop := ⟨2026, 12, 1⟩, basis := .ordinary }] }
-- Absences within the limits are counted.
#guard durationMet {} (amira (trips ⟨2025, 1, 5⟩))
#guard !durationMet {} (amira (trips ⟨2025, 1, 6⟩))
-- An accepted seven-month secondment does not interrupt but is not counted, unless the Member
-- State counts secondments (Art. 4(3), third subparagraph).
#guard !durationMet { acceptsLonger := true }
  (amira [{ firstDay := ⟨2024, 3, 1⟩, returnDay := ⟨2024, 10, 1⟩, reason := .secondment }])
#guard durationMet { acceptsLonger := true, countsSecondment := true }
  (amira [{ firstDay := ⟨2024, 3, 1⟩, returnDay := ⟨2024, 10, 1⟩, reason := .secondment }])

-- Study counts by half: four years of study and one of work are not enough (Art. 4(2)) ...
#guard !durationMet {} studyThenWork
-- Four years of study and three of work up to 1 September 2028 are five years in law but fall
-- one day short in the model (1826 credited against 1827 required, see the assumptions) ...
#guard !durationMet {}
  { date := ⟨2028, 9, 1⟩
    spells := [{ start := ⟨2021, 9, 1⟩, stop := ⟨2025, 9, 1⟩, basis := .study },
               { start := ⟨2025, 9, 1⟩, stop := ⟨2028, 9, 1⟩, basis := .ordinary }] }
-- ... four years of study and three years and a month of work are enough.
#guard durationMet {}
  { date := ⟨2028, 10, 1⟩
    spells := [{ start := ⟨2021, 9, 1⟩, stop := ⟨2025, 9, 1⟩, basis := .study },
               { start := ⟨2025, 9, 1⟩, stop := ⟨2028, 10, 1⟩, basis := .ordinary }] }
-- Five years as an au pair or seasonal worker count for nothing (Art. 4(2), first subparagraph).
#guard !durationMet {}
  { date := ⟨2026, 12, 1⟩
    spells := [{ start := ⟨2021, 12, 1⟩, stop := ⟨2026, 12, 1⟩, basis := .temporaryGrounds }] }

-- International protection: the rule depends on the date of the application.
#guard ipRuleOn ⟨2026, 6, 11⟩ == .halfOr18Months
#guard ipRuleOn ⟨2026, 6, 12⟩ == .whole
#guard durationMet {} (refugee 2022)
#guard !durationMet {} (refugee 2020)
-- A refused application for protection counts for nothing.
#guard !durationMet {}
  { refugee 2022 with
    spells := [{ start := ⟨2022, 3, 1⟩, stop := ⟨2023, 3, 1⟩, basis := .ipApplicant },
               { start := ⟨2023, 3, 1⟩, stop := ⟨2027, 3, 1⟩, basis := .ordinary }] }
-- Art. 4(3a): found without a right to stay in another Member State in January 2024: the stay
-- before is not counted, unless the derogation applies.
#guard !durationMet {} { refugee 2022 with irregularStayElsewhere := some ⟨2024, 1, 10⟩ }
#guard durationMet { irregularStayDerogation := true }
  { refugee 2022 with irregularStayElsewhere := some ⟨2024, 1, 10⟩ }
-- Art. 4(3a) is applied only to applications from 12 June 2026: an earlier application (2026,
-- under the 2011 rule, with an 18-month wait credited in full) is not clipped.
#guard durationMet {}
  { date := ⟨2026, 3, 1⟩
    spells := [{ start := ⟨2021, 3, 1⟩, stop := ⟨2022, 10, 1⟩, basis := .ipApplicant,
                 ipGranted := true },
               { start := ⟨2022, 10, 1⟩, stop := ⟨2026, 3, 1⟩, basis := .internationalProtection }]
    irregularStayElsewhere := some ⟨2024, 1, 10⟩ }

/-! ## Arts. 5 to 7 -/

/-- Resources and insurance, no integration test passed. -/
def amiraConditions : Conditions := { stableResources := true, sicknessInsurance := true,
                                      integration := false }

#guard entitled {} amira amiraConditions
-- Art. 5(2): a Member State requiring integration conditions may refuse.
#guard !entitled { requiresIntegration := true } amira amiraConditions
-- Art. 5(1)(b): no sickness insurance.
#guard !entitled {} amira { amiraConditions with sicknessInsurance := false }
-- Art. 6: public security may justify a refusal, economic considerations may not.
#guard !entitled {} amira amiraConditions (some .publicSecurity)
#guard entitled {} amira amiraConditions (some .economic)
-- Art. 3(2)(a): a student is outside the scope.
#guard !entitled {} { amira with
  spells := [{ start := ⟨2021, 12, 1⟩, stop := ⟨2026, 12, 1⟩, basis := .study }] } amiraConditions
-- Art. 4(1a): protection revoked.
#guard entitled {} (refugee 2022) amiraConditions
#guard !entitled {} { refugee 2022 with ipRevoked := true } amiraConditions

-- Art. 7(2): application on Friday 15 January 2027; six months end on Thursday 15 July 2027.
#guard decisionDeadline [] ⟨2027, 1, 15⟩ == ⟨2027, 7, 15⟩
-- Application on 31 August 2026: 28 February 2027 is a Sunday, so Monday 1 March 2027.
#guard decisionDeadline [] ⟨2026, 8, 31⟩ == ⟨2027, 3, 1⟩

/-! ## Art. 8 -/

#guard permitValidityOk ⟨2027, 1, 15⟩ ⟨2032, 1, 15⟩
#guard !permitValidityOk ⟨2027, 1, 15⟩ ⟨2032, 1, 14⟩
#guard remarkReplyDeadline [] ⟨2027, 3, 10⟩ == ⟨2027, 4, 12⟩

/-! ## Art. 9: loss of status -/

/-- A year in Canada, from 10 January 2027 to the day before `back`. -/
def canada (back : Date) : LossFacts :=
  { absences := [{ firstDay := ⟨2027, 1, 10⟩, returnDay := back }] }

-- Back on 10 January 2028: twelve consecutive months away, the status is lost.
#guard lostBy {} (canada ⟨2028, 1, 10⟩) ⟨2028, 2, 1⟩
-- Back one day earlier: kept.
#guard !lostBy {} (canada ⟨2028, 1, 9⟩) ⟨2028, 2, 1⟩
-- Still away: not yet lost on 9 January 2028, lost on 10 January 2028.
#guard !lostBy {} (canada ⟨2030, 1, 1⟩) ⟨2028, 1, 9⟩
#guard lostBy {} (canada ⟨2030, 1, 1⟩) ⟨2028, 1, 10⟩
-- Art. 9(2): a Member State tolerating 24 months.
#guard !lostBy { euAbsenceMonths := 24 } (canada ⟨2028, 1, 10⟩) ⟨2028, 2, 1⟩
-- A Member State cannot shorten the twelve months.
#guard !lostBy { euAbsenceMonths := 6 } (canada ⟨2028, 1, 9⟩) ⟨2028, 2, 1⟩

/-- Living in another Member State from 10 January 2027 without acquiring status there. -/
def movedWithinEU : LossFacts :=
  { absences := [{ firstDay := ⟨2027, 1, 10⟩, returnDay := ⟨2040, 1, 1⟩, outsideEU := false }] }

-- Art. 9(4): lost after six years away from the granting Member State.
#guard !lostBy {} movedWithinEU ⟨2033, 1, 9⟩
#guard lostBy {} movedWithinEU ⟨2033, 1, 10⟩
#guard !lostBy { msAbsenceYears := 10 } movedWithinEU ⟨2033, 1, 10⟩
-- Art. 9(4), first subparagraph: status acquired in the second Member State.
#guard lostBy {} { movedWithinEU with statusInSecondMS := true } ⟨2028, 1, 1⟩
-- Art. 9(3): optional.
#guard !lostBy {} { publicPolicyThreat := true } ⟨2028, 1, 1⟩
#guard lostBy { publicPolicyLoss := true } { publicPolicyThreat := true } ⟨2028, 1, 1⟩

/-! ## Arts. 11 to 13 -/

#guard restrictionAllowed .social .coreBenefitsOnly
#guard restrictionAllowed .taxBenefits .residenceRequirement
#guard !restrictionAllowed .territory .residenceRequirement
#guard !restrictionAllowed .employment .residenceRequirement
#guard expulsionAllowed .publicPolicy true
#guard !expulsionAllowed .economic true
#guard !expulsionAllowed .publicSecurity false
#guard !expulsionToOtherCountryAllowed true false
#guard !chapterIIIRights false true

/-! ## Chapter III: second Member State -/

#guard chapterIIIApplies true .normal
#guard !chapterIIIApplies true .posted
#guard !chapterIIIApplies true .crossBorderProvider
-- Art. 15(1): entry on 4 May 2027, application by 4 August 2027.
#guard secondMSApplicationDeadline [] ⟨2027, 5, 4⟩ == ⟨2027, 8, 4⟩
#guard secondMSApplicationTimely [] ⟨2027, 5, 4⟩ ⟨2027, 8, 4⟩
#guard !secondMSApplicationTimely [] ⟨2027, 5, 4⟩ ⟨2027, 8, 5⟩
#guard secondMSApplicationTimely [] ⟨2027, 5, 4⟩ ⟨2027, 4, 1⟩
#guard !integrationMeasuresAllowed true
#guard familyOutcome true true == .mustAuthorise
#guard familyOutcome true false == .mayAuthorise
#guard familyOutcome false true == .familyReunification
#guard !healthRefusalAllowed true true
-- Art. 19(1): four months, at most seven.
#guard secondMSDecisionDeadline [] ⟨2027, 8, 4⟩ 0 false == ⟨2027, 12, 6⟩
#guard secondMSDecisionDeadline [] ⟨2027, 8, 4⟩ 6 true == ⟨2028, 3, 6⟩
#guard secondMSDecisionMonths 6 false == 4
#guard secondMSPermit true { stableResources := true, sicknessInsurance := true } none false
#guard !secondMSPermit true { stableResources := true, sicknessInsurance := true }
  (some .publicPolicy) false
-- Art. 21(2): restriction to the permitted activity for 12 months at most.
-- Art. 21(1): equal treatment in the second Member State once the permit is received.
#guard !secondMSRestrictionAllowed true .territory .residenceRequirement
#guard secondMSRestrictionAllowed true .social .coreBenefitsOnly
#guard labourRestrictionAllowed .economic ⟨2027, 9, 1⟩ ⟨2028, 8, 31⟩
#guard !labourRestrictionAllowed .economic ⟨2027, 9, 1⟩ ⟨2028, 9, 1⟩
#guard !labourRestrictionAllowed .study ⟨2027, 9, 1⟩ ⟨2027, 10, 1⟩
#guard secondMSMayWithdraw false .conditionsNoLongerMet
#guard !secondMSMayWithdraw true .publicPolicy
#guard !permanentBanAllowed .notLawfullyResiding
#guard !removalFromUnionAllowed true true false false
#guard removalFromUnionAllowed true true true false

/-! ## Comparison with Directive 2004/38 (Art. 16(3)) -/

-- Five absences of five months, one a year: a Union citizen keeps continuity (six months a year)
-- but a long-term resident does not (ten months in total).
#guard EuLaw.Citizenship.Continuity.continuous
  ((List.range 5).map fun k =>
    { firstDay := ⟨2022 + k, 2, 1⟩, lastDay := ⟨2022 + k, 6, 30⟩ }) ⟨2021, 12, 1⟩ 5
#guard !continuityOk {} tenMonthsDays
  ((List.range 5).map fun k =>
    ({ firstDay := ⟨2022 + k, 2, 1⟩, returnDay := ⟨2022 + k, 7, 1⟩ } : Absence))
  (⟨2021, 12, 1⟩ : Date).toDays (⟨2026, 12, 1⟩ : Date).toDays

end EuLaw.Migration.LongTermResidents.Tests
