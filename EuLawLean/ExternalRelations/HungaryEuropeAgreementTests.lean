import EuLawLean.ExternalRelations.HungaryEuropeAgreement

/-!
# Regulation (EC) No 3491/93: tests

Worked cases for `HungaryEuropeAgreement.lean`.
-/

namespace EuLaw.ExternalRelations.HungaryEuropeAgreementTests

open EuLaw.Time EuLaw.ExternalRelations.HungaryEuropeAgreement

#guard informationWorkingDays == 5
#guard referralWorkingDays == 10
-- Request on Monday 2 March 2026: five working days later is Monday 9 March 2026.
#guard informationDeadline [] ⟨2026, 3, 2⟩ == (⟨2026, 3, 9⟩ : Date).toDays
-- Ten working days from the same Monday is Monday 16 March 2026.
#guard referralDeadline [] ⟨2026, 3, 2⟩ == (⟨2026, 3, 16⟩ : Date).toDays
#guard publication == ⟨1993, 12, 21⟩
#guard entryOn publication == ⟨1993, 12, 22⟩
#guard !applies ⟨1994, 2, 1⟩ ⟨1993, 12, 22⟩
#guard applies ⟨1994, 2, 1⟩ ⟨1994, 2, 1⟩

end EuLaw.ExternalRelations.HungaryEuropeAgreementTests
