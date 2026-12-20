import EuLawLean.ExternalRelations.KosovoSaaProcedures2017

namespace EuLaw.ExternalRelations.KosovoSaaProcedures2017Tests

open EuLaw.ExternalRelations.KosovoSaaProcedures2017
open EuLaw.Time

/-! Concrete cases for Regulation (EU) 2017/355. -/

/-! ### Art. 3: rounding and exemption -/

#guard toTenths 537 == 5
#guard fullExemptionAdValorem 100 == true
#guard fullExemptionAdValorem 101 == false
#guard fullExemptionSpecific 100 == true
#guard fullExemptionSpecific 101 == false

/-! ### Art. 5 to Art. 7 -/

#guard tradeClauses.length == 3

/-! ### Art. 8: working days and the referral period -/

-- Request received on Monday 6 March 2017: three working days later is Thursday 9 March.
#guard safeguardDecisionDeadline ⟨2017, 3, 6⟩ == (⟨2017, 3, 9⟩ : Date).toDays
#guard referralPeriodEnd ⟨2017, 3, 1⟩ == (⟨2017, 3, 31⟩ : Date).toDays

/-! ### Art. 9 and Art. 12 -/

#guard tradeDefenceRegulations == ["2016/1036", "2016/1037"]
#guard assistingCommittees.length == 2
#guard committeeProcedures.length == 2

/-! ### Art. 14: entry into force and application -/

#guard publicationDate == ⟨2017, 3, 3⟩
#guard entryDate == ⟨2017, 3, 23⟩
#guard applicationDate == ⟨2016, 4, 1⟩
#guard applicationDate.toDays < publicationDate.toDays

end EuLaw.ExternalRelations.KosovoSaaProcedures2017Tests
