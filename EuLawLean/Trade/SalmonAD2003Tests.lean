import EuLawLean.Trade.SalmonAD2003

namespace EuLaw.Trade.SalmonAD2003Tests

open EuLaw.Trade.SalmonAD2003
open EuLaw.Time

/-! Concrete cases for Council Regulation (EC) No 930/2003. -/

#guard coveredCnCodes.length == 4
#guard norwayProceedings == [.antiDumping, .antiSubsidy]
#guard chileFaeroeProceedings == [.antiDumping]
#guard norwayCountries == ["Norway"]
#guard chileFaeroeCountries == ["Chile", "Faeroe Islands"]
#guard publicationDate == ⟨2003, 5, 29⟩
#guard entryDate == ⟨2003, 5, 30⟩

end EuLaw.Trade.SalmonAD2003Tests
