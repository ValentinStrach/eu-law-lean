import EuLawLean.Economy.ExportCreditJointGuarantees1984

namespace EuLaw.Economy.ExportCreditJointGuarantees1984Tests

open EuLaw.Economy.ExportCreditJointGuarantees1984
open EuLaw.Time

/-! Concrete cases for Council Directive 84/568/EEC. -/

/-! ### Art. 2 and Art. 3: periods -/

#guard notificationDate == ⟨1984, 12, 3⟩
#guard complianceDeadline == ⟨1985, 6, 3⟩
#guard complianceMonths == 6
#guard reportMonths == 24

/-! ### Art. 1 and the Annex scope -/

#guard mayAddProvisions false == true
#guard mayAddProvisions true == false
#guard JointGuaranteeScope.met ⟨true, true, true⟩ == true
#guard JointGuaranteeScope.met ⟨false, true, true⟩ == false
#guard JointGuaranteeScope.met ⟨true, false, true⟩ == false
#guard JointGuaranteeScope.met ⟨true, true, false⟩ == false

/-! ### The obligations and the apportionment -/

#guard principalObligations.length == 8
#guard jointObligations.length == 6
#guard recoveryShare 25 100 == 25
#guard recoveryShare 30 100 + recoveryShare 70 100 == 100
#guard recoveryShare 100 100 == 100

end EuLaw.Economy.ExportCreditJointGuarantees1984Tests
