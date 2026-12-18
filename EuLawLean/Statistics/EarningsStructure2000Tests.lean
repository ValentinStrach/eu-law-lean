import EuLawLean.Statistics.EarningsStructure2000

namespace EuLaw.Statistics.EarningsStructure2000Tests

open EuLaw.Statistics.EarningsStructure2000
open EuLaw.Time

/-! Concrete cases for Commission Regulation (EC) No 1916/2000. -/

/-! ### Art. 1 and Annex I -/

#guard variableGroups.length == 4
#guard classifications == ["NACE", "ISCO-08", "ISCED 2011"]
#guard optionalCodes.length == 6
#guard isOptional "1.6" == true
#guard isOptional "2.9" == true
#guard isOptional "2.1" == false
#guard isOptional "4.1" == false

/-! ### Art. 3: entry into force -/

#guard publicationDate == ⟨2000, 9, 9⟩
#guard entryDate.toDays == (⟨2000, 9, 29⟩ : Date).toDays

end EuLaw.Statistics.EarningsStructure2000Tests
