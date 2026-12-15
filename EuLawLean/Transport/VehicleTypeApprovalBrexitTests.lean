import EuLawLean.Transport.VehicleTypeApprovalBrexit

/-! Tests for Regulation (EU) 2019/26 on type-approval after the UK withdrawal. -/

namespace EuLaw.Transport.VehicleTypeApprovalBrexit

open EuLaw.Time

-- Art. 3: authorities.
#guard isUnionAuthority "France" == true
#guard isUnionAuthority "United Kingdom" == false
#guard isUKApproval "United Kingdom" == true

-- Art. 4: application.
#guard mayApply true == true
#guard mayApply false == false
#guard untilApplicable true == true

-- Art. 5: conditions.
#guard requirementsMet true == true
#guard numberIndicated "CoC" == true
#guard liableForUK "anything" == false

-- Art. 6: takeover of obligations.
#guard afterCutoff ⟨2008, 1, 1⟩ == true
#guard afterCutoff ⟨2007, 12, 31⟩ == false
#guard costsCovered true == true

-- Art. 7: engines.
#guard engineAllowed true true == true
#guard engineAllowed true false == false

end EuLaw.Transport.VehicleTypeApprovalBrexit
