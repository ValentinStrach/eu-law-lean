import EuLawLean.Regional.FEADIrregularities

/-!
# Regulation (EU) 2015/1976: tests

Worked cases for `FEADIrregularities.lean`, with no public holidays: the quarterly deadlines of
2026, the leap February, and the report, channel and conversion rules.
-/

namespace EuLaw.Regional.FEADIrregularitiesTests

open EuLaw.Time EuLaw.Regional.FEADIrregularities

/-! ## Entry into force (Art. 5) -/

-- OJ L 293 of 10 November 2015: in force the following day.
#guard publication == ⟨2015, 11, 10⟩
#guard entryOn publication == ⟨2015, 11, 11⟩
#guard entryOn ⟨2026, 2, 28⟩ == ⟨2026, 3, 1⟩

/-! ## Quarterly deadlines (Art. 2(1)) -/

#guard quarterEnd 2026 .q1 == ⟨2026, 3, 31⟩
#guard quarterEnd 2026 .q2 == ⟨2026, 6, 30⟩
#guard quarterEnd 2026 .q3 == ⟨2026, 9, 30⟩
#guard quarterEnd 2026 .q4 == ⟨2026, 12, 31⟩

-- Two months after each quarter end, moved off a Sunday: Q1 and Q2 end on Sundays in 2026,
-- Q3 does not, and the Q4 deadline falls on 28 February 2027, a Sunday, moved to 1 March.
#guard initialReportDeadline [] 2026 .q1 == (⟨2026, 6, 1⟩ : Date).toDays
#guard initialReportDeadline [] 2026 .q2 == (⟨2026, 8, 31⟩ : Date).toDays
#guard initialReportDeadline [] 2026 .q3 == (⟨2026, 11, 30⟩ : Date).toDays
#guard initialReportDeadline [] 2026 .q4 == (⟨2027, 3, 1⟩ : Date).toDays

-- The 2016 February has 29 days, so the Q4 2015 deadline is 29 February 2016, a Monday.
#guard initialReportDeadlineDate [] 2015 .q4 == ⟨2016, 2, 29⟩
#guard initialReportDeadlineDate [] 2026 .q4 == ⟨2027, 3, 1⟩

-- A report sent on the deadline day is in time, one day later is late.
#guard inTime (⟨2026, 6, 1⟩ : Date).toDays (initialReportDeadline [] 2026 .q1)
#guard !inTime (⟨2026, 6, 2⟩ : Date).toDays (initialReportDeadline [] 2026 .q1)

/-! ## Immediate cross-border report (Art. 2(3)) -/

#guard mustReportImmediately ⟨true, false, true⟩
#guard mustReportImmediately ⟨false, true, true⟩
#guard !mustReportImmediately ⟨true, true, false⟩

/-! ## Channel (Art. 3) -/

#guard acceptedChannel .ims
#guard !acceptedChannel .email
#guard !acceptedChannel .paper

/-! ## Conversion to euro (Art. 4) -/

#guard conversionSource true false == .euro
#guard conversionSource true true == .euro
#guard conversionSource false true == .article43
#guard conversionSource false false == .mostRecentMonthly

end EuLaw.Regional.FEADIrregularitiesTests
