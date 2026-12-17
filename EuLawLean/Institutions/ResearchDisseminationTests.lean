import EuLawLean.Institutions.ResearchDissemination

/-!
# Regulation (EEC) No 2380/74: tests

Worked cases for `ResearchDissemination.lean`.
-/

namespace EuLaw.Institutions.ResearchDisseminationTests

open EuLaw.Time EuLaw.Institutions.ResearchDissemination

#guard researchProgrammes.length == 8
#guard accessJustified .research
#guard accessJustified .production
#guard !accessJustified .none
#guard licenceGranted ⟨true, true⟩
#guard !licenceGranted ⟨true, false⟩
#guard !licenceGranted ⟨false, true⟩
#guard exclusiveAvailableFrom ⟨2026, 1, 15⟩ == ⟨2026, 7, 15⟩
#guard exclusiveEnd ⟨2026, 7, 15⟩ == ⟨2031, 7, 15⟩
#guard (⟨2026, 1, 15⟩ : Date) < exclusiveAvailableFrom ⟨2026, 1, 15⟩
#guard entryDeadline [] publication == (⟨1974, 9, 24⟩ : Date).toDays

end EuLaw.Institutions.ResearchDisseminationTests
