import EuLawLean.Finance.ESMATradeRepositoryFees

/-! Concrete cases for Regulation 1003/2013. -/

open EuLaw.Finance.ESMATradeRepositoryFees
open EuLaw.Time

-- Arts. 1 and 5: fee types.
#guard feePurposes.length == 3
#guard feeTypes true == ["registration", "annual supervisory"]
#guard feeTypes false == ["recognition", "annual supervisory"]

-- Art. 3: turnover and accounts.
#guard accountsDeadline 2025 == ⟨2024, 9, 30⟩

-- Art. 6: registration fees.
#guard registrationFeeCents .none == 4500000
#guard registrationFeeCents .both == 10000000
#guard extraFee 4500000 10000000 == 5500000

-- Art. 7: annual fee and floor.
#guard annualFee 1000000 == 3000000
#guard annualFee 5000000 == 5000000

-- Art. 8: recognition fee.
#guard recognitionFeeCents 1 == 5500000
#guard recognitionFeeCents 7 == 2500000

-- Arts. 10 to 12: payment.
#guard (⟨2025, 3, 1⟩ : Date).addDays 30 == ⟨2025, 3, 31⟩
#guard reimbursed false false == true
#guard reimbursed true false == false
