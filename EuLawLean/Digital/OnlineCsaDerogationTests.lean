import EuLawLean.Digital.OnlineCsaDerogation

/-! Tests for Regulation (EU) 2026/1881 on the temporary CSA derogation. -/

namespace EuLaw.Digital.OnlineCsaDerogation

open EuLaw.Time

-- Arts. 1 and 2: purposes and definitions.
#guard purposes.length == 3
#guard isOnlineCSA true false
#guard isOnlineCSA false true
#guard !(isOnlineCSA false false)

-- Art. 3: the conditions.
#guard !(scannerOk true)
#guard scannerOk false
#guard conditions.length == 7
#guard providerDuties.length == 7
#guard reportOk true false
#guard reportOk false true
#guard !(reportOk false false)
#guard newTechnologyCutoff == ⟨2026, 7, 31⟩
#guard !(isNewTechnology ⟨2026, 7, 30⟩)
#guard isNewTechnology ⟨2026, 7, 31⟩

-- Arts. 4 and 7: the lists.
#guard edpbRequestBy == ⟨2026, 9, 1⟩
#guard providerListBy == ⟨2026, 9, 1⟩
#guard publicListBy == ⟨2026, 10, 1⟩

-- Arts. 8, 9 and 3(1)(g)(vii): the reports.
#guard statisticsFirstBy == ⟨2027, 8, 1⟩
#guard implementationReportBy == ⟨2028, 2, 1⟩
#guard providerReportFirst == ⟨2027, 2, 1⟩
#guard providerReportRecurrent 2028 == ⟨2028, 1, 31⟩

-- Art. 11: entry into force and application.
#guard entryDate == ⟨2026, 7, 31⟩
#guard applicationEnd == ⟨2028, 4, 3⟩
#guard appliesOn ⟨2026, 7, 31⟩
#guard !(appliesOn ⟨2026, 7, 30⟩)
#guard appliesOn ⟨2028, 4, 3⟩
#guard !(appliesOn ⟨2028, 4, 4⟩)

end EuLaw.Digital.OnlineCsaDerogation
