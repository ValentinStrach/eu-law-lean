import EuLawLean.Trade.ExportRulesOverseasDepartments

/-! Tests for Regulation (EEC) No 2604/69 on export rules in the French overseas departments. -/

namespace EuLaw.Trade.ExportRulesOverseasDepartments

open EuLaw.Time

#guard territories.length == 2
#guard applies "French overseas departments" == true
#guard applies "third territory" == false
#guard sameRules "Community" "French overseas departments" == true
#guard entryDate == ⟨1969, 12, 31⟩
#guard publicationDate == ⟨1969, 12, 27⟩
#guard inForce ⟨1969, 12, 31⟩ == true
#guard inForce ⟨1969, 12, 30⟩ == false

end EuLaw.Trade.ExportRulesOverseasDepartments
