import EuLawLean.Trade.EcscTransition2002

namespace EuLaw.Trade.EcscTransition2002Tests

open EuLaw.Trade.EcscTransition2002
open EuLaw.Time

/-! Concrete cases for Council Regulation (EC) No 963/2002. -/

#guard ecscExpiry == ⟨2002, 7, 23⟩
#guard ecAppliesFrom == ⟨2002, 7, 24⟩
#guard continuingRegulations == ["384/96", "2026/97"]
#guard inForceOnExpiry ⟨2002, 7, 23⟩ == true
#guard inForceOnExpiry ⟨2002, 7, 22⟩ == false
#guard inForceOnExpiry ⟨2003, 1, 1⟩ == true
#guard measureDurationMonths == 60
#guard (expiry ⟨1999, 1, 1⟩) == ⟨2004, 1, 1⟩
#guard entryDate == ecAppliesFrom

end EuLaw.Trade.EcscTransition2002Tests
