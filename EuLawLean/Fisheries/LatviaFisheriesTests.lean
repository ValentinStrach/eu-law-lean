import EuLawLean.Fisheries.LatviaFisheries

/-!
# Regulation (EC) No 2394/96: tests

Worked cases for `LatviaFisheries.lean`.
-/

namespace EuLaw.Fisheries.LatviaFisheriesTests

open EuLaw.Time EuLaw.Fisheries.LatviaFisheries

#guard regulation.effective == ⟨1996, 12, 27⟩
#guard regulation.approved == Instrument.latviaFisheriesAgreement
#guard regulation.action == Action.sign
#guard regulation.approves Instrument.latviaFisheriesAgreement ⟨1996, 12, 27⟩
#guard !regulation.approves Instrument.latviaFisheriesAgreement ⟨1996, 12, 26⟩
#guard !regulation.approves Instrument.otherAgreement ⟨1997, 1, 1⟩
#guard regulation.presidentialMandate Instrument.latviaFisheriesAgreement ⟨1997, 1, 1⟩ Action.sign == some .authorised
#guard regulation.presidentialMandate Instrument.latviaFisheriesAgreement ⟨1997, 1, 1⟩ Action.negotiate == none

end EuLaw.Fisheries.LatviaFisheriesTests
