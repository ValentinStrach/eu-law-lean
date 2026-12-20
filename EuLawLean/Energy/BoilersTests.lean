import EuLawLean.Energy.Boilers

/-! Concrete cases for Directive 92/42/EEC. -/

open EuLaw.Energy.Boilers

-- Art. 7(2): both certification steps are needed.
#guard certified true true == true
#guard certified true false == false
#guard certified false true == false
#guard moduleAllowed .d == true
#guard efficiencyProcedure true == "Directive 90/396/EEC"

-- Art. 8: notification, deemed compliance and withdrawal.
#guard complete ⟨"body", ["module B"], some 1234⟩ == true
#guard complete ⟨"body", ["module B"], none⟩ == false
#guard satisfiesCriteria false true == true
#guard mustWithdraw true true == true
#guard mustWithdraw true false == false
