import EuLawLean.Statistics.LabourForceAdHoc2000

namespace EuLaw.Statistics.LabourForceAdHoc2000Tests

open EuLaw.Statistics.LabourForceAdHoc2000
open EuLaw.Time

/-! Concrete cases for Commission Regulation (EC) No 1626/2000. -/

/-! ### Art. 1: the programme -/

#guard modules.length == 4
#guard modules.map (·.referenceYear) == [2001, 2002, 2003, 2004]
#guard modules.map (·.transmissionDeadline) == [⟨2002, 3, 31⟩, ⟨2003, 3, 31⟩, ⟨2004, 3, 31⟩, ⟨2005, 3, 31⟩]
#guard modules.head?.map (·.name) == some "length and patterns of working time"
#guard secondQuarter == [4, 5, 6]

/-! ### Art. 1: the deadline boundary -/

#guard before ⟨2002, 3, 30⟩ ⟨2002, 3, 31⟩ == true
#guard before ⟨2002, 3, 31⟩ ⟨2002, 3, 31⟩ == false
#guard before ⟨2002, 4, 1⟩ ⟨2002, 3, 31⟩ == false

/-! ### Art. 2: entry into force -/

#guard publicationDate == ⟨2000, 7, 26⟩
#guard entryDate == ⟨2000, 8, 15⟩
#guard entryDate.toDays < (⟨2001, 1, 1⟩ : Date).toDays

end EuLaw.Statistics.LabourForceAdHoc2000Tests
