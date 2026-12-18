import EuLawLean.Trade.SteelKazakhstan2006

namespace EuLaw.Trade.SteelKazakhstan2006Tests

open EuLaw.Trade.SteelKazakhstan2006
open EuLaw.Time

/-! Concrete cases for Council Regulation (EC) No 1870/2006. -/

/-! ### Art. 1: the application period -/

#guard applicationStart == ⟨2007, 1, 1⟩
#guard applicationEnd == ⟨2007, 12, 31⟩
#guard applicationEnd.toDays - applicationStart.toDays + 1 == 365

/-! ### Art. 3: arrangements outside the limits -/

#guard arrangementsOutsideLimits.length == 5
#guard countsAgainstLimit true == true
#guard countsAgainstLimit false == false

/-! ### Art. 9 and Art. 16: paper weights -/

#guard importPaperOk 54 == false
#guard importPaperOk 55 == true
#guard importPaperOk 60 == true
#guard importPaperOk 65 == true
#guard importPaperOk 66 == false
#guard documentSizeMm == (210, 297)

/-! ### Art. 12: the import licence -/

-- Presentation on Monday 4 December 2006: five working days later is Monday 11 December.
#guard importLicenceDeadline ⟨2006, 12, 4⟩ == (⟨2006, 12, 11⟩ : Date).toDays
#guard presentationDeadline 2007 == ⟨2008, 3, 31⟩
#guard importLicenceValidityMonths == 4

/-! ### Art. 14 and Art. 15 -/

#guard eligible ⟨"BE", true⟩ == eligible ⟨"FR", true⟩
#guard hostOnly "BE" ⟨"BE", true⟩ == true
#guard hostOnly "BE" ⟨"FR", true⟩ == false
#guard mustSuspend 100 100 == false
#guard mustSuspend 101 100 == true
#guard mustRefuse false == true
#guard mustRefuse true == false

/-! ### Art. 18: entry into force -/

#guard entryDate == publicationDate
#guard publicationDate.toDays < (⟨2007, 1, 1⟩ : Date).toDays

end EuLaw.Trade.SteelKazakhstan2006Tests
