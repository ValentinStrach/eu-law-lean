import EuLawLean.Customs.CanaryTextileImports1997

/-!
# Regulation (EC) No 1087/97: tests

Worked cases for `CanaryTextileImports1997.lean`.
-/

namespace EuLaw.Customs.CanaryTextileImports1997Tests

open EuLaw.Time EuLaw.Customs.CanaryTextileImports1997

#guard !inTextileChapters 49
#guard inTextileChapters 50
#guard inTextileChapters 63
#guard !inTextileChapters 64
#guard measureApplies .canaryDomestic
#guard !measureApplies .restOfCommunity
#guard t5Required true
#guard redirectedRegulations.length == 3
#guard t5Boxes.length == 3
#guard inTime (reportDeadline 1997 7) ⟨1997, 7, 15⟩
#guard !inTime (reportDeadline 1997 7) ⟨1997, 7, 16⟩
#guard entryOn publication == (⟨1997, 6, 20⟩ : Date)

end EuLaw.Customs.CanaryTextileImports1997Tests
