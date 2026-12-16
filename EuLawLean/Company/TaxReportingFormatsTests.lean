import EuLawLean.Company.TaxReportingFormats

/-!
# Tests for Regulation (EU) 2024/2952: income tax report formats

Concrete cases: the taxonomy tables of Art. 4, the annex roles, the transitional scope of
Art. 5 and the entry date of Art. 6.
-/

namespace EuLaw.Company.TaxReportingFormats

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Art. 2 and Art. 4: notions, linkbases, formats.
#guard notions.length == 4
#guard linkbases.length == 4
#guard mandatoryFormats == ["XHTML", "Inline XBRL"]
#guard markUpObligatory .table2 == true
#guard markUpObligatory .table3 == false

-- Arts. 3 and 4: the annexes.
#guard annexRoles.length == 4
#guard annexRoles[0]? == some ("I", "common template")

-- Arts. 5 and 6: the transitional scope and entry.
#guard yearCovered ⟨2025, 1, 1⟩ == true
#guard yearCovered ⟨2024, 12, 31⟩ == false
#guard entryDate == ⟨2024, 12, 22⟩

end EuLaw.Company.TaxReportingFormats
