import EuLawLean.Trade.VoluntaryRestraintIncrease1970

namespace EuLaw.Trade.VoluntaryRestraintIncrease1970Tests

open EuLaw.Trade.VoluntaryRestraintIncrease1970
open EuLaw.Time

/-! Concrete cases for Council Regulation (EEC) No 1471/70. -/

/-! ### Art. 1 -/

#guard procedureArticle == 11
#guard correspondingArticles == [2, 6]
#guard considerations.length == 3

/-! ### Art. 2: entry into force -/

-- 27 July 1970 was a Monday: the third day is Thursday 30 July.
#guard entryDay == (⟨1970, 7, 30⟩ : Date).toDays
#guard adoptionDate.toDays < entryDay

end EuLaw.Trade.VoluntaryRestraintIncrease1970Tests
