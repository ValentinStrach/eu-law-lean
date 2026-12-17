import EuLawLean.ExternalRelations.PolandEuropeAgreement1993

/-!
# Regulation (EC) No 3492/93: tests

Worked cases for `PolandEuropeAgreement1993.lean`.
-/

namespace EuLaw.ExternalRelations.PolandEuropeAgreement1993Tests

open EuLaw.Time EuLaw.ExternalRelations.PolandEuropeAgreement1993

#guard informationWorkingDays == 5
#guard referralWorkingDays == 10
-- Request on Monday 2 March 2026: five working days later is Monday 9 March 2026.
#guard informationDeadline [] ⟨2026, 3, 2⟩ == (⟨2026, 3, 9⟩ : Date).toDays
#guard publication == ⟨1993, 12, 21⟩
#guard entryOn publication == ⟨1993, 12, 22⟩
#guard !applies ⟨1994, 2, 1⟩ ⟨1993, 12, 22⟩
#guard applies ⟨1994, 2, 1⟩ ⟨1994, 2, 1⟩

end EuLaw.ExternalRelations.PolandEuropeAgreement1993Tests
