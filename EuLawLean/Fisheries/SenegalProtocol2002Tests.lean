import EuLawLean.Fisheries.SenegalProtocol2002

/-!
# Regulation (EC) No 2323/2002: tests

Worked cases for `SenegalProtocol2002.lean`.
-/

namespace EuLaw.Fisheries.SenegalProtocol2002Tests

open EuLaw.Fisheries.SenegalProtocol2002

#guard regulation.effective == ⟨2002, 12, 31⟩
#guard regulation.approves Instrument.senegalProtocol ⟨2002, 12, 31⟩
#guard !regulation.approves Instrument.senegalProtocol ⟨2002, 12, 30⟩
#guard regulation.presidentialMandate Instrument.senegalProtocol ⟨2003, 1, 10⟩ Action.sign == some .authorised
#guard periodStart.addMonths 48 == periodEnd.addDays 1
#guard franceShare + spainShare == 100
#guard spainShare - franceShare == 12
#guard mayConsiderOthers 9 10
#guard !mayConsiderOthers 10 10

end EuLaw.Fisheries.SenegalProtocol2002Tests
