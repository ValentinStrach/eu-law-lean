import EuLawLean.ExternalRelations.EuropeAgreementProcedures1998

/-!
# Regulation (EC) No 594/98: tests

Worked cases for `EuropeAgreementProcedures1998.lean`.
-/

namespace EuLaw.ExternalRelations.EuropeAgreementProcedures1998Tests

open EuLaw.Time EuLaw.ExternalRelations.EuropeAgreementProcedures1998

#guard informationWorkingDays == 5
#guard referralWorkingDays == 10
-- Request on Monday 2 March 2026: five working days later is Monday 9 March 2026.
#guard informationDeadline [] ⟨2026, 3, 2⟩ == (⟨2026, 3, 9⟩ : Date).toDays
#guard publication < entryDate
#guard applicationDate < entryDate
#guard entryDate.toDays - applicationDate.toDays == 45

end EuLaw.ExternalRelations.EuropeAgreementProcedures1998Tests
