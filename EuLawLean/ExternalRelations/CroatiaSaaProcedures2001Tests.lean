import EuLawLean.ExternalRelations.CroatiaSaaProcedures2001

namespace EuLaw.ExternalRelations.CroatiaSaaProcedures2001Tests

open EuLaw.ExternalRelations.CroatiaSaaProcedures2001
open EuLaw.Time

/-! Concrete cases for Council Regulation (EC) No 2248/2001. -/

/-! ### Art. 2, 4 and 7a: the article pairs -/

#guard babyBeefArticle .interimAgreement == 14
#guard babyBeefArticle .saa == 27
#guard fisheryArticle .interimAgreement == 15
#guard fisheryArticle .saa == 28
#guard safeguardArticle .interimAgreement == 25
#guard safeguardArticle .saa == 38
#guard shortageArticle .interimAgreement == 26
#guard shortageArticle .saa == 39

/-! ### Art. 3 and Art. 5: the opinion periods -/

#guard beefOpinionMonths == 1
#guard customsOpinionMonths == 3
#guard assistingCommittees.length == 3

/-! ### Art. 6: rounding and exemption -/

#guard toTenths 537 == 5
#guard fullExemptionAdValorem 100 == true
#guard fullExemptionAdValorem 101 == false
#guard fullExemptionSpecific 100 == true
#guard fullExemptionSpecific 101 == false

/-! ### Art. 7a: the working-day deadlines -/

-- Request received on Monday 20 January 2003: five working days later is Monday 27 January.
#guard informDeadline ⟨2003, 1, 20⟩ == (⟨2003, 1, 27⟩ : Date).toDays
#guard informDeadline ⟨2003, 1, 20⟩ ≤ referralDeadline ⟨2003, 1, 20⟩

end EuLaw.ExternalRelations.CroatiaSaaProcedures2001Tests
