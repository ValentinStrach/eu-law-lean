import EuLawLean.Sanctions.IranRestrictiveMeasures

/-! Tests for Regulation (EU) No 359/2011 on restrictive measures concerning Iran. -/

namespace EuLaw.Sanctions.IranRestrictiveMeasures

open EuLaw.Time

-- Arts. 2 and 3: freezing.
#guard frozen true == true
#guard frozen false == false
#guard mayMakeAvailable true false == false
#guard mayMakeAvailable true true == true
#guard mayMakeAvailable false false == true
#guard listedByCouncil "person" == true

-- Arts. 4 to 7a: derogations.
#guard mayAuthorise true true == true
#guard mayAuthorise false true == false
#guard interestExcepted true == true
#guard pillarAssessed "UN" == true

-- Arts. 8 to 12: protection, information and Annexes.
#guard liable true == false
#guard liable false == true
#guard informationDuty "bank" == true
#guard mutualInformation true true == true
#guard mutualInformation true false == false
#guard annexAmendedBy true == "Annex I"
#guard annexAmendedBy false == "Annex II"
#guard reasonsCommunicated "person" == true
#guard mayComment "person" == true
#guard reviewed true == true

-- Arts. 13 to 16: penalties, scope and entry into force.
#guard penalties "France" == true
#guard contactDetails "Annex II" == true
#guard grounds.length == 5
#guard grounds.contains .established == true

end EuLaw.Sanctions.IranRestrictiveMeasures
