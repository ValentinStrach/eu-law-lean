import EuLawLean.ExternalRelations.EuropeanPartnerships2004

namespace EuLaw.ExternalRelations.EuropeanPartnerships2004Tests

open EuLaw.ExternalRelations.EuropeanPartnerships2004
open EuLaw.Time

/-! Concrete cases for Council Regulation (EC) No 533/2004. -/

/-! ### Art. 1 and Art. 1a: the partners -/

#guard europeanPartners == ["Albania", "Bosnia and Herzegovina", "Montenegro", "Serbia"]
#guard accessionPartners == ["Croatia", "former Yugoslav Republic of Macedonia"]
#guard (europeanPartners ++ accessionPartners).length == 6

/-! ### Art. 2: the elements -/

#guard partnershipElements.length == 3

/-! ### Art. 3: entry into force -/

-- 24 March 2004 was a Wednesday: the third day is Saturday 27, so the period ends on
-- Monday 29 March 2004.
#guard entryDay == (⟨2004, 3, 29⟩ : Date).toDays
#guard adoptionDate.toDays < entryDay

end EuLaw.ExternalRelations.EuropeanPartnerships2004Tests
