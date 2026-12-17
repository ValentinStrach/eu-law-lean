import EuLawLean.Fisheries.AlienSpeciesAquaculture2007

/-!
# Regulation (EC) No 708/2007: tests

Worked cases for `AlienSpeciesAquaculture2007.lean`.
-/

namespace EuLaw.Fisheries.AlienSpeciesAquaculture2007Tests

open EuLaw.Time EuLaw.Fisheries.AlienSpeciesAquaculture2007

#guard !riskAssessmentRequired .routine
#guard riskAssessmentRequired .nonRoutine
#guard mayGrantPermit .routine false
#guard !mayGrantPermit .nonRoutine false
#guard mayGrantPermit .nonRoutine true
#guard (⟨2008, 1, 1⟩ : Date).addMonths 6 == (⟨2008, 7, 1⟩ : Date)
#guard monitoringYears 1 == 2
#guard monitoringYears 3 == 3
#guard monitoringYears 2 == 2
#guard entryOn publication == (⟨2007, 7, 18⟩ : Date)
#guard entryOn publication < applicationDate ⟨2008, 1, 1⟩
#guard applicationDate ⟨2008, 12, 1⟩ == (⟨2009, 1, 1⟩ : Date)

end EuLaw.Fisheries.AlienSpeciesAquaculture2007Tests
