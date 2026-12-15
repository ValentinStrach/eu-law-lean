import EuLawLean.Regional.ImplementationReportModels

/-! Tests for Implementing Regulation (EU) No 1011/2014 on the CPR models and data exchange. -/

namespace EuLaw.Regional.ImplementationReportModels

open EuLaw.Time

-- Arts. 1 to 7: the Annex models.
#guard annexModels.length == 7
#guard annexModels[6]? == some "accounts"
#guard annexModels[0]? == some "major project notification"
#guard singleDocument true == true
#guard singleDocument false == false

-- Arts. 8 to 10: the data exchange systems.
#guard systemCompliant true true true true == true
#guard systemCompliant true true true false == false
#guard available false == true
#guard available true == false
#guard formatOf "FR" == "the format defined by the Member State"
#guard added 2 1 == 3
#guard exchangeForms.length == 4

end EuLaw.Regional.ImplementationReportModels
