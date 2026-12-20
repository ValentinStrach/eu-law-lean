import EuLawLean.Statistics.LabourForceAdHoc2013

namespace EuLaw.Statistics.LabourForceAdHoc2013Tests

open EuLaw.Statistics.LabourForceAdHoc2013
open EuLaw.Time

/-! Concrete cases for Commission Regulation (EU) No 318/2013. -/

/-! ### Art. 1: the programme -/

#guard modules.length == 3
#guard modules.map (·.referenceYear) == [2016, 2017, 2018]
#guard modules.map (·.subModules) == [2, 3, 3]
#guard (modules.map (·.subModules)).sum == 8

/-! ### Art. 2: entry into force -/

-- Publication on 9 April 2013 (a Tuesday): the seventh day is 16 April 2013.
#guard entryDay == (⟨2013, 4, 16⟩ : Date).toDays
#guard entryDay < (⟨2016, 1, 1⟩ : Date).toDays

end EuLaw.Statistics.LabourForceAdHoc2013Tests
