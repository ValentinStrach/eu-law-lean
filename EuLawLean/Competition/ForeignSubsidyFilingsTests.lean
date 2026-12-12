import EuLawLean.Competition.ForeignSubsidyFilings

/-!
# Foreign subsidy filings: test cases

Illustrative concentration and procurement records. The working-day calendar is the
published Brussels Commission calendar for the years in question.
-/

namespace EuLaw.Competition.ForeignSubsidyFilingsTests

open EuLaw.Time
open EuLaw.Competition.MergerProcedure (commissionHolidays)
open EuLaw.Competition.ForeignSubsidies (Tender)
open EuLaw.Competition.ForeignSubsidyFilings

private def day (m d : Nat) : Nat := (Date.mk 2026 m d).toDays

-- Art. 25(4): Wednesday 1 April before the Easter closure. Both the FS-CO form and its
-- supporting accounts are transmitted after closing, with a same-day timestamp.
private def evening : ElectronicDelivery :=
  ⟨⟨2026, 4, 1⟩, true, .afterHours, false⟩

#guard evening.receipt commissionHolidays true == some (day 4 7)
#guard evening.receipt commissionHolidays false == some (day 4 1)
#guard { evening with sentAfterHours := false, timestamp := .beforeOrDuringHours
  }.receipt commissionHolidays true == some (day 4 1)
#guard { evening with sent := ⟨2026, 4, 4⟩ }.receipt commissionHolidays false == some (day 4 7)
#guard { evening with defective := true }.receipt commissionHolidays true == none
#guard { evening with timestamp := .sameDayUnconfirmed }.receipt commissionHolidays false == none
#guard { evening with sentAfterHours := false }.receipt commissionHolidays true == none

-- Arts. 25(2), 26(2): a required concentration signature must be qualified.
-- For an FS-PP consortium the leader can sign for all parties it represents.
#guard !concentrationSignatureSufficient true false
#guard concentrationSignatureSufficient true true
#guard concentrationSignatureSufficient false false
#guard procurementFormDulySigned [10, 20, 30] [10, 20, 30]
#guard !procurementFormDulySigned [10, 20, 30] [10, 20]

-- Art. 6: an incomplete balance sheet reaches the Commission on 6 November; a complete
-- correction arrives on the 10th. The ensuing 25 working days end on 15 December.
private def initial : Filing := { initialReceipt := some (day 11 6) }
private def accounts : Filing := { initial with information := .incorrectOrMisleadingNotification }
private def corrected : Filing := { accounts with completeCorrection := some (day 11 10) }

#guard initial.concentrationPreliminaryEnd commissionHolidays == some (day 12 11)
#guard accounts.concentrationPreliminaryEnd commissionHolidays == none
#guard corrected.effectiveDate == some (day 11 10)
#guard corrected.concentrationPreliminaryEnd commissionHolidays == some (day 12 15)
#guard { accounts with completeCorrection := some (day 11 5) }.effectiveDate == none
#guard { initial with initialReceipt := none }.effectiveDate == none
#guard ({ initialReceipt := evening.receipt commissionHolidays true } : Filing).effectiveDate ==
  some (day 4 7)

-- Arts. 6(3) and 7(3): the parties discover a reportable financing change. Even a material
-- change does not restart review unless the Commission exercises its discretion.
private def financing : LaterInformation := ⟨day 11 13, true, true, true, false⟩
private def newDate : LaterInformation := { financing with commissionElectsNewDate := true }

#guard financing.mustCommunicate
#guard { financing with couldSignificantlyAffectAssessment := false }.mustCommunicate
#guard !{ financing with notifiableIfKnown := false }.mustCommunicate
#guard { corrected with laterInformation := [financing] }.effectiveDate == some (day 11 10)
#guard { corrected with laterInformation := [newDate] }.concentrationPreliminaryEnd
  commissionHolidays == some (day 12 18)
#guard { corrected with laterInformation := [{ newDate with couldSignificantlyAffectAssessment := false }]
  }.effectiveDate == some (day 11 10)
#guard { corrected with laterInformation := [newDate, { newDate with received := day 11 12 }]
  }.effectiveDate == some (day 11 13)

-- Arts. 5(3), 7: a EUR 310m rail tender. The authority forwards the form on 6 November.
-- A transmission of the form by the bidder alone, even received, does not start review.
private def rail : Tender := { estimatedValue := 310000000, ffcPerCountry := [5300000] }
private def tender : ProcurementFiling :=
  { submission := rail.submission, filing := initial, formForwardedByAuthority := true }
private def declaration : ProcurementFiling :=
  { tender with submission := { rail with ffcPerCountry := [1800000] }.submission }

#guard tender.openProcedureDeadline commissionHolidays {} == some (day 12 4)
#guard { tender with formForwardedByAuthority := false }.effectiveDate commissionHolidays == none
#guard { tender with clarification := .requested }.effectiveDate commissionHolidays == some (day 11 6)
#guard { tender with clarification := .rejectedForWantOfClarification }.effectiveDate commissionHolidays == none
#guard declaration.effectiveDate commissionHolidays == some (day 11 6)
#guard declaration.openProcedureDeadline commissionHolidays {} == none
#guard { declaration with filing := { corrected with information := .incomplete }
  }.effectiveDate commissionHolidays == some (day 11 10)
#guard { declaration with clarification := .rejectedForWantOfClarification }.effectiveDate commissionHolidays == none
#guard { tender with filing := { corrected with laterInformation := [newDate] }
  }.openProcedureDeadline commissionHolidays {} == some (day 12 11)
#guard { tender with submission := .information }.effectiveDate commissionHolidays == none

-- Regulation 2022/2560 Art. 29(4). A request on Monday 9 November puts the end
-- of the ten working days on Monday 23 November. A late reply cannot revive a
-- tender the Commission has declared irregular and the purchaser has rejected.
private def request : CompletionRequest := { communicated := ⟨2026, 11, 9⟩ }
private def queried : ProcurementFiling :=
  { tender with filing := accounts, completionRequest := some request }
private def lastDayReply : ProcurementFiling :=
  { queried with filing.completeCorrection := some (day 11 23) }
private def lateReply : ProcurementFiling :=
  { queried with filing.completeCorrection := some (day 11 24) }

#guard !queried.irregularityDecisionDue commissionHolidays (day 11 23)
#guard queried.irregularityDecisionDue commissionHolidays (day 11 24)
#guard lastDayReply.effectiveDate commissionHolidays == some (day 11 23)
#guard !lastDayReply.irregularityDecisionDue commissionHolidays (day 11 24)
#guard lateReply.effectiveDate commissionHolidays == none
#guard lateReply.irregularityDecisionDue commissionHolidays (day 11 24)
#guard { lateReply with completionRequest := some { request with decision := .declaredIrregular }
  }.openProcedureDeadline commissionHolidays {} == none
#guard { lateReply with completionRequest := some { request with decision := .rejectedFollowingDecision }
  }.effectiveDate commissionHolidays == none

-- Regulation 2022/2560 Art. 30(4). Receipt of the fresh declaration on 13 November,
-- after the earlier review closed, starts the reopened Chapter 4 clock.
private def freshDeclaration : ProcurementFiling :=
  { declaration with filing.initialReceipt := some (day 11 13) }
#guard freshDeclaration.openProcedureDeadline commissionHolidays {} == none
#guard freshDeclaration.openProcedureDeadline commissionHolidays {} .reopenedUnderArticle30_4 ==
  some (day 12 11)
#guard { freshDeclaration with formForwardedByAuthority := false }.openProcedureDeadline
  commissionHolidays {} .reopenedUnderArticle30_4 == none
#guard { tender with submission := .information }.openProcedureDeadline
  commissionHolidays {} .reopenedUnderArticle30_4 == none

-- Art. 24: Friday 4 December is the twentieth working day. The ensuing pause begins
-- Monday 7 December. A complete update submitted on Sunday 13 December keeps the review
-- suspended through Monday 14 December. An update already submitted on the 4th leaves no pause.
#guard !multiStageSuspendedOn commissionHolidays tender none (day 12 6)
#guard multiStageSuspendedOn commissionHolidays tender none (day 12 7)
#guard multiStageSuspendedOn commissionHolidays tender (some (day 12 13)) (day 12 14)
#guard !multiStageSuspendedOn commissionHolidays tender (some (day 12 13)) (day 12 15)
#guard !multiStageSuspendedOn commissionHolidays tender (some (day 12 4)) (day 12 7)
#guard !multiStageSuspendedOn commissionHolidays declaration none (day 12 7)

-- Arts. 21(2) and 22: one working day after the Easter closure versus an expressly fixed date.
#guard (TimeLimit.workingDays ⟨2026, 4, 1⟩ 1).lastDay commissionHolidays == day 4 7
#guard (TimeLimit.fixedByCommission ⟨2026, 4, 3⟩).lastDay commissionHolidays == day 4 3

-- Annex II, Table 1, for one notifying party and a single third country. Test every
-- upper endpoint and its successor in euro cents under the corrected scale.
private def millionEuros (n : Nat) : Nat := n * 100000000

#guard reportingBand (millionEuros 4 - 1) == none
#guard reportingBand (millionEuros 4) == some .fourToFifty
#guard reportingBand (millionEuros 50) == some .fourToFifty
#guard reportingBand (millionEuros 50 + 1) == some .overFiftyToHundred
#guard reportingBand (millionEuros 100) == some .overFiftyToHundred
#guard reportingBand (millionEuros 100 + 1) == some .overHundredToFiveHundred
#guard reportingBand (millionEuros 500) == some .overHundredToFiveHundred
#guard reportingBand (millionEuros 500 + 1) == some .overFiveHundredToThousand
#guard reportingBand (millionEuros 1000) == some .overFiveHundredToThousand
#guard reportingBand (millionEuros 1000 + 1) == some .overThousand

-- Art. 27: the implementing regulation entered into force before mandatory notifications.
#guard !inForceOn ⟨2023, 7, 12⟩
#guard inForceOn ⟨2023, 7, 13⟩
#guard EuLaw.Competition.ForeignSubsidies.notificationsFrom == ⟨2023, 10, 12⟩

end EuLaw.Competition.ForeignSubsidyFilingsTests
