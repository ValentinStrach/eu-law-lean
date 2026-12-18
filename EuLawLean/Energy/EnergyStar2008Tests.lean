import EuLawLean.Energy.EnergyStar2008

namespace EuLaw.Energy.EnergyStar2008Tests

open EuLaw.Energy.EnergyStar2008
open EuLaw.Time

/-! Concrete cases for Regulation (EC) No 106/2008. -/

/-! ### Art. 2 and Art. 3 -/

#guard inScope true == true
#guard inScope false == false
#guard definedTerms.length == 3
#guard namedParticipantKinds.length == 5
#guard namedParticipantKinds.contains .retailer == true
#guard isParticipant true == true
#guard isParticipant false == false

/-! ### Art. 5: registration -/

#guard mayRegister true == true
#guard mayRegister false == false

/-! ### Art. 6: procurement -/

#guard appliesToContract 100 100 == true
#guard appliesToContract 99 100 == false
#guard appliesToContract 150 100 == true
#guard meetsRequirement 100 100 == true
#guard meetsRequirement 99 100 == false
#guard meetsRequirement 101 100 == true

/-! ### Art. 8 and Art. 9 -/

#guard euesbComposition.length == 2
#guard needsCoordination 1 == false
#guard needsCoordination 2 == true
#guard needsCoordination 3 == true

/-! ### Art. 10 and Art. 11 -/

#guard planHorizonYears == 3
#guard reviewIntervalYears == 1
#guard preparationSteps.length == 4

/-! ### Art. 12 and Art. 13 -/

#guard mayUseCommonLogo true true == true
#guard mayUseCommonLogo true false == false
#guard mayUseCommonLogo false true == false
#guard reviewLeadYears == 2

/-! ### Art. 16: entry into force -/

#guard publicationDate == ⟨2008, 2, 13⟩
#guard entryDate.toDays == (⟨2008, 3, 4⟩ : Date).toDays

end EuLaw.Energy.EnergyStar2008Tests
