import EuLawLean.Banking.MrelReporting

/-!
# Tests for Regulation (EU) 2021/763: MREL and TLAC reporting and disclosure

Concrete cases: the reference and remittance date counts, the shift to the working day,
the disclosure frequencies and the dates of Art. 17.
-/

namespace EuLaw.Banking.MrelReporting

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Arts. 1 and 2: reference and remittance dates.
#guard quarterlyReferenceDays.length == 4
#guard semiAnnualReferenceDays.length == 2
#guard annualReferenceDays.length == 1
#guard quarterlyRemittance.length == 4
#guard semiAnnualRemittance.length == 2
#guard shiftedRemittance false ⟨2021, 5, 19⟩ == ⟨2021, 5, 19⟩
#guard shiftedRemittance true ⟨2021, 5, 18⟩ == ⟨2021, 5, 19⟩

-- Art. 9: the disclosure frequencies.
#guard quarterlyItems == ["Art. 10(1)", "Art. 12(1)"]
#guard annualItems.length == 3
#guard disclosure15 true false == some .semiAnnual
#guard disclosure15 false false == some .annual
#guard disclosure15 false true == none

-- Art. 17: entry into force on 1 June 2021.
#guard entryDate == ⟨2021, 6, 1⟩

end EuLaw.Banking.MrelReporting
