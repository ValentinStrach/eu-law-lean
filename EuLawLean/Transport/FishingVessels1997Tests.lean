import EuLawLean.Transport.FishingVessels1997

namespace EuLaw.Transport.FishingVessels1997Tests

open EuLaw.Transport.FishingVessels1997
open EuLaw.Time

/-! Concrete cases for Council Directive 97/70/EC. -/

/-! ### Art. 1 and Art. 3: length thresholds -/

#guard inScope 24 == true
#guard inScope 23 == false
#guard inScope 45 == true
#guard excluded true == true
#guard excluded false == false

/-! ### Art. 2: new vessels and the assembly threshold -/

#guard newByContract ⟨1998, 12, 31⟩ == false
#guard newByContract ⟨1999, 1, 1⟩ == true
#guard assemblyThreshold 4000 == 40
#guard assemblyThreshold 100000 == 50

/-! ### Art. 3 and Art. 12: the 1999 dates -/

#guard existingComplianceDate == ⟨1999, 7, 1⟩
#guard implementationDeadline == newVesselCutoff

/-! ### Art. 13: entry into force -/

#guard entryDay == (⟨1998, 3, 2⟩ : Date).toDays

end EuLaw.Transport.FishingVessels1997Tests
