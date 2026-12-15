import EuLawLean.Institutions.GenderEqualityInstitute

/-! Tests for Regulation (EC) No 1922/2006 on the European Institute for Gender Equality. -/

namespace EuLaw.Institutions.GenderEqualityInstitute

open EuLaw.Time

-- Arts. 9 to 11: bodies.
#guard components.length == 3
#guard councilRepresentatives == 18
#guard commissionRepresented == true
#guard forumMembers 27 == 27

-- Arts. 6 and 7: independence and documents.
#guard independent true == true
#guard accessUnder "1049/2001" == true
#guard arrangementsAdopted "Management Board" == true

-- Arts. 14 and 15: budget dates.
#guard financialYearStart 2026 == ⟨2026, 1, 1⟩
#guard financialYearEnd 2026 == ⟨2026, 12, 31⟩
#guard provisionalAccountsLimit 2026 == ⟨2026, 3, 1⟩
#guard finalAccountsLimit 2026 == ⟨2026, 3, 31⟩

end EuLaw.Institutions.GenderEqualityInstitute
