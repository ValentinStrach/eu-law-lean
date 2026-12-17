import EuLawLean.Institutions.JointUndertakings2021

/-!
# Regulation (EU) 2021/2085: tests

Worked cases for `JointUndertakings2021.lean`.
-/

namespace EuLaw.Institutions.JointUndertakings2021Tests

open EuLaw.Time EuLaw.Institutions.JointUndertakings2021

#guard mffEnd.addMonths 48 == establishmentEnd
#guard mffEnd < establishmentEnd
#guard chipsHorizonShare + chipsDepShare == chipsUnionCeiling
#guard chipsAdminCeiling < chipsUnionCeiling
#guard chipsAdminCeiling * 100 < 2 * chipsUnionCeiling
#guard chipsMembersContribution < chipsUnionCeiling
#guard chipsDepShare < chipsHorizonShare

end EuLaw.Institutions.JointUndertakings2021Tests
