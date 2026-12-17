import EuLawLean.Fisheries.MadagascarProtocol

/-!
# Regulation (EC) No 2562/2001: tests

Worked cases for `MadagascarProtocol.lean`.
-/

namespace EuLaw.Fisheries.MadagascarProtocolTests

open EuLaw.Time EuLaw.Fisheries.MadagascarProtocol

#guard regulation.effective == ⟨2001, 12, 28⟩
#guard regulation.approves Instrument.madagascarProtocol ⟨2001, 12, 28⟩
#guard !regulation.approves Instrument.madagascarProtocol ⟨2001, 12, 27⟩
#guard regulation.presidentialMandate Instrument.madagascarProtocol ⟨2001, 12, 28⟩ Action.sign == some .authorised
#guard regulation.presidentialMandate Instrument.madagascarProtocol ⟨2002, 1, 10⟩ Action.negotiate == none
#guard protocolStart.addMonths 36 == protocolEnd.addDays 1
#guard protocolStart < adoptionDate
#guard adoptionDate < regulation.publication
#guard allocationCovered 10 10
#guard !allocationCovered 9 10
#guard mayConsiderOthers 9 10
#guard !mayConsiderOthers 12 10
#guard totalAllocated [10, 5, 3] == 18
#guard unallocated 18 [10, 5, 3] == 0
#guard unallocated 19 [10, 5, 3] == 1

end EuLaw.Fisheries.MadagascarProtocolTests
