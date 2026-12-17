import EuLawLean.Fisheries.GabonAgreement1998

/-!
# Regulation (EC) No 2469/98: tests

Worked cases for `GabonAgreement1998.lean`.
-/

namespace EuLaw.Fisheries.GabonAgreement1998Tests

open EuLaw.Time EuLaw.Fisheries.GabonAgreement1998

#guard regulation.effective == ⟨1998, 11, 18⟩
#guard regulation.approves Instrument.gabonAgreement ⟨1998, 11, 18⟩
#guard !regulation.approves Instrument.gabonAgreement ⟨1998, 11, 17⟩
#guard regulation.presidentialMandate Instrument.gabonAgreement ⟨1998, 12, 1⟩ Action.sign == some .authorised
#guard regulation.presidentialMandate Instrument.gabonAgreement ⟨1998, 12, 1⟩ Action.negotiate == none
#guard vesselTypes.length == 2
#guard vesselTypes.contains .tunaSeiners
#guard mayConsiderOthers 9 10
#guard !mayConsiderOthers 10 10

end EuLaw.Fisheries.GabonAgreement1998Tests
