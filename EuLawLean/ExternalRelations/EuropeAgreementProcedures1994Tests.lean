import EuLawLean.ExternalRelations.EuropeAgreementProcedures1994

/-!
# Regulation (EC) No 3382/94: tests

Worked cases for `EuropeAgreementProcedures1994.lean`.
-/

namespace EuLaw.ExternalRelations.EuropeAgreementProcedures1994Tests

open EuLaw.Time EuLaw.ExternalRelations.EuropeAgreementProcedures1994

#guard informationWorkingDays == 5
#guard referralWorkingDays == 10
-- Request on Monday 2 March 2026: five working days later is Monday 9 March 2026.
#guard informationDeadline [] ⟨2026, 3, 2⟩ == (⟨2026, 3, 9⟩ : Date).toDays
#guard publication == ⟨1994, 12, 31⟩
#guard entryOn publication == ⟨1995, 1, 1⟩
#guard !applies ⟨1995, 2, 1⟩ ⟨1995, 1, 1⟩
#guard applies ⟨1995, 2, 1⟩ ⟨1995, 2, 1⟩

end EuLaw.ExternalRelations.EuropeAgreementProcedures1994Tests
