import EuLawLean.Trade.SteelCoilsAD2004

namespace EuLaw.Trade.SteelCoilsAD2004Tests

open EuLaw.Trade.SteelCoilsAD2004
open EuLaw.Time

/-! Concrete cases for Council Regulation (EC) No 1615/2004. -/

#guard terminatedCountries == ["Taiwan", "Serbia and Montenegro", "India"]
#guard noMeasuresCountries == ["Egypt", "Slovakia", "Turkey"]
#guard identicalTreatment false false == true
#guard identicalTreatment true false == false
#guard retroactivityDate == ⟨2003, 3, 20⟩
#guard publicationDate == ⟨2004, 9, 17⟩
#guard entryDate == ⟨2004, 9, 18⟩
#guard reviewNoticeDate == ⟨2001, 12, 20⟩

end EuLaw.Trade.SteelCoilsAD2004Tests
