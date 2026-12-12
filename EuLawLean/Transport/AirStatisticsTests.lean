import EuLawLean.Transport.AirStatistics

/-!
# Air transport statistics, Regulation (EC) No 437/2003

The threshold cases use passenger totals and kilogram differences. The reference
year examples are synthetic annual series for one airport at a time.
-/

namespace EuLaw.Transport.AirStatistics.Tests

open EuLaw.Time

-- Arts. 7(3) and 12. The observation year started before publication.
#guard inForce == ⟨2003, 3, 31⟩
#guard firstObservation == ⟨2003, 1, 1⟩
#guard firstObservation < inForce

-- Art. 1 and Annex I. A surface leg with a flight code does not count as a flight.
private def airport : Airport := ⟨true, true, true⟩
#guard included airport .commercialService .a1 .availableSeats
#guard !included airport .surface .a1 .flights
#guard !included airport .stateFlight .c1 .allMovements
#guard !included airport .touchAndGo .c1 .allMovements
#guard !included {airport with openToCommercialServices := false} .commercialService .b1 .carried
#guard !included {airport with inMemberStateTreatyTerritory := false} .commercialService .c1 .carried
#guard included airport .commercialGeneral .c1 .commercialMovements
#guard included airport .commercialGeneral .c1 .allMovements
#guard !included airport .commercialGeneral .b1 .carried
#guard included airport .nonCommercialGeneral .c1 .allMovements
#guard !included airport .nonCommercialGeneral .c1 .commercialMovements
#guard !included airport .commercialService .b1 .directTransit
#guard included airport .commercialService .c1 .directTransit

-- Art. 3(2) and (3), Annex II, points 3 and 16 to 18.
-- At 14,980 carried, ten in direct transit and one tonne of mixed cargo reach 15,000.
#guard Traffic.hundredths ⟨14980, 10, 620, 380⟩ == 1500000
#guard category ⟨14980, 10, 620, 379⟩ == .cat0
#guard category ⟨14980, 10, 620, 380⟩ == .cat1
#guard category ⟨14980, 10, 620, 381⟩ == .cat1
#guard category ⟨14999, 0, 0, 0⟩ == .cat0
#guard category ⟨15000, 0, 0, 0⟩ == .cat1
#guard category ⟨15001, 0, 0, 0⟩ == .cat1

-- The upper end of category 1 is inclusive. A cargo-only airport can cross it.
#guard category ⟨0, 0, 14999999, 0⟩ == .cat1
#guard category ⟨0, 0, 14999999, 1⟩ == .cat1
#guard category ⟨0, 0, 14999999, 2⟩ == .cat2
#guard category ⟨149999, 0, 0, 0⟩ == .cat1
#guard category ⟨150000, 0, 0, 0⟩ == .cat1
#guard category ⟨150001, 0, 0, 0⟩ == .cat2
#guard category ⟨149999, 1, 0, 0⟩ == .cat1
#guard category ⟨149999, 1, 0, 1⟩ == .cat2

-- The upper threshold changes the category even though the same tables remain due.
#guard category ⟨1499999, 0, 49, 50⟩ == .cat2
#guard category ⟨1499999, 0, 49, 51⟩ == .cat3
#guard category ⟨1499999, 0, 49, 52⟩ == .cat3
#guard category ⟨1499999, 0, 0, 0⟩ == .cat2
#guard category ⟨1500000, 0, 0, 0⟩ == .cat3
#guard category ⟨1500001, 0, 0, 0⟩ == .cat3

-- Reg. 1358/2003, Art. 1 and Annex I.I. A one-kg decline makes N-1 optional.
private def falling (n : Nat) : Traffic :=
  if n = 2024 then ⟨150000, 0, 1, 0⟩ else ⟨150000, 0, 0, 0⟩

#guard classification? falling 2026 .lowerCategories == some .cat2
#guard classification? falling 2026 .afterDecline == some .cat1
#guard classification? falling 2026 .topCategory == none
#guard classification? falling 2027 .afterDecline == none
#guard classification? falling 2025 .afterDecline == none
#guard classification? falling 2002 .lowerCategories == none

-- The basis can change the duties. Outside scope, no reference year is needed.
#guard scheduleFor? airport falling 2026 .lowerCategories .a1 == some .monthly
#guard scheduleFor? airport falling 2026 .afterDecline .a1 == some .exempt
#guard scheduleFor? airport falling 2026 .afterDecline .c1 == some .annualOnly
#guard scheduleFor? airport falling 2026 .topCategory .c1 == none
#guard scheduleFor? {airport with openToCommercialServices := false}
  falling 2026 .lowerCategories .c1 == some .exempt

-- Both ordinary bases can fit when traffic has grown across the top threshold.
private def growing (n : Nat) : Traffic :=
  if n ≥ 2026 then ⟨1500000, 0, 0, 0⟩ else ⟨1450000, 0, 0, 0⟩

#guard classification? growing 2026 .lowerCategories == some .cat2
#guard classification? growing 2026 .topCategory == some .cat3
#guard classification? growing 2028 .lowerCategories == none
#guard classification? growing 2028 .topCategory == some .cat3

-- Historical reference years for category 3 were 2001 and 2003 respectively.
private def early (n : Nat) : Traffic :=
  if n = 2001 ∨ n = 2003 then ⟨1600000, 0, 0, 0⟩ else ⟨1400000, 0, 0, 0⟩

#guard classification? early 2003 .topCategory == some .cat3
#guard classification? early 2004 .topCategory == some .cat3
#guard classification? early 2005 .topCategory == none

#guard classification? (fun n => if n = 2001 then ⟨0, 0, 0, 0⟩ else ⟨1600000, 0, 0, 0⟩)
  2003 .topCategory == none

-- Art. 3(4) and (5). Outer eligibility limits for relief, never a current exemption.
#guard !reliefPossible 2002 .cat2 .a1 true true
#guard reliefPossible 2003 .cat3 .b1 true true
#guard !reliefPossible 2003 .cat3 .a1 true true
#guard !reliefPossible 2004 .cat3 .b1 true true
#guard reliefPossible 2005 .cat1 .c1 true true
#guard !reliefPossible 2005 .cat1 .a1 true true
#guard reliefPossible 2005 .cat2 .a1 true true
#guard !reliefPossible 2005 .cat2 .a1 false true
#guard !reliefPossible 2005 .cat2 .a1 true false
#guard !reliefPossible 2006 .cat2 .a1 true true

-- Arts. 4(2) and 5. Respondent obligations and aggregate accuracy are distinct.
private def due : Date := ⟨2026, 9, 30⟩
#guard responded due (some ⟨due, true, true⟩)
#guard !responded due none
#guard !responded due (some ⟨⟨2026, 10, 1⟩, true, true⟩)
#guard !responded due (some ⟨due, true, false⟩)
#guard !responded due (some ⟨due, false, true⟩)
#guard !accurate false none
#guard accurate true none
#guard accurate false (some true)
#guard !accurate true (some false)

-- Arts. 3 and 7, Annex I. A1/B1 could be quarterly in 2003 only.
#guard !accepts 2002 .cat2 .a1 (.month 0)
#guard accepts 2003 .cat2 .a1 (.quarter 0)
#guard !accepts 2004 .cat2 .a1 (.quarter 0)
#guard !accepts 2026 .cat0 .c1 .year
#guard accepts 2026 .cat1 .c1 .year
#guard !accepts 2026 .cat1 .c1 (.quarter 3)
#guard !accepts 2026 .cat1 .a1 (.month 0)
#guard accepts 2026 .cat2 .a1 (.month 0)
#guard accepts 2026 .cat3 .b1 (.month 11)
#guard !accepts 2026 .cat3 .b1 (.quarter 3)
#guard !accepts 2026 .cat2 .a1 .year
#guard accepts 2026 .cat2 .c1 .year
#guard accepts 2026 .cat3 .c1 (.quarter 1)
#guard accepts 2026 .cat3 .c1 (.month 5)
#guard !airlineRequired .cat1 .c1
#guard airlineRequired .cat2 .c1
#guard airlineRequired .cat3 .c1
#guard !airlineRequired .cat3 .b1

-- Arts. 7(1) and 8(1). The confidential return still goes to Eurostat.
#guard mustProvide .cat2 .a1 true .eurostat
#guard !mustProvide .cat2 .a1 true .dissemination
#guard mustProvide .cat2 .a1 false .dissemination
#guard !mustProvide .cat1 .b1 false .eurostat

-- Art. 7(3). Calendar month end, leap day, working-day extension and holidays.
#guard periodLast 2024 (.month 1) == ⟨2024, 2, 29⟩
#guard periodLast 2025 (.quarter 1) == ⟨2025, 6, 30⟩
#guard periodLast 2026 .year == ⟨2026, 12, 31⟩
#guard Date.ofDays (deadline [] 2023 (.month 7)) == ⟨2024, 2, 29⟩
#guard Date.ofDays (deadline [] 2024 (.month 1)) == ⟨2024, 8, 29⟩
#guard Date.ofDays (deadline [] 2025 (.month 7)) == ⟨2026, 3, 2⟩
#guard Date.ofDays (deadline [⟨2026, 3, 2⟩] 2025 (.month 7)) == ⟨2026, 3, 3⟩
#guard Date.ofDays (deadline [] 2026 .year) == ⟨2027, 6, 30⟩
#guard timelyReturn [] 2026 .cat1 .c1 .year ⟨2027, 6, 29⟩ true
#guard timelyReturn [] 2026 .cat1 .c1 .year ⟨2027, 6, 30⟩ true
#guard !timelyReturn [] 2026 .cat1 .c1 .year ⟨2027, 7, 1⟩ true
#guard !timelyReturn [] 2026 .cat1 .c1 .year ⟨2027, 6, 29⟩ false
#guard !timelyReturn [] 2026 .cat1 .c1 .year ⟨2026, 12, 30⟩ true

#guard !timelyReturn [] 2026 .cat1 .c1 .year ⟨2027, 2, 30⟩ true

end EuLaw.Transport.AirStatistics.Tests
