import EuLawLean.Institutions.MalteseLanguageDerogation

/-! Tests for Regulation (EC) No 930/2004 on the Maltese language derogation. -/

namespace EuLaw.Institutions.MalteseLanguageDerogation

open EuLaw.Time

#guard startDate == ⟨2004, 5, 1⟩
#guard endDate == ⟨2007, 4, 30⟩
#guard derogationApplies true == false
#guard derogationApplies false == true
#guard reviewMonths == 30
#guard maxMonths == 48
#guard backlogDate == ⟨2007, 4, 30⟩
#guard backlogLimit == ⟨2008, 12, 31⟩
#guard publishedBy ⟨2008, 12, 31⟩ == true
#guard publishedBy ⟨2009, 1, 1⟩ == false
#guard entryDate == startDate

end EuLaw.Institutions.MalteseLanguageDerogation
