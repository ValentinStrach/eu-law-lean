import EuLawLean.Trade.IsraelOriginDecision

/-! Tests for Regulation (EEC) No 3627/83 on the EEC-Israel Cooperation Council Decision. -/

namespace EuLaw.Trade.IsraelOriginDecision

open EuLaw.Time

#guard decisionNumber == "1/83"
#guard applies true == true
#guard applies false == false
#guard amendedArticle == 30
#guard entryDate == ⟨1984, 1, 1⟩
#guard drawbackStart == ⟨1984, 1, 1⟩
#guard extensionYears == 2
#guard postponedStart == 1986
#guard drawbackPossible ⟨1985, 6, 1⟩ == true
#guard drawbackPossible ⟨1986, 1, 1⟩ == false
#guard inForce ⟨1984, 1, 1⟩ == true
#guard inForce ⟨1983, 12, 31⟩ == false

end EuLaw.Trade.IsraelOriginDecision
