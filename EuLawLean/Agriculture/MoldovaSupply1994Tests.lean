import EuLawLean.Agriculture.MoldovaSupply1994

namespace EuLaw.Agriculture.MoldovaSupply1994Tests

open EuLaw.Agriculture.MoldovaSupply1994
open EuLaw.Time

/-! Concrete cases for Council Regulation (EC) No 2621/94. -/

/-! ### Art. 1: the amendment -/

#guard countriesBefore == ["Tajikistan"]
#guard countriesAfter == ["Tajikistan", "Moldova"]
#guard amendedPlaces.length == 2

/-! ### Art. 2: entry into force -/

#guard publicationDate == ⟨1994, 10, 29⟩
#guard entryDate == ⟨1994, 10, 30⟩
#guard adoptionDate.toDays < entryDate.toDays

end EuLaw.Agriculture.MoldovaSupply1994Tests
