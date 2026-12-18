import EuLawLean.Finance.MiFIRTransactionReporting

/-! Concrete cases for Regulation 2017/590. -/

open EuLaw.Finance.MiFIRTransactionReporting

-- Art. 1: the form of the report.
#guard validForm true true true == true
#guard validForm true true false == false

-- Art. 2: the lists.
#guard acquisitionCases.length == 3
#guard disposalCases.length == 3
#guard excludedCases.length == 15
#guard excludedCases.eraseDups.length == 15
#guard reportable true == false

-- Arts. 3 and 4: execution and transmission.
#guard executionActivities.length == 5
#guard transmissionConditions.length == 3

-- Arts. 5 and 6: identification.
#guard leiLength == 20
#guard concatLength == 18
#guard paddedLength 3 == 5
