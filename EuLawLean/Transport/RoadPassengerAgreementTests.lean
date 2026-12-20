import EuLawLean.Transport.RoadPassengerAgreement

/-! Concrete cases for Regulation 56/83. -/

open EuLaw.Transport.RoadPassengerAgreement
open EuLaw.Time

-- Arts. 1 to 4: powers and documents.
#guard competentAuthority == .memberState
#guard mayIssueDocument true false == true
#guard mayIssueDocument false false == false

-- Arts. 5 to 7: passenger list, offences and declarations.
#guard passengerListDispensed false false == false
#guard mustInform true true == true
#guard mustInform true false == false
#guard boundBy52b true false == false
#guard boundBy52b true true == true

-- Arts. 8 to 12: steps and information.
#guard difficultySteps.length == 3
#guard informsMemberStates false true == true
#guard communicationChain.length == 3

-- Arts. 13 and 14: timing.
#guard inForceOn == ⟨1983, 2, 1⟩
#guard inGoodTime ⟨1983, 1, 31⟩ ⟨1983, 2, 1⟩ == true
#guard inGoodTime ⟨1983, 2, 1⟩ ⟨1983, 2, 1⟩ == false
