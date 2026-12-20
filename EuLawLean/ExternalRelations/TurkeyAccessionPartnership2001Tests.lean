import EuLawLean.ExternalRelations.TurkeyAccessionPartnership2001

namespace EuLaw.ExternalRelations.TurkeyAccessionPartnership2001Tests

open EuLaw.ExternalRelations.TurkeyAccessionPartnership2001
open EuLaw.Time

/-! Concrete cases for Council Regulation (EC) No 390/2001. -/

/-! ### Art. 1 to Art. 3 -/

#guard frameworkComponents.length == 2
#guard decisionElements.length == 4
#guard financialImplications == 0

/-! ### Art. 4: suspension -/

#guard mayAct true false == false
#guard mayAct false false == true
#guard mayAct true true == true
#guard mayAct false true == true

/-! ### Art. 5: entry into force -/

-- 28 February 2001 was a Wednesday: the third day is Saturday 3 March, so the period ends on
-- Monday 5 March 2001.
#guard entryDay == (⟨2001, 3, 5⟩ : Date).toDays
#guard adoptionDate.toDays < entryDay

end EuLaw.ExternalRelations.TurkeyAccessionPartnership2001Tests
