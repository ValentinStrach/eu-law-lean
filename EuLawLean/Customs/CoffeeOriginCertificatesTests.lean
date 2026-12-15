import EuLawLean.Customs.CoffeeOriginCertificates

/-! Tests for Regulation (EEC) No 678/87 on coffee certificates of origin. -/

namespace EuLaw.Customs.CoffeeOriginCertificates

open EuLaw.Time

#guard productCodes.length == 2
#guard productCodes.contains "09.01 A" == true
#guard certificateRequired .imports == false
#guard certificateRequired .exports == false
#guard sameTreatment true true == true
#guard commissionFixes "application" == true
#guard repealedRegulation == "2686/76"

end EuLaw.Customs.CoffeeOriginCertificates
