import EuLawLean.ExternalRelations.EstoniaEuropeAgreement1998

namespace EuLawLean.EstoniaEuropeAgreement1998Tests

open EuLaw.ExternalRelations.EstoniaEuropeAgreement1998
open EuLaw.Time

/-! Concrete cases for Council Regulation (EC) No 595/98. -/

/-! ### Art. 6 and Art. 7: working days -/

-- Request received on Monday 1 June 1998: five working days later is Monday 8 June.
#guard informDeadline ⟨1998, 6, 1⟩ == (⟨1998, 6, 8⟩ : Date).toDays
-- Ten working days: Monday 15 June.
#guard referralDeadline ⟨1998, 6, 1⟩ == (⟨1998, 6, 15⟩ : Date).toDays
-- Consultations deemed completed on Wednesday 1 July 1998.
#guard consultationEnd ⟨1998, 6, 1⟩ == (⟨1998, 7, 1⟩ : Date).toDays

/-! ### Art. 2: the deferral -/

#guard deferralMonths == 3

/-! ### Art. 12: entry into force and application -/

#guard publicationDate == ⟨1998, 3, 17⟩
#guard entryDate == ⟨1998, 3, 18⟩
#guard applicationDate == ⟨1998, 2, 1⟩
#guard applicationDate.toDays < publicationDate.toDays

/-! ### The two earlier trade dates -/

#guard freeTradeAgreementDate == ⟨1994, 12, 19⟩
#guard europeAgreementDate == ⟨1995, 6, 12⟩

end EuLawLean.EstoniaEuropeAgreement1998Tests
