import EuLawLean.ExternalRelations.CzechEuropeAgreement

/-!
# Regulation (EC) No 3296/94: tests

Worked cases for `CzechEuropeAgreement.lean`.
-/

namespace EuLaw.ExternalRelations.CzechEuropeAgreementTests

open EuLaw.Time EuLaw.ExternalRelations.CzechEuropeAgreement

#guard informationWorkingDays == 5
#guard referralWorkingDays == 10
-- Request on Monday 2 March 2026: five working days later is Monday 9 March 2026.
#guard informationDeadline [] ⟨2026, 3, 2⟩ == (⟨2026, 3, 9⟩ : Date).toDays
#guard publication == ⟨1994, 12, 30⟩
#guard entryOn publication == ⟨1994, 12, 31⟩
#guard !applies ⟨1995, 2, 1⟩ ⟨1994, 12, 31⟩
#guard applies ⟨1995, 2, 1⟩ ⟨1995, 2, 1⟩

end EuLaw.ExternalRelations.CzechEuropeAgreementTests
