import EuLawLean.Fisheries.LatviaJointEnterprises

/-!
# Regulation (EC) No 373/98: tests

Worked cases for `LatviaJointEnterprises.lean`.
-/

namespace EuLaw.Fisheries.LatviaJointEnterprisesTests

open EuLaw.Time EuLaw.Fisheries.LatviaJointEnterprises

#guard regulation.effective == ⟨1998, 2, 26⟩
#guard regulation.approves Instrument.jointEnterprisesProtocol ⟨1998, 2, 26⟩
#guard !regulation.approves Instrument.jointEnterprisesProtocol ⟨1998, 2, 25⟩
#guard !regulation.approves Instrument.otherProtocol ⟨1998, 3, 1⟩
#guard regulation.presidentialMandate Instrument.jointEnterprisesProtocol ⟨1998, 3, 1⟩ Action.sign == some .authorised
#guard regulation.presidentialMandate Instrument.jointEnterprisesProtocol ⟨1998, 3, 1⟩ Action.negotiate == none
#guard regulation.presidentialMandate Instrument.otherProtocol ⟨1998, 3, 1⟩ Action.sign == none

end EuLaw.Fisheries.LatviaJointEnterprisesTests
