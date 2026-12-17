import EuLawLean.Fisheries.CanadaAgreement1993

/-!
# Regulation (EC) No 3675/93: tests

Worked cases for `CanadaAgreement1993.lean`.
-/

namespace EuLaw.Fisheries.CanadaAgreement1993Tests

open EuLaw.Fisheries.CanadaAgreement1993

#guard regulation.effective == ⟨1994, 1, 1⟩
#guard regulation.approves Instrument.canadaAgreement ⟨1994, 1, 1⟩
#guard !regulation.approves Instrument.canadaAgreement ⟨1993, 12, 31⟩
#guard regulation.presidentialMandate Instrument.canadaAgreement ⟨1994, 1, 1⟩ Action.sign == some .authorised
#guard !terminated true
#guard terminated false
#guard raiseDays == 10
#guard councilMonths == 1
#guard allocationMonths == 2

end EuLaw.Fisheries.CanadaAgreement1993Tests
