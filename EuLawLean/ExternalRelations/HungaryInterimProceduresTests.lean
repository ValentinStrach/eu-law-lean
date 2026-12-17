import EuLawLean.ExternalRelations.HungaryInterimProcedures

/-!
# Regulation (EEC) No 519/92: tests

Worked cases for `HungaryInterimProcedures.lean`.
-/

namespace EuLaw.ExternalRelations.HungaryInterimProceduresTests

open EuLaw.Time EuLaw.ExternalRelations.HungaryInterimProcedures

#guard informationWorkingDays == 5
#guard referralWorkingDays == 10
#guard councilDecisionWorkingDays == 20
-- Request on Monday 2 March 2026: five working days later is Monday 9 March 2026.
#guard informationDeadline [] ⟨2026, 3, 2⟩ == (⟨2026, 3, 9⟩ : Date).toDays
#guard mayTakeMeasures true false
#guard mayTakeMeasures false true
#guard !mayTakeMeasures false false
#guard entryOn publication == ⟨1992, 3, 1⟩
#guard latest earliestApplication ⟨1992, 2, 1⟩ == earliestApplication
#guard latest earliestApplication ⟨1992, 5, 1⟩ == ⟨1992, 5, 1⟩

end EuLaw.ExternalRelations.HungaryInterimProceduresTests
