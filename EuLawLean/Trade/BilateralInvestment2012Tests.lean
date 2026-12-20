import EuLawLean.Trade.BilateralInvestment2012

namespace EuLaw.Trade.BilateralInvestment2012Tests

open EuLaw.Trade.BilateralInvestment2012
open EuLaw.Time

/-! Concrete cases for Regulation (EU) No 1219/2012. -/

/-! ### Art. 2 and Art. 12: the windows -/

#guard signedBeforeCutoff ⟨2009, 11, 30⟩ == true
#guard signedBeforeCutoff ⟨2009, 12, 1⟩ == false
#guard inSecondWindow ⟨2009, 11, 30⟩ == false
#guard inSecondWindow ⟨2009, 12, 1⟩ == true
#guard inSecondWindow ⟨2013, 1, 8⟩ == true
#guard inSecondWindow ⟨2013, 1, 9⟩ == false

/-! ### Art. 2 and Art. 4: deadlines and publication -/

#guard notificationDeadline == ⟨2013, 2, 8⟩
#guard firstPublicationDeadline == ⟨2013, 5, 8⟩
#guard listPeriodMonths == 12

/-! ### Art. 6, Art. 11 and Art. 12: the periods -/

#guard consultationMaxDays == 90
#guard measuresIndicationDays == 60
#guard authorisationDecisionDays == 90
#guard signedAgreementDecisionDays == 180

/-! ### Art. 8 and Art. 9 -/

#guard minimumLeadMonths == 5
#guard refusalGrounds.length == 4

/-! ### Art. 15 and Art. 17: entry into force -/

#guard publicationDate == ⟨2012, 12, 20⟩
#guard entryDate.toDays == (⟨2013, 1, 9⟩ : Date).toDays
#guard reviewReportDate == ⟨2020, 1, 10⟩

end EuLaw.Trade.BilateralInvestment2012Tests
