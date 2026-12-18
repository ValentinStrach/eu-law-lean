import EuLawLean.Customs.OriginRules1992

namespace EuLaw.Customs.OriginRules1992Tests

open EuLaw.Customs.OriginRules1992
open EuLaw.Time

/-! Concrete cases for Council Regulation (EEC) No 3576/92. -/

/-! ### Art. 1 and Art. 2 -/

#guard beneficiaries.length == 21
#guard originBases.length == 2
#guard whollyObtainedKinds.length == 3

/-! ### Art. 4 and Art. 5 -/

#guard simpleOperations.length == 8
#guard confersOrigin true == false
#guard confersOrigin false == true
#guard directTransport true true == true
#guard directTransport true false == false

/-! ### Art. 6: entry into force -/

-- 12 December 1992 was a Saturday: the seventh day is Saturday 19, so the period ends on
-- Monday 21 December 1992.
#guard entryDay == (⟨1992, 12, 21⟩ : Date).toDays

end EuLaw.Customs.OriginRules1992Tests
