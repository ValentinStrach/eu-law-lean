import EuLawLean.ExternalRelations.BosniaSaaProcedures2015

namespace EuLaw.ExternalRelations.BosniaSaaProcedures2015Tests

open EuLaw.ExternalRelations.BosniaSaaProcedures2015
open EuLaw.Time

/-! Concrete cases for Regulation (EU) 2015/940. -/

/-! ### The two agreements -/

#guard safeguardArticle .interimAgreement == 24
#guard safeguardArticle .saa == 39
#guard shortageArticle .interimAgreement == 25
#guard shortageArticle .saa == 40

/-! ### Art. 3: rounding and exemption -/

#guard toTenths 537 == 5
#guard fullExemptionAdValorem 100 == true
#guard fullExemptionAdValorem 101 == false
#guard fullExemptionSpecific 100 == true
#guard fullExemptionSpecific 101 == false

/-! ### Art. 7 and Art. 8: working days and the referral period -/

#guard emergencyDecisionDeadline ⟨2013, 3, 4⟩ == (⟨2013, 3, 11⟩ : Date).toDays
#guard agriDecisionDeadline ⟨2013, 3, 4⟩ == (⟨2013, 3, 7⟩ : Date).toDays
#guard agriDecisionDeadline ⟨2013, 3, 4⟩ ≤ emergencyDecisionDeadline ⟨2013, 3, 4⟩
#guard referralPeriodEnd ⟨2017, 3, 1⟩ == (⟨2017, 3, 31⟩ : Date).toDays

/-! ### Art. 9 -/

#guard assistingCommittees.length == 2
#guard committeeProcedures.length == 2

/-! ### Art. 14 and Art. 15 -/

#guard repealedRegulation == "594/2008"
#guard publicationDate == ⟨2015, 6, 25⟩
#guard entryDate == ⟨2015, 7, 15⟩

end EuLaw.ExternalRelations.BosniaSaaProcedures2015Tests
