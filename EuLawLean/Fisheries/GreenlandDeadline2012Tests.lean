import EuLawLean.Fisheries.GreenlandDeadline2012

/-!
# Regulation (EU) No 972/2012: tests

Worked cases for `GreenlandDeadline2012.lean`.
-/

namespace EuLaw.Fisheries.GreenlandDeadline2012Tests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions.AccessToDocuments
  EuLaw.Fisheries.GreenlandDeadline2012

#guard otherMemberStateMayApply false
#guard !otherMemberStateMayApply true
#guard addWorkingDays [] (⟨2000, 1, 3⟩ : Date).toDays 10 == (⟨2000, 1, 17⟩ : Date).toDays
-- Exact regression tests for all nine Annex rows (Art. 1(3)(a) and (b)).
#guard allStocks.length == 9
#guard allStocks.map (informationDates 2013) ==
  [(⟨2013, 7, 1⟩, ⟨2013, 8, 1⟩),
   (⟨2013, 8, 15⟩, ⟨2013, 9, 15⟩),
   (⟨2013, 8, 1⟩, ⟨2013, 9, 1⟩),
   (⟨2013, 9, 15⟩, ⟨2013, 10, 15⟩),
   (⟨2013, 9, 1⟩, ⟨2013, 10, 1⟩),
   (⟨2013, 8, 1⟩, ⟨2013, 9, 1⟩),
   (⟨2013, 8, 1⟩, ⟨2013, 9, 1⟩),
   (⟨2013, 9, 1⟩, ⟨2013, 10, 1⟩),
   (⟨2013, 9, 30⟩, ⟨2013, 10, 31⟩)]

-- Old bug: 31 September is invalid, but aliases 1 October by day number.
#guard !(decide ((⟨2013, 9, 31⟩ : Date).Valid))
#guard (⟨2013, 9, 31⟩ : Date).toDays == (⟨2013, 10, 1⟩ : Date).toDays
#guard monthBefore ⟨2013, 10, 31⟩ == ⟨2013, 9, 30⟩
#guard (monthBefore ⟨2013, 10, 31⟩).addMonths 1 == ⟨2013, 10, 30⟩
#guard monthBefore ⟨2013, 5, 31⟩ == ⟨2013, 4, 30⟩
#guard monthBefore ⟨2013, 2, 28⟩ == ⟨2013, 1, 28⟩
#guard monthBefore ⟨2013, 6, 1⟩ == ⟨2013, 5, 1⟩

-- January: carry the year, not month zero.
#guard monthBefore ⟨2026, 1, 1⟩ == ⟨2025, 12, 1⟩
#guard monthBefore ⟨2026, 1, 31⟩ == ⟨2025, 12, 31⟩
#guard monthBefore ⟨2, 1, 1⟩ == ⟨1, 12, 1⟩
-- The calendar cannot represent the previous month of January in year 1.
#guard !(decide ((monthBefore ⟨1, 1, 1⟩).Valid))

-- Ordinary and leap Februaries, including Gregorian century rules.
#guard monthBefore ⟨2023, 3, 31⟩ == ⟨2023, 2, 28⟩
#guard monthBefore ⟨2024, 3, 31⟩ == ⟨2024, 2, 29⟩
#guard monthBefore ⟨2024, 2, 29⟩ == ⟨2024, 1, 29⟩
#guard monthBefore ⟨1900, 3, 31⟩ == ⟨1900, 2, 28⟩
#guard monthBefore ⟨2000, 3, 31⟩ == ⟨2000, 2, 29⟩
#guard monthBefore ⟨2100, 3, 31⟩ == ⟨2100, 2, 28⟩

-- Receipt cutoff versus the stricter complete-interval convention.
#guard Date.ofDays (retroDeadline ⟨2013, 10, 31⟩ (.months 1)) == ⟨2013, 9, 29⟩
#guard (informationDates 2018 .codICESXIVNAFO1).1.weekday == .sunday
#guard (informationDates 2018 .codICESXIVNAFO1).1 == ⟨2018, 9, 30⟩
-- Fixed Annex date is Sunday in 2021; no forward adjustment either.
#guard (informationDates 2021 .codICESXIVNAFO1).2.weekday == .sunday
#guard (informationDates 2021 .codICESXIVNAFO1).2 == ⟨2021, 10, 31⟩

-- Inclusive day-of-receipt boundary: cod, first and second information cutoffs.
example : receivedBy ⟨2013, 9, 30⟩ (informationDates 2013 .codICESXIVNAFO1).1 := by decide
example : ¬ receivedBy ⟨2013, 10, 1⟩ (informationDates 2013 .codICESXIVNAFO1).1 := by decide
example : receivedBy ⟨2013, 10, 31⟩ (informationDates 2013 .codICESXIVNAFO1).2 := by decide
example : ¬ receivedBy ⟨2013, 11, 1⟩ (informationDates 2013 .codICESXIVNAFO1).2 := by decide

-- Art. 1(2): distinct clock, from request; one intervening holiday delays it.
#guard Date.ofDays (responseDeadline [] ⟨2026, 3, 2⟩) == ⟨2026, 3, 16⟩
#guard Date.ofDays (responseDeadline [⟨2026, 3, 3⟩] ⟨2026, 3, 2⟩) == ⟨2026, 3, 17⟩
-- Art. 2: third following day even on a Sunday.
#guard entryOn ⟨2026, 1, 1⟩ == ⟨2026, 1, 4⟩
#guard entryOn publication == (⟨2012, 10, 26⟩ : Date)
#guard entryOn publication < appliesFrom

end EuLaw.Fisheries.GreenlandDeadline2012Tests
