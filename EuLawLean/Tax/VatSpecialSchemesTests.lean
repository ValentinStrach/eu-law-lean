import EuLawLean.Tax.VatSpecialSchemes

/-!
# Tests for Regulation (EU) 2020/194: VAT special schemes

Concrete cases: the three schemes, the unique references, the request elements and the
transitional and entry dates.
-/

namespace EuLaw.Tax.VatSpecialSchemes

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 1 and Art. 2: schemes and actors.
#guard schemes.length == 3
#guard payers.length == 2

-- Art. 6: references.
#guard referencesDistinct [11, 12, 13] == true
#guard referencesDistinct [11, 12, 11] == false

-- Art. 6a: the request.
#guard requestElements.length == 5

-- Arts. 7 and 8: transitional and entry dates.
#guard oldRulesApply ⟨2021, 6, 30⟩ == true
#guard oldRulesApply ⟨2021, 7, 1⟩ == false
#guard entryDate == ⟨2020, 3, 4⟩
#guard applicationDate == ⟨2021, 7, 1⟩

end EuLaw.Tax.VatSpecialSchemes
