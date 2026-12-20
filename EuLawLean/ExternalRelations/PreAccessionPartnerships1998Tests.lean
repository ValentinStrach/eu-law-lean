import EuLawLean.ExternalRelations.PreAccessionPartnerships1998

namespace EuLaw.ExternalRelations.PreAccessionPartnerships1998Tests

open EuLaw.ExternalRelations.PreAccessionPartnerships1998
open EuLaw.Time

/-! Concrete cases for Council Regulation (EC) No 622/98. -/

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

-- 20 March 1998 was a Friday: the third day is Monday 23 March, but the second working
-- day after publication is Tuesday 24 March, so the Reg 1182/71 period ends there.
#guard entryDay == (⟨1998, 3, 24⟩ : Date).toDays
#guard adoptionDate.toDays < entryDay

end EuLaw.ExternalRelations.PreAccessionPartnerships1998Tests
