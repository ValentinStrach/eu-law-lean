import EuLawLean.ExternalRelations.PolandInterimProcedures

/-!
# Regulation (EEC) No 518/92: tests

Worked cases for `PolandInterimProcedures.lean`.
-/

namespace EuLaw.ExternalRelations.PolandInterimProceduresTests

open EuLaw.Time EuLaw.ExternalRelations.PolandInterimProcedures

#guard informationWorkingDays == 5
#guard referralWorkingDays == 10
#guard postConsultationWorkingDays == referralWorkingDays
#guard councilMonths == 2
-- Request on Monday 2 March 2026: five working days later is Monday 9 March 2026.
#guard informationDeadline [] ⟨2026, 3, 2⟩ == (⟨2026, 3, 9⟩ : Date).toDays
#guard publication == ⟨1992, 2, 29⟩
#guard entryOn publication == ⟨1992, 3, 1⟩
#guard latest earliestApplication ⟨1992, 2, 1⟩ == earliestApplication
#guard latest earliestApplication ⟨1992, 5, 1⟩ == ⟨1992, 5, 1⟩

end EuLaw.ExternalRelations.PolandInterimProceduresTests
