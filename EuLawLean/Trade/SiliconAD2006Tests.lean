import EuLawLean.Trade.SiliconAD2006

namespace EuLaw.Trade.SiliconAD2006Tests

open EuLaw.Trade.SiliconAD2006
open EuLaw.Time

/-! Concrete cases for Council Regulation (EC) No 1739/2006. -/

#guard dutyTenthsPercent == 227
#guard dutyBasisPoints == 2270
#guard ipStart == ⟨2005, 4, 1⟩
#guard ipEnd == ⟨2006, 3, 31⟩
#guard requestDate == ⟨2006, 2, 6⟩
#guard withdrawalDate == ⟨2006, 5, 29⟩
#guard measureMaintained true == true
#guard publicationDate == ⟨2006, 11, 25⟩
#guard entryDate == ⟨2006, 11, 26⟩

end EuLaw.Trade.SiliconAD2006Tests
