import EuLawLean.ExternalRelations.AndorraTobacco2001

namespace EuLaw.ExternalRelations.AndorraTobacco2001Tests

open EuLaw.ExternalRelations.AndorraTobacco2001
open EuLaw.Time

/-! Concrete cases for Council Regulation (EC) No 2302/2001. -/

/-! ### The preferential rate -/

#guard preferenceShareBp == 6000
#guard preferentialAmount 10000 == 6000
#guard preferentialAmount 0 == 0
-- Rounding down: 60 % of 999 cents is 599 cents.
#guard preferentialAmount 999 == 599
#guard preferentialAmount 5 == 3

/-! ### Art. 2 and Art. 3 -/

#guard coveredHeadings == [2402, 2403]
#guard mayIssueCertificate true true == true
#guard mayIssueCertificate true false == false
#guard mayIssueCertificate false true == false
#guard drawbackPermitted true == false
#guard drawbackPermitted false == true

/-! ### Art. 4 and Art. 5 -/

#guard endorsementLanguages.length == 12
#guard duplicateLanguages.length == 9
#guard retroactiveMaxMonths == 3

/-! ### Art. 6, Art. 9 and Art. 11 -/

#guard validityMonths == 4
#guard mayAcceptLate false false == false
#guard mayAcceptLate true false == true
#guard mayAcceptLate false true == true
#guard preservationYears == 3
#guard verificationReplyMonths == 10
#guard refusesPreference false false == false
#guard refusesPreference true false == true
#guard refusesPreference false true == true

/-! ### Art. 13: entry into force -/

#guard publicationDate == ⟨2001, 11, 28⟩
#guard entryDate == ⟨2001, 11, 29⟩
#guard entryDate.toDays < (⟨2002, 1, 1⟩ : Date).toDays

end EuLaw.ExternalRelations.AndorraTobacco2001Tests
