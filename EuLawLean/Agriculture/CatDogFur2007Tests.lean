import EuLawLean.Agriculture.CatDogFur2007

/-!
# Regulation (EC) No 1523/2007: tests

Worked cases for `CatDogFur2007.lean`.
-/

namespace EuLaw.Agriculture.CatDogFur2007Tests

open EuLaw.Time EuLaw.Agriculture.CatDogFur2007

#guard catSpecies != dogSpecies
#guard prohibitedOperations.length == 3
#guard !allowed false && allowed true
#guard derogationPurposes.length == 2
#guard methodsDeadline.addMonths 24 == reportDeadline
#guard methodsDeadline == appliesFrom
#guard entryOn publication == (⟨2008, 1, 16⟩ : Date)
#guard entryOn publication < appliesFrom

end EuLaw.Agriculture.CatDogFur2007Tests
