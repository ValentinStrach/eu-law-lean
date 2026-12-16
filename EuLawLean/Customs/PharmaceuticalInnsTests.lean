import EuLawLean.Customs.PharmaceuticalInns

/-!
# Tests for Regulation (EC) No 129/2007: pharmaceutical INNs

Concrete cases: the annex counts, the salt/ester/hydrate eligibility, the net intermediates
and the dates.
-/

namespace EuLaw.Customs.PharmaceuticalInns

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Arts. 1 to 5: the annexes.
#guard actAnnexes == ["I", "II", "III", "IV"]
#guard amendedTariffLists == ["3", "4", "6"]

-- Art. 2: the modified INNs.
#guard modifiedEligible true true == true
#guard modifiedEligible true false == false
#guard modifiedEligible false true == false

-- Arts. 3 and 4: the intermediates.
#guard netAdded 10 5 == 5
#guard netAdded 5 10 == 0

-- Arts. 1 and 6: the dates.
#guard appliesOn ⟨2007, 1, 1⟩ == true
#guard appliesOn ⟨2006, 12, 31⟩ == false
#guard entryRule ⟨2007, 2, 20⟩ == ⟨2007, 2, 21⟩

end EuLaw.Customs.PharmaceuticalInns
