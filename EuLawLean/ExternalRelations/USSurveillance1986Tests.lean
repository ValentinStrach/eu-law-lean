import EuLawLean.ExternalRelations.USSurveillance1986

namespace EuLaw.ExternalRelations.USSurveillance1986Tests

open EuLaw.ExternalRelations.USSurveillance1986
open EuLaw.Time

/-! Concrete cases for Council Regulation (EEC) No 1909/86. -/

/-! ### Art. 1: surveillance and the Annex -/

#guard basedOnDeclarations == true
#guard productsSample.length == 10
#guard exceedsJuiceThreshold 3000 == false
#guard exceedsJuiceThreshold 3001 == true
#guard exceedsJuiceThreshold 0 == false

/-! ### Art. 2: the monthly report -/

#guard reportedMonth 7 == 5
#guard reportedMonth 3 == 1
#guard reportedMonth 2 == 0
#guard withinFirstTenDays 10 == true
#guard withinFirstTenDays 11 == false

/-! ### Art. 3: entry into force -/

#guard publicationDate == ⟨1986, 6, 21⟩
#guard firstReportDeadline == ⟨1986, 7, 10⟩

end EuLaw.ExternalRelations.USSurveillance1986Tests
