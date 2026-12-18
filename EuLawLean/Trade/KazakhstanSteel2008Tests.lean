import EuLawLean.Trade.KazakhstanSteel2008

namespace EuLaw.Trade.KazakhstanSteel2008Tests

open EuLaw.Trade.KazakhstanSteel2008
open EuLaw.Time

/-! Concrete cases for Council Regulation (EC) No 1531/2007. -/

/-! ### Art. 1: the 2008 period -/

#guard applicationStart == ⟨2008, 1, 1⟩
#guard applicationEnd == ⟨2008, 12, 31⟩
#guard applicationEnd.toDays - applicationStart.toDays + 1 == 366
#guard inPeriod ⟨2008, 2, 29⟩ == true
#guard inPeriod ⟨2008, 12, 31⟩ == true
#guard inPeriod ⟨2007, 12, 31⟩ == false
#guard inPeriod ⟨2009, 1, 1⟩ == false

/-! ### Art. 3 and Art. 4 -/

#guard arrangementsOutsideLimits.length == 5
#guard countsAgainstLimit true == true
#guard requestMet 100 100 == true
#guard requestMet 101 100 == false

/-! ### Art. 9 and Art. 16: paper -/

#guard importPaperOk 54 == false
#guard importPaperOk 55 == true
#guard importPaperOk 65 == true
#guard importPaperOk 66 == false

/-! ### Art. 12: the import licence -/

-- Presentation on Monday 7 January 2008: five working days later is Monday 14 January.
#guard importLicenceDeadline ⟨2008, 1, 7⟩ == (⟨2008, 1, 14⟩ : Date).toDays
#guard presentationDeadline 2008 == ⟨2009, 3, 31⟩
#guard importLicenceMaxMonths == 8

/-! ### Art. 14 and Art. 15 -/

#guard hostOnly "BE" ⟨"BE", true⟩ == true
#guard hostOnly "BE" ⟨"FR", true⟩ == false
#guard mustSuspend 100 100 == false
#guard mustSuspend 101 100 == true
#guard mustRefuse false == true
#guard mustRefuse true == false

/-! ### Art. 17: entry into force -/

#guard entryDate == ⟨2007, 12, 21⟩
#guard entryDate.toDays < applicationStart.toDays

end EuLaw.Trade.KazakhstanSteel2008Tests
