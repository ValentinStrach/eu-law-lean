import EuLawLean.Budget.EPPO

/-!
# Council Regulation (EU) 2017/1939 (EPPO): tests with stylised cases

Every case is invented: amounts, persons and dates are not those of any real investigation.
The holiday list is stylised, not the official calendar of any Member State.
-/

namespace EuLaw.Budget.EPPOTests

open EuLaw.Time EuLaw.Budget.EPPO

/-- Stylised public holidays around the end of 2026. -/
def holidays2026 : List Date := [⟨2026, 12, 24⟩, ⟨2026, 12, 25⟩, ⟨2026, 12, 31⟩, ⟨2027, 1, 1⟩]

/-! ## Art. 120: dates -/

#guard entryIntoForce == ⟨2017, 11, 20⟩
#guard tasksAssumed == ⟨2021, 6, 1⟩
#guard !operational ⟨2021, 5, 31⟩
#guard operational ⟨2021, 6, 1⟩

/-! ## Art. 2(1): participating Member States -/

#guard (participants ⟨2026, 12, 11⟩).length == 25
#guard (participants ⟨2017, 11, 20⟩).length == 20
-- The Netherlands joined on 22 August 2018, Malta on 28 August 2018.
#guard !MemberState.NL.participates ⟨2018, 8, 21⟩
#guard MemberState.NL.participates ⟨2018, 8, 22⟩
#guard MemberState.MT.participates ⟨2018, 8, 28⟩
-- Poland from 20 March 2024, Sweden from 19 July 2024, Hungary from 2 August 2026.
#guard !MemberState.PL.participates ⟨2024, 3, 19⟩
#guard MemberState.PL.participates ⟨2024, 3, 20⟩
#guard MemberState.SE.participates ⟨2024, 7, 19⟩
#guard !MemberState.HU.participates ⟨2026, 8, 1⟩
#guard MemberState.HU.participates ⟨2026, 8, 2⟩
#guard !MemberState.IE.participates ⟨2026, 12, 11⟩
-- Offences covered: Poland and Hungary reach back to offences after 1 June 2021.
#guard MemberState.PL.offenceCovered ⟨2021, 6, 2⟩
#guard !MemberState.PL.offenceCovered ⟨2021, 6, 1⟩
#guard MemberState.HU.offenceCovered ⟨2022, 3, 15⟩
#guard !MemberState.SE.offenceCovered ⟨2023, 1, 10⟩
#guard MemberState.SE.offenceCovered ⟨2024, 7, 20⟩
#guard MemberState.DE.offenceCovered ⟨2018, 1, 5⟩
#guard !MemberState.DE.offenceCovered ⟨2017, 11, 20⟩
#guard !MemberState.DK.offenceCovered ⟨2025, 1, 1⟩
-- Arts. 24 to 27 and 31 in Hungary await the appointment of its European Prosecutor.
#guard !MemberState.HU.evocationRulesApply none ⟨2026, 12, 11⟩
#guard MemberState.HU.evocationRulesApply (some ⟨2027, 1, 15⟩) ⟨2027, 2, 4⟩
#guard !MemberState.HU.evocationRulesApply (some ⟨2027, 1, 15⟩) ⟨2027, 2, 3⟩
#guard MemberState.FR.evocationRulesApply none ⟨2026, 12, 11⟩

/-! ## Arts. 22, 23 and 25: competence and its exercise -/

/-- A EUR 12 million VAT carousel through three Member States. -/
def carousel12m : Case :=
  { offence := .vatFraud, memberStatesConnected := 3, totalDamage := 1_200_000_000,
    unionDamage := 150_000_000, committedInMemberState := true }

/-- The same carousel with a total damage of EUR 9.9 million. -/
def carousel9m : Case := { carousel12m with totalDamage := 990_000_000 }

/-- A EUR 10 million VAT fraud exactly at the threshold, in two Member States. -/
def carouselAtThreshold : Case :=
  { carousel12m with memberStatesConnected := 2, totalDamage := 1_000_000_000 }

#guard carousel12m.competent
#guard carousel12m.mayExercise
#guard !carousel9m.competent
#guard carouselAtThreshold.competent
#guard !domesticVatFraud.competent
#guard carouselFraud.mayExercise

/-- A EUR 8 000 subsidy fraud by a farmer, no Union official, no Union-level repercussion. -/
def smallSubsidyFraud : Case :=
  { offence := .expenditureFraud, memberStatesConnected := 1, totalDamage := 800_000,
    unionDamage := 800_000, committedInMemberState := true }

/-- The same fraud with Union-level repercussions. -/
def smallSubsidyRepercussions : Case := { smallSubsidyFraud with unionLevelRepercussions := true }

#guard smallSubsidyFraud.competent
#guard !smallSubsidyFraud.mayExercise
#guard smallSubsidyRepercussions.mayExercise
#guard smallOfficialFraud.mayExercise

/-- A customs duty fraud of EUR 200 000 with a linked national offence carrying a heavier
    maximum sentence, not instrumental. -/
def customsWithLinked : Case :=
  { offence := .revenueFraud, memberStatesConnected := 1, totalDamage := 20_000_000,
    unionDamage := 20_000_000, committedInMemberState := true,
    linked := some { maxSanctionPif := 60, maxSanctionLinked := 96, instrumental := false } }

/-- The same, where the linked forgery was instrumental. -/
def customsInstrumental : Case :=
  { customsWithLinked with
    linked := some { maxSanctionPif := 60, maxSanctionLinked := 96, instrumental := true } }

#guard customsWithLinked.mustRefrain
#guard !customsWithLinked.mayExercise
#guard customsInstrumental.mayExercise

/-- A corruption case harming the Union by EUR 50 000 and a national agency by EUR 400 000. -/
def corruptionOtherVictim : Case :=
  { offence := .passiveCorruption, memberStatesConnected := 1, totalDamage := 45_000_000,
    unionDamage := 5_000_000, otherVictimDamage := some 40_000_000,
    committedInMemberState := true }

/-- The same with national consent and the EPPO better placed (Art. 25(4)). -/
def corruptionConsent : Case :=
  { corruptionOtherVictim with nationalConsent := true, eppoBetterPlaced := true }

/-- A procurement fraud with the same split: Art. 25(3)(b) does not apply. -/
def procurementOtherVictim : Case := { corruptionOtherVictim with offence := .procurementFraud }

#guard corruptionOtherVictim.refrainVictim
#guard !corruptionOtherVictim.mayExercise
#guard corruptionConsent.mayExercise
#guard !procurementOtherVictim.refrainVictim
#guard procurementOtherVictim.mayExercise

/-- An income tax fraud: national direct taxes are excluded (Art. 22(4)). -/
def incomeTax : Case := { carousel12m with offence := .revenueFraud, directTax := true }

#guard !incomeTax.competent

/-- A fraud committed abroad by a Union staff member, with extraterritorial jurisdiction. -/
def staffAbroad : Case :=
  { smallOfficialFraud with
    committedInMemberState := false, byUnionStaff := true, extraterritorialJurisdiction := true }

/-- The same without extraterritorial jurisdiction. -/
def staffAbroadNoJurisdiction : Case := { staffAbroad with extraterritorialJurisdiction := false }

#guard staffAbroad.competent
#guard !staffAbroadNoJurisdiction.competent
#guard organisationCompetence true
#guard !linkedCompetence true true

/-! ## Art. 24: reporting -/

/-- A complete report sent without undue delay. -/
def fullReport : Report :=
  { facts := true, damageAssessment := true, legalQualification := true, persons := true,
    withoutUndueDelay := true }

/-- A report without damage assessment. -/
def noDamageReport : Report := { fullReport with damageAssessment := false }

#guard fullReport.compliant
#guard !noDamageReport.compliant
#guard customsWithLinked.mustReport true
#guard !smallSubsidyFraud.mustReport true
#guard smallSubsidyFraud.mustReport false
#guard !carousel9m.mustReport false

/-! ## Art. 27: right of evocation -/

-- Received on Monday 7 December 2026: five days end on Saturday 12, moved to Monday 14.
#guard evocationDeadline [] ⟨2026, 12, 7⟩ 0 == (⟨2026, 12, 14⟩ : Date).toDays
#guard evocationInTime [] ⟨2026, 12, 7⟩ 0 ⟨2026, 12, 14⟩
#guard !evocationInTime [] ⟨2026, 12, 7⟩ 0 ⟨2026, 12, 15⟩
-- Prolonged by five days: ten days end on Thursday 17 December.
#guard evocationInTime [] ⟨2026, 12, 7⟩ 5 ⟨2026, 12, 17⟩
#guard !evocationInTime [] ⟨2026, 12, 7⟩ 8 ⟨2026, 12, 18⟩
-- Received on Friday 18 December 2026: five days end on Wednesday 23.
#guard evocationDeadline holidays2026 ⟨2026, 12, 18⟩ 0 == (⟨2026, 12, 23⟩ : Date).toDays
-- Received on Saturday 19 December: the last day, 24 December, is a holiday; it moves to 28.
#guard evocationDeadline holidays2026 ⟨2026, 12, 19⟩ 0 == (⟨2026, 12, 28⟩ : Date).toDays
#guard standstill [] ⟨2026, 12, 7⟩ 0 (⟨2026, 12, 10⟩ : Date).toDays
#guard mayEvokeLate true false false
#guard !mayEvokeLate true false true
#guard notEvokeGuidelinesAvailable 9_999_999
#guard !notEvokeGuidelinesAvailable 10_000_000

/-! ## Arts. 9, 10 and 13 to 17: structure -/

-- Art. 9(1): statutory seats, the Hungarian European Prosecutor not yet appointed.
#guard collegeSize ⟨2026, 12, 11⟩ == 26
#guard collegeSize tasksAssumed == 23
#guard collegeAdopts 14 12 false
#guard collegeAdopts 13 13 true
#guard !collegeAdopts 13 13 false
#guard twoThirds 18 26
#guard !twoThirds 17 26
#guard ChamberMatter.other.voters == 4
#guard ChamberMatter.delegation.voters == 3
#guard mayDelegate 5_000_000 (.dismiss .limitation)
#guard !mayDelegate 5_000_000 (.dismiss .lackOfEvidence)
#guard !mayDelegate 10_000_000 .bringToJudgment
#guard chiefReviewInTime [] ⟨2026, 12, 7⟩ ⟨2026, 12, 10⟩
#guard !chiefReviewInTime [] ⟨2026, 12, 7⟩ ⟨2026, 12, 11⟩
#guard delegatedProsecutorsValid 2
#guard !delegatedProsecutorsValid 1
#guard Office.chiefProsecutor.termYears == 7
#guard Office.delegatedProsecutor.renewable

/-! ## Arts. 30 to 32: measures and cross-border investigations -/

#guard measuresGuaranteed 48
#guard !measuresGuaranteed 36
#guard authorisationIn true true == some .assistingState
#guard authorisationIn false true == some .handlingState
#guard authorisationIn false false == none
-- C-281/22: the assisting court reviews only enforcement.
#guard MeasureAspect.enforcement.reviewableInAssistingState
#guard !MeasureAspect.justification.reviewableInAssistingState
#guard MeasureAspect.adoption.priorReviewInHandlingState true
-- Consultation from Monday 7 December 2026: seven working days end on Wednesday 16.
#guard nthWorkingDayAfter [] (⟨2026, 12, 7⟩ : Date).toDays 7 == (⟨2026, 12, 16⟩ : Date).toDays
#guard !referToChamber [] ⟨2026, 12, 7⟩ ⟨2026, 12, 16⟩ false true
#guard referToChamber [] ⟨2026, 12, 7⟩ ⟨2026, 12, 17⟩ false true
#guard !referToChamber [] ⟨2026, 12, 7⟩ ⟨2026, 12, 17⟩ false false

/-! ## Art. 34: referral -/

/-- A procurement fraud harming the Union by EUR 200 000 and another victim by EUR 400 000. -/
def procurementLarger : Case := { procurementOtherVictim with unionDamage := 20_000_000 }

/-- The same split for a corruption offence: not covered by the second guideline. -/
def corruptionLarger : Case := { corruptionOtherVictim with unionDamage := 20_000_000 }


#guard mustRefer incomeTax true
#guard mustRefer customsWithLinked false
#guard !mustRefer customsWithLinked true
#guard !mustRefer carousel12m false
-- Art. 25(4): national consent overrides Art. 25(3)(b), so no referral.
#guard !mustRefer corruptionConsent false
#guard mustRefer corruptionOtherVictim false
#guard referralGuidelinesCover smallSubsidyFraud
#guard referralGuidelinesCover procurementLarger
#guard !referralGuidelinesCover carousel12m
#guard !referralGuidelinesCover corruptionLarger
-- Referred on Monday 7 December 2026: 30 days end on Wednesday 6 January 2027.
#guard !remainsCompetent [] ⟨2026, 12, 7⟩ (some ⟨2027, 1, 6⟩)
#guard remainsCompetent [] ⟨2026, 12, 7⟩ (some ⟨2027, 1, 7⟩)
#guard remainsCompetent [] ⟨2026, 12, 7⟩ none

/-! ## Art. 36: indictment -/

-- Draft submitted on Monday 7 December 2026: 21 days end on Monday 28 December.
#guard bringsToJudgment [] ⟨2026, 12, 7⟩ (some (⟨2026, 12, 20⟩, .accepts))
#guard !bringsToJudgment [] ⟨2026, 12, 7⟩ (some (⟨2026, 12, 20⟩, .instructs))
#guard bringsToJudgment [] ⟨2026, 12, 7⟩ (some (⟨2026, 12, 29⟩, .instructs))
#guard bringsToJudgment [] ⟨2026, 12, 7⟩ none
#guard !ChamberResponse.dismisses.permitted

/-! ## Arts. 39 and 40: dismissal and simplified prosecution -/

#guard limitationExpired ⟨2026, 6, 30⟩ ⟨2026, 12, 11⟩
#guard !limitationExpired ⟨2027, 6, 30⟩ ⟨2026, 12, 11⟩
#guard mustDismiss [.limitation]
#guard !mustDismiss []
#guard mayReopen true false
#guard !mayReopen true true
#guard procurementOtherVictim.consultNational
#guard !corruptionOtherVictim.consultNational

/-- A plea agreement available under national law, without consultation. -/
def pleaNoConsult : SimplifiedProcedure :=
  { nationalLawProvides := true, consulted := false, chamberAgrees := true,
    termsFulfilled := true }

/-- The same after consulting the national prosecution authorities. -/
def pleaConsulted : SimplifiedProcedure := { pleaNoConsult with consulted := true }

#guard pleaNoConsult.disposed smallSubsidyRepercussions
#guard !pleaNoConsult.disposed procurementOtherVictim
#guard pleaConsulted.disposed procurementOtherVictim

end EuLaw.Budget.EPPOTests
