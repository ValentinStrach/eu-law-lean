import EuLawLean.Time.FixedDates

/-! Boundary cases for Regulation 1182/71, Arts. 1 to 6. -/

namespace EuLaw.Time.Reg1182_71.FixedDatesTests

private def fri : Date := ⟨2026, 12, 11⟩
private def sat : Date := ⟨2026, 12, 12⟩
private def sun : Date := ⟨2026, 12, 13⟩
private def mon : Date := ⟨2026, 12, 14⟩

-- Arts. 1 and 6. These rules can govern a pre-existing act from 1 July 1971.
#guard !defaultRulesApply ⟨1971, 6, 30⟩ true true false
#guard defaultRulesApply ⟨1971, 7, 1⟩ true true false
#guard !defaultRulesApply mon false true false
#guard !defaultRulesApply mon true false false
#guard !defaultRulesApply mon true true true

-- Art. 2. A local public holiday need not be an institutional holiday.
#guard !workingAt .memberState [mon] [fri] mon
#guard workingAt .institution [mon] [fri] mon
#guard !workingAt .institution [mon] [fri] fri
#guard !workingAt .institution [] [] sat
#guard !workingAt .memberState [] [] sun
#guard holidayNotices [true, true] true true
#guard !holidayNotices [false, true] true true
#guard !holidayNotices [true, true] false true
#guard !holidayNotices [true, true] true false

-- Art. 3. Count from the next hour, including across midnight into Saturday.
#guard hourlyWindow 23 3 (by decide) (by decide) == (24, 27)
#guard hourlyWindow 13 1 (by decide) (by decide) == (14, 15)
#guard hourlyWindow 0 47 (by decide) (by decide) == (1, 48)
#guard fractionalDays (1 / 2) == 15
#guard fractionalDays (1 / 4) == 15 / 2
#guard fractionalDays (2 / 3) == 20

-- The second day after a Friday is Sunday. A two-day allowance under Art. 3
-- requires two working days, even if Monday, too, is a public holiday.
private def secondDay := FixedDay.following fri 2 (by decide)
#guard secondDay.date == sun
#guard periodEndDate [] fri (.days 2) == ⟨2026, 12, 15⟩
#guard periodEndDate [mon] fri (.days 2) == ⟨2026, 12, 16⟩
#guard unadjustedLastDay fri (.days 2) == sun
#guard unadjustedLastDay sat (.weeks 1) == ⟨2026, 12, 19⟩
#guard unadjustedLastDay ⟨2026, 1, 31⟩ (.months 1) == ⟨2026, 2, 28⟩
#guard periodEndDate [] ⟨2026, 1, 31⟩ (.months 1) == ⟨2026, 3, 2⟩
#guard unadjustedLastDay ⟨2024, 2, 29⟩ (.years 2) == ⟨2026, 2, 28⟩

-- Art. 4. A Sunday provision lasts the entire Sunday, even if expressed by
-- reference to Friday's publication. The two formulations agree.
#guard Effect.entryIntoForce.boundary secondDay == sun.toDays
#guard Effect.takingEffect.boundary (.named sun) == sun.toDays
#guard Effect.application.boundary secondDay == sun.toDays
#guard Effect.expiry.boundary secondDay == mon.toDays
#guard Effect.termination.boundary (.named sun) == mon.toDays
#guard Effect.cessation.boundary secondDay == mon.toDays
#guard !applicableOn secondDay (.named sun) sat
#guard applicableOn secondDay (.named sun) sun
#guard !applicableOn secondDay (.named sun) mon
#guard applicableOn (.named fri) (.named mon) sat
#guard applicableOn (.named fri) (.named mon) mon
#guard Effect.expiry.boundary (.named ⟨2026, 12, 31⟩) ==
  Effect.entryIntoForce.boundary (.named ⟨2027, 1, 1⟩)

-- Art. 5. An implementing action on a specified date is timely in either
-- boundary hour, but not just before or just after that date.
#guard !actionAt secondDay sat 23
#guard actionAt secondDay sun 0
#guard actionAt secondDay sun 23
#guard !actionAt secondDay mon 0
#guard actionAt (.named mon) mon 0
#guard !actionAt (.named mon) sun 23

end EuLaw.Time.Reg1182_71.FixedDatesTests
