import EuLawLean.Transport.DeepSeaPilots

/-!
# Directive 79/115/EEC: tests

Worked cases for `DeepSeaPilots.lean`: the coastal States, the two certificate routes and the
transposition date.
-/

namespace EuLaw.Transport.DeepSeaPilotsTests

open EuLaw.Time EuLaw.Transport.DeepSeaPilots

/-! ## The coastal States -/

#guard coastalStates.length == 7
#guard coastalStates.contains .norway
#guard coastalStates.contains .unitedKingdom
#guard !CoastalState.isMemberState .norway
#guard CoastalState.isMemberState .france

/-! ## Art. 1: certificate and equivalent certificate -/

#guard certificateAccepted true .netherlands
#guard !certificateAccepted true .norway
#guard !certificateAccepted false .netherlands
#guard equivalentAccepted true .norway
#guard equivalentAccepted true .belgium

/-! ## Art. 2: transposition -/

#guard adoptionDate == ⟨1978, 12, 21⟩
#guard transpositionDeadline == ⟨1980, 1, 1⟩
#guard adoptionDate < transpositionDeadline

/-! ## Art. 3: addressees -/

#guard isAddressee .germany
#guard !isAddressee .norway

end EuLaw.Transport.DeepSeaPilotsTests
