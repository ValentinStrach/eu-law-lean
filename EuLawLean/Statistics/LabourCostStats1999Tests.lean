import EuLawLean.Statistics.LabourCostStats1999

namespace EuLaw.Statistics.LabourCostStats1999Tests

open EuLaw.Statistics.LabourCostStats1999
open EuLaw.Time

/-! Concrete cases for Commission Regulation (EC) No 1726/1999. -/

/-! ### Art. 1 and Annex I: tables and variables -/

#guard validTableSet [.a] == true
#guard validTableSet [.a, .b, .c] == true
#guard validTableSet [.a, .b] == false
#guard validTableSet [] == false
#guard validTableSet [.b, .c] == false
#guard sampleVariables.length == 8
#guard (sampleVariables.filter (fun v => v.delivery == .optional)).length == 4

/-! ### Art. 2a: NACE versions -/

#guard naceVersions2008.length == 2
#guard compulsoryRev11 .a == true
#guard compulsoryRev11 .b == false
#guard compulsoryRev11 .c == false

/-! ### Art. 3: entry into force -/

#guard publicationDate == ⟨1999, 8, 3⟩
#guard entryDate.toDays == (⟨1999, 8, 23⟩ : Date).toDays

end EuLaw.Statistics.LabourCostStats1999Tests
