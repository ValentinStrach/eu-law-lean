import EuLawLean.Finance.AmlThirdCountries

/-!
# Tests for Regulation (EU) 2019/758: AML minimum action in third countries

Concrete cases: the general obligations, the 28-day notification deadline (with a leap
February), the closure measures and the dates of Art. 9.
-/

namespace EuLaw.Finance.AmlThirdCountries

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Arts. 2 to 7: the obligations and restricted areas.
#guard generalObligations.length == 4
#guard restrictedAreas.length == 5
#guard approvalOk true true == true
#guard approvalOk true false == false
#guard approvalOk false true == false

-- Art. 4: the 28-day deadline.
#guard notifiedInTime ⟨2024, 1, 1⟩ ⟨2024, 1, 29⟩ == true
#guard notifiedInTime ⟨2024, 1, 1⟩ ⟨2024, 1, 30⟩ == false
#guard notificationDeadline ⟨2025, 2, 1⟩ == ⟨2025, 3, 1⟩

-- Art. 8: the closure measures.
#guard closures.length == 3
#guard closeScope true == "all operations"
#guard closeScope false == "some operations"

-- Art. 9: entry and application.
#guard entryDate == ⟨2019, 6, 3⟩
#guard appliesFrom == ⟨2019, 9, 3⟩

end EuLaw.Finance.AmlThirdCountries
