import EuLawLean.Banking.FinancialReporting

/-! Tests for Implementing Regulation (EU) 2021/451 on supervisory reporting. -/

namespace EuLaw.Banking.FinancialReporting

open EuLaw.Time

-- Art. 2: reference dates.
#guard (quarterlyReferenceDates 2026).length == 4
#guard (semiAnnualReferenceDates 2026).length == 2
#guard (annualReferenceDates 2026).length == 1
#guard (semiAnnualReferenceDates 2026).all (fun d => (quarterlyReferenceDates 2026).contains d) == true

-- Art. 3: remittance dates.
#guard monthlyRemittance ⟨2026, 1, 31⟩ == (⟨2026, 1, 31⟩ : Date).toDays + 15
#guard quarterlyRemittanceDates.length == 4
#guard adjustedRemittance ⟨2026, 5, 12⟩ false == (⟨2026, 5, 12⟩ : Date).toDays
#guard adjustedRemittance ⟨2026, 5, 12⟩ true == (⟨2026, 5, 12⟩ : Date).toDays + 1

-- Arts. 4, 21 and 22.
#guard isSmall true == true
#guard inPrescribedFormat true == true
#guard repealedRegulation == "680/2014"

end EuLaw.Banking.FinancialReporting
