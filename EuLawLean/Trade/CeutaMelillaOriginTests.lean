import EuLawLean.Trade.CeutaMelillaOrigin

/-!
# Tests for Regulation (EC) No 82/2001: Ceuta and Melilla origin

Concrete cases: the cumulation, the insufficient operations, the validity, the exemptions,
the transport and the entry date.
-/

namespace EuLaw.Trade.CeutaMelillaOrigin

open EuLaw.Time EuLaw.Institutions.OfficialJournal

-- Cumulation.
#guard cumulates "Community" "Ceuta and Melilla" == true
#guard cumulates "Ceuta and Melilla" "Community" == true

-- Insufficient operations.
#guard insufficientOperations.length == 8
#guard confersOrigin true false == true
#guard confersOrigin true true == false

-- Validity.
#guard validityEnd ⟨2021, 3, 1⟩ == ⟨2021, 7, 1⟩
#guard stillValid ⟨2021, 3, 1⟩ ⟨2021, 7, 1⟩ == true
#guard stillValid ⟨2021, 3, 1⟩ ⟨2021, 7, 2⟩ == false

-- Exemptions.
#guard exempt false 400 == true
#guard exempt false 600 == false
#guard exempt true 1000 == true
#guard exempt true 1300 == false

-- Direct transport.
#guard transportAccepted true false == true
#guard transportAccepted false true == true
#guard transportAccepted false false == false

-- Entry.
#guard entryDate == ⟨2001, 1, 23⟩

end EuLaw.Trade.CeutaMelillaOrigin
