import EuLawLean.Fisheries.VesselCharacteristics2017

/-!
# Regulation (EU) 2017/1130: tests

Worked cases for `VesselCharacteristics2017.lean`.
-/

namespace EuLaw.Fisheries.VesselCharacteristics2017Tests

open EuLaw.Time EuLaw.Fisheries.VesselCharacteristics2017

#guard !usesConvention 1499
#guard usesConvention 1500
#guard enginePower [200, 150] == 350
#guard netPower [200] [50] == 200
#guard !usesRegister false ⟨2000, 1, 1⟩ == false
#guard usesRegister true ⟨1986, 11, 30⟩
#guard !usesRegister true ⟨1986, 12, 1⟩
#guard delegationStart.addMonths 60 == (⟨2022, 7, 20⟩ : Date)
#guard entryOn publication == delegationStart

end EuLaw.Fisheries.VesselCharacteristics2017Tests
