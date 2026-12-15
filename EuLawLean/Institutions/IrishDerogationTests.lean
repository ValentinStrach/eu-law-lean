import EuLawLean.Institutions.IrishDerogation

/-! Tests for Regulation (EU, Euratom) 2015/2264 on the Irish language derogation. -/

namespace EuLaw.Institutions.IrishDerogation

open EuLaw.Time

-- Art. 1 and Annex: the phase-out.
#guard categories.length == 8
#guard phaseOutDate .epcDirective == ⟨2017, 1, 1⟩
#guard phaseOutDate .epcDecision == ⟨2018, 1, 1⟩
#guard phaseOutDate .councilRegulation == ⟨2020, 1, 1⟩
#guard phaseOutDate .commissionRegulation == ⟨2021, 1, 1⟩
#guard !(derogationAppliesToJointRegulation true)
#guard derogationAppliesToJointRegulation false

-- Art. 1 and Art. 4: the extension and the cessation.
#guard extensionStart == ⟨2017, 1, 1⟩
#guard extensionYears == 5
#guard derogationCessation == ⟨2022, 1, 1⟩

-- Arts. 2 and 3: the reports.
#guard progressReportLimit == ⟨2019, 10, 31⟩
#guard capacityReportLimit == ⟨2021, 6, 30⟩

-- Art. 5: the deletion.
#guard deletedArticle == 3

-- Art. 6: entry into force and application.
#guard entryDate == ⟨2015, 12, 8⟩
#guard applicationDate == ⟨2017, 1, 1⟩

end EuLaw.Institutions.IrishDerogation
