import EuLawLean.Statistics.LabourMarket

/-! # Regulation (EU) 2025/941: scope, deadlines and transition cases -/

namespace EuLaw.Statistics.LabourMarket.Tests

open EuLaw.Time

-- Art. 15. Publication, entry into force and application are distinct.
#guard inForce == ⟨2025, 6, 9⟩
#guard appliesFrom == ⟨2026, 1, 1⟩

-- Arts. 2, 3 and 7. A negative percentage and a mixed-source business sample.
#guard gapPercent 2500 2750 == some (-25000, 2500)
#guard gapPercent 0 2200 == none
private def allCriteria := EuropeanStatistics.QualityCriterion.all
#guard sourcesOK [.survey true true true, .administrative] true allCriteria
#guard !sourcesOK [.survey true true false, .administrative] true allCriteria
#guard !sourcesOK [.survey false false false] true allCriteria
#guard !sourcesOK [] true allCriteria
#guard !sourcesOK [.privateHolder] false allCriteria
#guard !sourcesOK [.administrative] true []

-- Art. 5(1)-(2). Exact 3%, one employee above, and one bad year out of three.
private def atLimit : Counts := ⟨30000, 1000000, 800000⟩
private def over : Counts := ⟨30001, 1000000, 800000⟩
private def large : Roster := ⟨⟨false, over, over, over⟩, []⟩
private def small : Roster := ⟨⟨false, over, atLimit, over⟩, []⟩
#guard large.required 2027
#guard !small.required 2027
#guard !qualifies ⟨false, atLimit, atLimit, atLimit⟩
#guard qualifies ⟨true, atLimit, atLimit, atLimit⟩
#guard !qualifies ⟨true, atLimit, ⟨24000, 1000000, 800000⟩, atLimit⟩

-- Art. 5(3). A June 2027 notification after an assessment ending in 2026.
#guard notificationDeadline [] ⟨2026, 12, 31⟩ == ⟨2027, 6, 30⟩
private def joining : Roster := { small with notices := [.above ⟨2027, 6, 30⟩] }
private def leaving : Roster := { large with notices := [.below ⟨2027, 6, 30⟩] }
#guard !required joining .hourlyIndex (.quarter 2029 .q4) .early
#guard required joining .hourlyIndex (.quarter 2030 .q1) .early
#guard required leaving .vacantPosts (.quarter 2027 .q4) .early
#guard !required leaving .vacantPosts (.quarter 2028 .q1) .early
#guard required leaving .occupiedPosts (.quarter 2028 .q1) .finalData

-- Art. 6. A local unit with one employee in an enterprise of ten.
private def unit : UnitData := ⟨.localUnit, true, .C, 1, 10, false⟩
#guard inPopulation .jobVacancies unit
#guard inPopulation .costStructure unit
#guard !inPopulation .costStructure { unit with enterpriseEmployees := 9 }
#guard !inPopulation .costIndex { unit with employees := 0 }
#guard !inPopulation .jobVacancies { unit with resident := false }
#guard inPopulation .jobVacancies { unit with kind := .enterprise, employees := 10 }
#guard !inPopulation .earnings { unit with kind := .enterprise, employees := 10 }
#guard !inPopulation .payGap { unit with section21 := .A }
#guard !inPopulation .jobVacancies { unit with section21 := .U }
#guard !inPopulation .costStructure { unit with section21 := .V }
private def sensitive : UnitData := { unit with section21 := .P, confidential := true }
#guard !employeeCovered sensitive
#guard inPopulation .jobVacancies sensitive
#guard inPopulation .earnings { sensitive with confidential := false }

-- Art. 4, Annex. Four-year cycles, month-end clipping and the special weekend rule.
#guard !scheduled .earnings (.year 2022)
#guard due [] small .earnings (.year 2026) .finalData == some ⟨⟨⟨2028, 5, 1⟩, true⟩, true⟩
#guard !scheduled .earnings (.year 2027)
#guard scheduled .earnings (.year 2030)
#guard !scheduled .costStructure (.year 2026)
#guard due [] small .costStructure (.year 2028) .finalData ==
  some ⟨⟨⟨2030, 7, 1⟩, true⟩, false⟩
#guard scheduled .costStructure (.year 2032)
#guard !scheduled .payGap (.year 2026)
#guard due [] large .payGap (.year 2027) .finalData == some ⟨⟨⟨2029, 1, 31⟩, false⟩, false⟩
#guard due [] large .payGap (.year 2027) .early == none
#guard !scheduled .annualWeights (.quarter 2027 .q4)
#guard !scheduled .annualWeights (.year 2026)
#guard due [] large .annualWeights (.year 2027) .finalData ==
  some ⟨⟨⟨2028, 6, 5⟩, true⟩, false⟩
#guard due [] large .annualWeights (.year 2027) .early == none
#guard !scheduled .hourlyIndex (.year 2027)
#guard !scheduled .vacantPosts (.quarter 2026 .q4)
#guard !scheduled .hourlyIndex (.quarter 2026 .q4)

-- Art. 4(2), Art. 5 and Annex. T = 31 March. Day 45 is Saturday 15 May.
private def first : Reference := .quarter 2027 .q1
private def monday : Deadline := ⟨⟨2027, 5, 17⟩, true⟩
#guard first.last == ⟨2027, 3, 31⟩
#guard due [] large .vacantPosts first .early == some ⟨monday, false⟩
#guard due [] large .occupiedPosts first .early == some ⟨monday, false⟩
#guard due [] large .hourlyIndex first .early == some ⟨monday, false⟩
#guard due [] small .vacantPosts first .early == none
#guard due [] small .hourlyIndex first .early == none
#guard due [] small .vacantPosts first .finalData == some ⟨⟨⟨2027, 6, 9⟩, false⟩, false⟩
#guard due [] large .occupiedPosts first .finalData == some ⟨⟨⟨2027, 6, 9⟩, false⟩, false⟩
#guard due [] small .hourlyIndex first .finalData == some ⟨⟨⟨2027, 6, 4⟩, false⟩, false⟩
#guard due [] large .hoursIndex first .early == none
#guard due [] large .totalCostIndex first .finalData == none

-- 2025/2295 Annex I, point 2.2. Only the total over all covered sections is compulsory.
#guard earlySeriesRequired large .vacantPosts first true .unadjusted
#guard earlySeriesRequired large .occupiedPosts first true .seasonal
#guard !earlySeriesRequired large .occupiedPosts first false .seasonal
#guard !earlySeriesRequired small .vacantPosts first true .seasonal
#guard earlySeriesRequired large .hourlyIndex first true .calendar
#guard !earlySeriesRequired large .hourlyIndex first true .calendarAndSeasonal

-- Art. 4(5)-(7). The earnings structure package must have both kinds of microdata.
#guard (Return.mk monday true).accepts (.microdata true true false) true true true true
#guard !(Return.mk monday true).accepts (.microdata true false false) true true true true
#guard !(Return.mk monday true).accepts .aggregates true true true true
#guard (Return.mk monday false).accepts .aggregates true true true true
#guard !(Return.mk monday false).accepts .aggregates true true true false

-- Annex, note 2. Monday 11:59 CET is timely, 12:00 is late. A holiday on that
-- Monday does not cause a second rollover. A weekday holiday uses the ordinary rule.
#guard monday.onTime ⟨2027, 5, 16⟩ 1439
#guard monday.onTime ⟨2027, 5, 17⟩ 719
#guard !monday.onTime ⟨2027, 5, 17⟩ 720
#guard !monday.onTime ⟨2027, 5, 18⟩ 0
#guard due [⟨2027, 5, 17⟩] large .vacantPosts first .early == some ⟨monday, false⟩
#guard due [⟨2027, 6, 4⟩] large .hourlyIndex first .finalData ==
  some ⟨⟨⟨2027, 6, 7⟩, false⟩, false⟩

-- Other quarter ends. Q3 + 45 is a Sunday. Q4 crosses New Year and a leap day.
#guard due [] small .occupiedPosts (.quarter 2027 .q2) .finalData ==
  some ⟨⟨⟨2027, 9, 8⟩, false⟩, false⟩
#guard due [] large .vacantPosts (.quarter 2027 .q3) .early ==
  some ⟨⟨⟨2027, 11, 15⟩, true⟩, false⟩
#guard due [] leaving .occupiedPosts (.quarter 2027 .q4) .early ==
  some ⟨⟨⟨2028, 2, 14⟩, false⟩, false⟩
#guard due [] small .hourlyIndex (.quarter 2027 .q4) .finalData ==
  some ⟨⟨⟨2028, 3, 6⟩, true⟩, false⟩
#guard due [] small .vacantPosts (.quarter 2027 .q4) .finalData ==
  some ⟨⟨⟨2028, 3, 10⟩, false⟩, false⟩
#guard due [] small .vacantPosts (.quarter 2028 .q4) .finalData ==
  some ⟨⟨⟨2029, 3, 12⟩, true⟩, false⟩

-- Art. 7 and 2026/1315 Annex II. The earnings report rolls past a holiday on Monday.
#guard qualityDue [⟨2028, 10, 2⟩] .earnings 2026 == some ⟨2028, 10, 3⟩
#guard qualityDue [] .earnings 2027 == none
#guard qualityDue [] .payGap 2027 == some ⟨2029, 7, 2⟩
#guard qualityDue [] .costStructure 2028 == some ⟨2030, 12, 2⟩
#guard qualityDue [] .costIndex 2027 == some ⟨2028, 10, 2⟩
#guard qualityDue [] .jobVacancies 2027 == some ⟨2028, 8, 31⟩
#guard qualityChangeLimit [] ⟨2027, 11, 30⟩ == ⟨2028, 2, 29⟩

-- Art. 11. The request runs from entry into force, not application.
#guard requestDeadline [] inForce == ⟨2025, 9, 9⟩
#guard extensionRequestBy ⟨2028, 8, 31⟩ == ⟨2028, 2, 29⟩
#guard extensionRequestBy ⟨2030, 3, 31⟩ == ⟨2029, 9, 30⟩

#guard durationAllowed .vacantPosts 12 12 true
#guard !durationAllowed .vacantPosts 13 0 true
#guard durationAllowed .annualWeights 24 12 true
#guard !durationAllowed .annualWeights 24 13 true
#guard durationAllowed .costStructure 48 12 true
#guard !durationAllowed .earnings 48 0 false

-- Art. 14. Outstanding transmissions survive, including a period straddling repeal.
#guard survives .structures530_1999 ⟨2025, 12, 31⟩
#guard !survives .structures530_1999 ⟨2026, 1, 1⟩
#guard survives .index450_2003 ⟨2026, 10, 1⟩
#guard survives .vacancies453_2008 ⟨2026, 12, 31⟩
#guard !survives .vacancies453_2008 ⟨2027, 1, 1⟩
#guard !referenceIsToNewAct .vacancies453_2008 ⟨2026, 12, 31⟩
#guard referenceIsToNewAct .vacancies453_2008 ⟨2027, 1, 1⟩

end EuLaw.Statistics.LabourMarket.Tests
