import EuLawLean.Agriculture.LessFavouredAreasSpain1986

/-! Concrete cases for Directive 86/466/EEC. -/

open EuLaw.Agriculture.LessFavouredAreasSpain

-- Art. 1: the three categories.
#guard categories.length == 3
#guard lessFavoured true == true
#guard categoryOf .specificHandicap == "Art. 3(5)"

-- Art. 1(2): the 50 % reimbursement.
#guard increasedRateBp == 5000
#guard markedForIncrease true == true

-- Art. 2: the addressee.
#guard addressee == "Kingdom of Spain"
