import EuLawLean.Health.MedicinalColours2009

namespace EuLaw.Health.MedicinalColours2009Tests

open EuLaw.Health.MedicinalColours2009
open EuLaw.Time

/-! Concrete cases for Directive 2009/35/EC. -/

/-! ### Art. 1: the authorisation gate -/

#guard productCodes.length == 2
#guard mayAuthorise true == true
#guard mayAuthorise false == false

/-! ### Art. 2: purity criteria -/

#guard PurityCriteria.satisfied ⟨true, true⟩ == true
#guard PurityCriteria.satisfied ⟨true, false⟩ == false
#guard PurityCriteria.satisfied ⟨false, true⟩ == false
#guard PurityCriteria.satisfied ⟨false, false⟩ == false

/-! ### Art. 4: the marketing period -/

#guard medicinalPeriodContinues true == true
#guard medicinalPeriodContinues false == false
#guard mayAmendPeriod true == true
#guard mayAmendPeriod false == false

/-! ### Art. 7: repealed acts and correlation -/

#guard repealedActs.length == 5
#guard repealedActs.contains "807/2003" == true
#guard correlationTable.length == 8
#guard correlationTable.contains ("Art. 8", "Art. 9") == true
#guard correlationTable.contains ("Art. 7(4)", "Art. 6") == true
#guard droppedProvisions.length == 3
#guard newWithoutPredecessor.length == 2

/-! ### Art. 8: entry into force -/

#guard publicationDate == ⟨2009, 4, 30⟩
#guard entryDate == ⟨2009, 5, 20⟩
#guard adoptionDate.toDays < entryDate.toDays

end EuLaw.Health.MedicinalColours2009Tests
