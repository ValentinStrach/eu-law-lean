import EuLawLean.ExternalRelations.MaltaTrade1990

namespace EuLaw.ExternalRelations.MaltaTrade1990Tests

open EuLaw.ExternalRelations.MaltaTrade1990
open EuLaw.Time

/-! Concrete cases for Council Regulation (EEC) No 3704/90. -/

#guard extendedInstruments.length == 4
#guard arrangementsContinue false == true
#guard arrangementsContinue true == false
#guard expiryDate == ⟨1990, 12, 31⟩
#guard applicationDate == ⟨1991, 1, 1⟩
#guard publicationDate == ⟨1990, 12, 21⟩
#guard entryDate == ⟨1990, 12, 22⟩

end EuLaw.ExternalRelations.MaltaTrade1990Tests
