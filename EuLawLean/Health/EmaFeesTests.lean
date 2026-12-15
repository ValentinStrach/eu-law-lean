import EuLawLean.Health.EmaFees

/-!
# Tests for Regulation (EU) 2024/568: EMA fees and charges

Concrete cases: the reductions of Annex V on the annual fees, the payment rules of
Art. 7, the delegation dates of Art. 13, the transitional cut-off of Art. 17 and the
dates of Art. 18.
-/

namespace EuLaw.Health.EmaFees

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Annex V reductions on the annual fees.
#guard reducedFee 6030000 0 == 6030000
#guard reducedFee 6030000 4000 == 3618000
#guard reducedFee 6030000 9000 == 603000
#guard reducedFee 6030000 10000 == 0
#guard reducedFee 2620000 2500 == 1965000
#guard reducedFee 23240000 4000 == 13944000

-- Art. 6(2): Member States and institutions pay nothing.
#guard feePayable true == false
#guard feePayable false == true

-- Art. 7: payment and currency.
#guard paymentOnTime 100000 100000 10 10 == true
#guard paymentOnTime 100000 100001 10 10 == true
#guard paymentOnTime 100000 99999 10 10 == false
#guard paymentOnTime 100000 100000 11 10 == false
#guard acceptedCurrency "EUR" == true
#guard acceptedCurrency "CHF" == false

-- Art. 9: suspension on overdue.
#guard maySuspend true == true
#guard maySuspend false == false

-- Art. 13: the delegation dates.
#guard delegationPeriodEnd == ⟨2029, 2, 15⟩
#guard reportDeadline == ⟨2028, 5, 15⟩
#guard oppositionDeadline == ⟨2028, 11, 15⟩

-- Annex III: the annual fees.
#guard humanAnnualFees.length == 3
#guard (humanAnnualFees[1]?).map (·.1) == some 11810000
#guard veterinaryAnnualFee == 2620000

-- Arts. 17 and 18: the transitional cut-off and the dates.
#guard appliesToAmount ⟨2024, 12, 31⟩ == false
#guard appliesToAmount ⟨2025, 1, 1⟩ == true
#guard entryDate == ⟨2024, 2, 15⟩
#guard appliesFrom == ⟨2025, 1, 1⟩

end EuLaw.Health.EmaFees
