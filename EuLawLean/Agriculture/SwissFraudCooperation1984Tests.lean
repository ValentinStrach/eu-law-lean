import EuLawLean.Agriculture.SwissFraudCooperation1984

namespace EuLaw.Agriculture.SwissFraudCooperation1984Tests

open EuLaw.Agriculture.SwissFraudCooperation1984
open EuLaw.Time

/-! Concrete cases for Council Regulation (EEC) No 2006/84. -/

/-! ### Art. 1: parties and approval -/

#guard parties.length == 2
#guard parties.contains "Swiss Confederation" == true
#guard approved true == true
#guard approved false == false

/-! ### Art. 2: the signatory -/

#guard maySign true == true
#guard maySign false == false

/-! ### Art. 3: entry into force -/

-- 14 July 1984 was a Saturday: the third day is Tuesday 17 July 1984.
#guard entryDay == (⟨1984, 7, 17⟩ : Date).toDays
#guard publicationDate.toDays + 3 <= entryDay
#guard adoptionDate.toDays < entryDay

end EuLaw.Agriculture.SwissFraudCooperation1984Tests
