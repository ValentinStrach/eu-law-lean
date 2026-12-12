import EuLawLean.Consumer.Timeshare

/-! # Timeshare Directive: withdrawal, deposits and recurring termination -/

namespace EuLaw.Consumer.TimeshareTests

open EuLaw.Time EuLaw.Consumer.Timeshare

#guard entryIntoForce == ⟨2009, 2, 23⟩
#guard transpositionAndApplication == ⟨2011, 2, 23⟩

-- A consumer signs a binding preliminary agreement for a timeshare on 12 January.
-- Their copy arrives on the 15th. The later signature of a final contract is immaterial.
private def dates : ContractDates := ⟨⟨2026, 1, 12⟩, ⟨2026, 1, 15⟩⟩
private def holidayFlat : Arrangement := .independent .timeshare dates
private def complete : Documents := ⟨some ⟨2026, 1, 12⟩, some ⟨2026, 1, 8⟩⟩

-- Receipt of the copy, not conclusion or collection of the pre-contract documents,
-- starts the ordinary period. A public holiday on the 29th moves expiry to Friday the 30th.
#guard Date.ofDays (withdrawalEnd [] holidayFlat complete) == ⟨2026, 1, 29⟩
#guard Date.ofDays (withdrawalEnd [⟨2026, 1, 29⟩] holidayFlat complete) == ⟨2026, 1, 30⟩

-- With only the separate form missing the consumer has one year + 14 days.
-- With only the information package missing the period is three months + 14 days.
#guard Date.ofDays (withdrawalEnd [] holidayFlat { complete with withdrawalForm := none }) ==
  ⟨2027, 1, 29⟩
#guard Date.ofDays (withdrawalEnd [] holidayFlat { complete with information := none }) ==
  ⟨2026, 4, 29⟩
#guard Date.ofDays (withdrawalEnd [] holidayFlat ⟨none, none⟩) == ⟨2027, 1, 29⟩

-- Two omissions. Giving the form on 20 January leaves protection for the missing information.
-- Giving the information on 23 January instead leaves protection for the missing form.
#guard Date.ofDays (withdrawalEnd [] holidayFlat ⟨some ⟨2026, 1, 20⟩, none⟩) == ⟨2026, 4, 29⟩
#guard Date.ofDays (withdrawalEnd [] holidayFlat ⟨none, some ⟨2026, 1, 23⟩⟩) == ⟨2027, 1, 29⟩
-- Once both items arrive within their own windows, the later receipt controls.
#guard Date.ofDays (withdrawalEnd [] holidayFlat ⟨some ⟨2026, 1, 20⟩, some ⟨2026, 1, 23⟩⟩) ==
  ⟨2026, 2, 6⟩
#guard Date.ofDays (withdrawalEnd [] holidayFlat ⟨some ⟨2026, 1, 23⟩, some ⟨2026, 1, 20⟩⟩) ==
  ⟨2026, 2, 6⟩

-- A year is a calendar year, even across a leap day: 29 February 2024 + one year
-- clamps to 28 February 2025, and the 14-day addition ends on Friday 14 March.
private def leapDay : Date := ⟨2024, 2, 29⟩
#guard Date.ofDays (withdrawalFormEnd [] leapDay ⟨none, none⟩) == ⟨2025, 3, 14⟩

-- A three-month anniversary that is a public holiday does not shift the combined period.
-- Delivery after the cure window does not grant another 14 days, even if the extended
-- withdrawal period itself has not yet expired.
private def holidayAtAnniversary : List Date := [⟨2026, 4, 15⟩]
#guard Date.ofDays (withdrawalEnd holidayAtAnniversary holidayFlat
  { complete with information := none }) == ⟨2026, 4, 29⟩
#guard Date.ofDays (withdrawalEnd holidayAtAnniversary holidayFlat
  { complete with information := some ⟨2026, 4, 17⟩ }) == ⟨2026, 4, 29⟩
-- Delivery on 16 April is within the adjusted cure window. A fresh 14 days would
-- end on 30 April, but the three-month-plus-14-day outside limit in Annex V is 29 April.
#guard Date.ofDays (withdrawalEnd holidayAtAnniversary holidayFlat
  { complete with information := some ⟨2026, 4, 16⟩ }) == ⟨2026, 4, 29⟩
-- The same boundary applies to the separate form. Delivery on 18 January is after
-- the one-year window ending Friday 15 January 2027, before the 29 January long stop.
#guard Date.ofDays (withdrawalEnd [] holidayFlat
  { complete with withdrawalForm := some ⟨2027, 1, 18⟩ }) == ⟨2027, 1, 29⟩

-- If 15 January 2027 is a holiday, Monday the 18th is within the cure window.
-- Fourteen days from that receipt would end on 1 February; the separate form's outside
-- limit instead expires on 29 January.
#guard Date.ofDays (withdrawalEnd [⟨2027, 1, 15⟩] holidayFlat
  { complete with withdrawalForm := some ⟨2027, 1, 18⟩ }) == ⟨2027, 1, 29⟩

-- The exchange is offered simultaneously, but its contract copy arrives on 27 January.
-- A standalone exchange with that copy date would run until 10 February.
private def exchangeDates : ContractDates := ⟨⟨2026, 1, 12⟩, ⟨2026, 1, 27⟩⟩
#guard Date.ofDays (withdrawalEnd [] (.timeshareWithExchange dates exchangeDates) complete) ==
  ⟨2026, 1, 29⟩
#guard Date.ofDays (withdrawalEnd [] (.independent .exchange exchangeDates) complete) ==
  ⟨2026, 2, 10⟩

-- A letter to the trader, even without the standard form, is posted on the last day.
-- The fact that it arrives the following week does not affect the Art. 7 dispatch test.
private def postedLastDay : WithdrawalNotice := ⟨⟨2026, 1, 29⟩, true⟩
#guard withdrawalEffects [] holidayFlat complete postedLastDay == some ⟨false, 0, 0⟩
#guard withdrawalEffects [] holidayFlat complete ⟨⟨2026, 1, 30⟩, true⟩ == none
#guard withdrawalEffects [] holidayFlat complete { postedLastDay with
  onPaperOrOtherDurableMedium := false } == none
-- Written withdrawal is possible after becoming bound even before the contract copy arrives.
#guard timelyWithdrawal [] holidayFlat complete ⟨⟨2026, 1, 13⟩, true⟩
#guard !timelyWithdrawal [] holidayFlat complete ⟨⟨2026, 1, 11⟩, true⟩

-- Reserving money on the consumer's card for a third party on the last day is prohibited.
-- A missing form keeps the same protection in place beyond the ordinary deadline.
#guard advancePaymentProhibited [] holidayFlat complete ⟨2026, 1, 29⟩ false
#guard !advancePaymentProhibited [] holidayFlat complete ⟨2026, 1, 30⟩ false
#guard advancePaymentProhibited [] holidayFlat { complete with withdrawalForm := none }
  ⟨2026, 1, 30⟩ false
-- An intermediary wants an upfront fee to resell the flat. Even a year later the ban
-- continues for an unsold flat with a live mandate. On an actual sale it ceases under Art. 9(2).
private def resale : Arrangement := .independent .resale dates
#guard advancePaymentProhibited [] resale complete ⟨2027, 2, 1⟩ false
#guard !advancePaymentProhibited [] resale complete ⟨2027, 2, 1⟩ true

-- A holiday club requests its second annual instalment. The consumer receives the request
-- on Saturday 1 August 2026: 15 August is a Saturday, so the final day is Monday the 17th.
private def requestReceived : Date := ⟨2026, 8, 1⟩
#guard !mayTerminateWithoutPenalty [] .timeshare 2 requestReceived ⟨2026, 8, 17⟩
#guard !mayTerminateWithoutPenalty [] .longTermHolidayProduct 1 requestReceived ⟨2026, 8, 17⟩
#guard mayTerminateWithoutPenalty [] .longTermHolidayProduct 2 requestReceived ⟨2026, 8, 17⟩
#guard !mayTerminateWithoutPenalty [] .longTermHolidayProduct 2 requestReceived ⟨2026, 8, 18⟩
#guard !mayTerminateWithoutPenalty [] .longTermHolidayProduct 3 requestReceived ⟨2026, 7, 31⟩

end EuLaw.Consumer.TimeshareTests
