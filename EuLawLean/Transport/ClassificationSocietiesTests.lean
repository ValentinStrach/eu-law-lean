import EuLawLean.Transport.ClassificationSocieties

/-!
# Regulation (EC) No 391/2009: concrete cases

Organisations, turnovers and ships are invented illustrations.
-/

namespace EuLaw.Transport.ClassificationSocietiesTests

open EuLaw.Time EuLaw.Transport.ClassificationSocieties

/-! ## Art. 19 and dates -/

#guard EuLaw.Institutions.OfficialJournal.entryIntoForce published none == inForce
#guard inForce.addMonths 12 == limitedRecognitionReviewBy

/-! ## Arts. 4(3) and 16: the relevant legal entity -/

/-- Art. 2(c): a parent (1) with a national subsidiary (2) and a controlled survey company (3). -/
def group : Organisation :=
  { entities := [{ id := 1 }, { id := 2, controlledBy := some 1 }, { id := 3, controlledBy := some 2 }] }

#guard group.parents == [1]
#guard relevantHolder group 1
#guard !relevantHolder group 2
-- Art. 16: recognition held by the subsidiary is amended in favour of the parent.
#guard art16AmendmentNeeded group 2
#guard art16Holder group 2 == 1
#guard art16Holder group 1 == 1
-- Art. 4(3): the recognition of the parent encompasses the controlled survey company.
#guard encompasses group 1 { id := 3, controlledBy := some 2 }
#guard !encompasses group 2 { id := 3, controlledBy := some 2 }

/-! ## Art. 4(4): limited recognition -/

/-- Art. 4(4): recognition limited to bulk carriers and general cargo ships up to 20 000 GT in
    domestic trade. -/
def limited : Limitation :=
  { types := some [.bulkCarrier, .generalCargo], maxGrossTonnage := some 20000,
    trades := some [.domestic] }

/-- A domestic bulk carrier of 15 000 GT. -/
def coaster : ShipProfile := { type := .bulkCarrier, grossTonnage := 15000, trade := .domestic }
/-- An international tanker of 80 000 GT. -/
def tanker : ShipProfile := { type := .tanker, grossTonnage := 80000, trade := .international }

#guard limited.covers coaster
#guard !limited.covers tanker
#guard !limited.covers { coaster with grossTonnage := 25000 }
#guard !limited.covers { coaster with trade := .international }
#guard unlimited.covers tanker

/-! ## Annex I and Arts. 3, 4 -/

/-- A request with all criteria met. -/
def goodRequest : Request := {}

#guard goodRequest.annexI.met
#guard decision goodRequest == .grant
-- Annex I, B.1: coverage through other organisations' surveyors, justified case.
#guard decision { goodRequest with annexI := { coverage := .otherRecognised true } } == .grant
#guard decision { goodRequest with annexI := { coverage := .otherRecognised false } } == .refuse
-- Annex I, A.6: substantial dependence on a single shipowner client.
#guard decision { goodRequest with annexI := { independence := { dependentOnSingleEnterprise := true } } } == .refuse
-- Art. 3(1): no undertaking on Arts. 8(4), 9, 10 and 11.
#guard decision { goodRequest with undertaking := false } == .refuse
-- Art. 3(3): unacceptable threat under the Art. 14 criteria.
#guard decision { goodRequest with unacceptableThreat := true } == .refuse
-- Annex I, A.6: a surveyor married to the shipowner may not do the survey.
#guard !({ surveyorLinked := true } : Job).permitted
#guard ({} : Job).permitted

/-! ## Arts. 5, 6 and 7 -/

/-- Art. 5: a non-repeated failure without unacceptable threat. -/
def minorFailure : Findings := { failure := true, failureInArt6Scope := true }

#guard art5Applies minorFailure
#guard !fineGround minorFailure
#guard !mustWithdraw minorFailure

/-- Art. 6(1)(a): repeated failure on Art. 10(4) reporting revealing weak internal controls. -/
def repeatedReporting : Findings :=
  { minorFailure with failureRepeated := true, seriousShortcomings := true }

#guard fineGround repeatedReporting
#guard !mustWithdraw repeatedReporting
-- Assumption 1: without serious shortcomings, no fine under Art. 6(1)(a).
#guard !fineGround { repeatedReporting with seriousShortcomings := false }
-- Art. 6(1)(b): deliberately misleading information during the assessment.
#guard fineGround { misleadingInformation := true }
-- Art. 6(2): remedial action not carried out.
#guard periodicPenaltyGround { remedialRequired := true, remedialFailedOrDelayed := true }
#guard !periodicPenaltyGround { remedialRequired := true }

/-- Art. 7(1)(a): repeated and serious failure with an unacceptable threat. -/
def grave : Findings :=
  { failure := true, failureSerious := true, failureRepeated := true, unacceptableThreat := true }

#guard mustWithdraw grave
#guard !art5Applies grave
-- Art. 7(1)(a): serious but not repeated is not enough.
#guard !mustWithdraw { grave with failureRepeated := false }
-- Art. 7(1)(c): one obstruction, a fine but no withdrawal; two, withdrawal.
#guard fineGround { obstructions := 1 } && !mustWithdraw { obstructions := 1 }
#guard mustWithdraw { obstructions := 2 }
#guard mustWithdraw { prevented := true }
-- Art. 7(1)(d), (e).
#guard mustWithdraw { unpaid := true }
#guard mustWithdraw { soughtCover := true }

/-! ## Art. 6(3): the 5 % cap -/

/-- Turnover for in-scope activities: EUR 900, 1 000 and 1 100 million. -/
def society : Turnovers := ⟨90000000000, 100000000000, 110000000000⟩

-- 5 % of the EUR 1 000 million average: EUR 50 million.
#guard aggregateCap society == 5000000000
-- A EUR 30 million fine, then a EUR 15 million fine: within the cap.
#guard withinCap society [3000000000]
#guard withinCap society [1500000000, 3000000000]
#guard headroom society [1500000000, 3000000000] == 500000000
-- A further EUR 6 million exceeds it.
#guard !withinCap society [600000000, 1500000000, 3000000000]
-- Art. 6(2): EUR 100 000 a day, for 60 days: only EUR 5 million is payable.
#guard periodicPayable society [1500000000, 3000000000] 10000000 60 == 500000000
#guard maxDays society [1500000000, 3000000000] 10000000 == 50
-- Art. 6(3): the hearing is a condition of lawfulness.
#guard lawfulFine repeatedReporting society [] { amount := 3000000000 }
#guard !lawfulFine repeatedReporting society [] { amount := 3000000000, memberStatesHeard := false }
#guard !lawfulFine repeatedReporting society [] { amount := 6000000000 }
#guard !lawfulFine minorFailure society [] { amount := 100 }
-- Small organisation: EUR 12, 15 and 18 million give a cap of EUR 750 000.
#guard aggregateCap ⟨1200000000, 1500000000, 1800000000⟩ == 75000000

/-! ## Art. 8(1): assessment at least every two years -/

#guard nextAssessmentDue ⟨2024, 3, 15⟩ == ⟨2026, 3, 15⟩
#guard !overdue ⟨2024, 3, 15⟩ ⟨2026, 3, 15⟩
#guard overdue ⟨2024, 3, 15⟩ ⟨2026, 3, 16⟩
-- End of month: 29 February 2024 gives 28 February 2026.
#guard nextAssessmentDue ⟨2024, 2, 29⟩ == ⟨2026, 2, 28⟩
-- Recognition in 2020, assessments in 2022 and 2024: compliant; a gap of 30 months is not.
#guard scheduleCompliant [⟨2020, 5, 1⟩, ⟨2022, 4, 20⟩, ⟨2024, 4, 1⟩]
#guard !scheduleCompliant [⟨2020, 5, 1⟩, ⟨2022, 4, 20⟩, ⟨2024, 10, 20⟩]

/-! ## Art. 10 -/

-- Art. 10(1): wheel-marked lifejacket, compliant.
#guard equipmentOutcome { wheelMark := true } == .recognise
#guard equipmentOutcome { wheelMark := true, nonCompliant := true } == .mayRefuse
#guard mustInformOthers { nonCompliant := true } true
#guard equipmentOutcome { mutualRecognitionAgreed := true } == .recognise
#guard equipmentOutcome {} == .mayRefuse
-- Art. 10(4): a condition of class not yet overdue is not published; an overdue one is.
#guard !publishedOnWebsite (.conditionOfClass false)
#guard publishedOnWebsite (.conditionOfClass true)
#guard publishedOnWebsite .suspension
-- Art. 10(4): suspension at 10:20 on day 0 (minute 620): recorded and sent at once 71 hours
-- later is on time; sent after recording is not; 73 hours later is late.
#guard databaseOnTime 620 (620 + 71 * 60) (620 + 71 * 60)
#guard !databaseOnTime 620 620 (620 + 60)
#guard !databaseOnTime 620 (620 + 73 * 60) (620 + 73 * 60)
-- Art. 10(5).
#guard !mayIssueStatutory true false
#guard mayIssueStatutory true true
-- Art. 10(6): transfer of a 17-year-old bulk carrier with one overdue survey.
/-- Art. 10(6): a 17-year-old ship with one overdue survey. -/
def transferOld : Transfer := { openOverdueSurveys := 1, shipAgeYears := 17 }
#guard !transferOld.mayIssue
#guard transferOld.specialPrecautions
#guard ({ transferOld with openOverdueSurveys := 0 } : Transfer).mayIssue
#guard ({ fromRecognised := false } : Transfer).specialPrecautions
#guard !({ shipAgeYears := 14 } : Transfer).specialPrecautions

/-! ## Art. 14a -/

#guard delegationPeriodEnd 1 == ⟨2029, 7, 26⟩
#guard oppositionDeadline 1 == ⟨2029, 4, 26⟩
#guard objectionPeriodEnd ⟨2026, 3, 10⟩ false == ⟨2026, 5, 10⟩
#guard objectionPeriodEnd ⟨2026, 3, 10⟩ true == ⟨2026, 7, 10⟩

/-! ## Art. 15 -/

#guard retainsRecognition true false
#guard !retainsRecognition true true
#guard oldLimitationApplies false

end EuLaw.Transport.ClassificationSocietiesTests
