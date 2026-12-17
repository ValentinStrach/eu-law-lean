import EuLawLean.Institutions.IsraelJointCommittee1977

/-!
# Regulation (EEC) No 1726/77: tests

Worked cases for `IsraelJointCommittee1977.lean`.
-/

namespace EuLaw.Institutions.IsraelJointCommittee1977Tests

open EuLaw.Time EuLaw.Institutions.IsraelJointCommittee1977

#guard decision.number == 2
#guard decision.year == 1976
#guard appliesInCommunity
#guard directlyApplicable
#guard agreementSigned == (⟨1975, 5, 11⟩ : Date)
#guard agreementInForce == (⟨1975, 7, 1⟩ : Date)
#guard agreementSigned < agreementInForce
#guard publication == (⟨1977, 7, 29⟩ : Date)
#guard entryDate == (⟨1977, 9, 1⟩ : Date)
#guard publication < entryDate
#guard publication.addDays 20 != entryDate
#guard agreementInForce < publication

end EuLaw.Institutions.IsraelJointCommittee1977Tests
