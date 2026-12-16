import EuLawLean.Finance.AccountingEquivalence

/-!
# Tests for Regulation (EC) No 1569/2007: third-country accounting equivalence

Concrete cases: the transitional period boundaries, the acceptance conditions and the
entry date.
-/

namespace EuLaw.Finance.AccountingEquivalence

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 4: the transitional period.
#guard inTransitional ⟨2008, 12, 31⟩ == false
#guard inTransitional ⟨2009, 1, 1⟩ == true
#guard inTransitional ⟨2010, 6, 15⟩ == true
#guard inTransitional ⟨2016, 3, 31⟩ == true
#guard inTransitional ⟨2016, 4, 1⟩ == false

-- Art. 4: the acceptance conditions and the amendment.
#guard accepted true false == true
#guard accepted false true == true
#guard accepted false false == false
#guard amendRequired false == true
#guard amendRequired true == false

-- Art. 5: entry into force on the third day after publication of 22 December 2007.
#guard entryDate == ⟨2007, 12, 25⟩

end EuLaw.Finance.AccountingEquivalence
