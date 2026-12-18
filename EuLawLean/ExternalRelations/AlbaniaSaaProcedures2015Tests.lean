import EuLawLean.ExternalRelations.AlbaniaSaaProcedures2015

namespace EuLaw.ExternalRelations.AlbaniaSaaProcedures2015Tests

open EuLaw.ExternalRelations.AlbaniaSaaProcedures2015
open EuLaw.Time

/-! Concrete cases for Regulation (EU) 2015/939. -/

/-! ### Art. 3: rounding and exemption -/

#guard toTenths 537 == 5
#guard fullExemptionAdValorem 100 == true
#guard fullExemptionAdValorem 101 == false
#guard fullExemptionSpecific 100 == true
#guard fullExemptionSpecific 101 == false

/-! ### Art. 7 and Art. 8: working days and the referral period -/

-- Request on Monday 6 March 2017: five working days later is Monday 13 March.
#guard emergencyDecisionDeadline ⟨2017, 3, 6⟩ == (⟨2017, 3, 13⟩ : Date).toDays
-- Three working days: Thursday 9 March.
#guard agriDecisionDeadline ⟨2017, 3, 6⟩ == (⟨2017, 3, 9⟩ : Date).toDays
#guard referralPeriodEnd ⟨2017, 3, 1⟩ == (⟨2017, 3, 31⟩ : Date).toDays

/-! ### Art. 9 and Art. 10 -/

#guard assistingCommittees.length == 2
#guard committeeProcedures.length == 2
#guard tradeDefenceRegulations == ["1225/2009", "597/2009"]

/-! ### Art. 14 and Art. 15 -/

#guard repealedRegulation == "1616/2006"
#guard publicationDate == ⟨2015, 6, 25⟩
#guard entryDate == ⟨2015, 7, 15⟩

end EuLaw.ExternalRelations.AlbaniaSaaProcedures2015Tests
